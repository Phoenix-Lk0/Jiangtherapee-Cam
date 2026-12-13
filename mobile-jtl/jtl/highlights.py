import ctypes
from functools import lru_cache
import os
from pathlib import Path

import numpy as np


RECOVERY_START = np.float32(0.97)


def recover(camera, wb, observed, cancelled):
    if cancelled():
        raise InterruptedError('已取消')
    white = wb[:3]
    clipped = observed >= white * np.float32(65535 * (1 - 1e-6))
    if not clipped.any():
        return camera

    for top in range(0, len(camera), 128):
        if cancelled():
            raise InterruptedError('已取消')
        rows = camera[top:top + 128]
        weight = np.clip((rows / white - RECOVERY_START) / (1 - RECOVERY_START), 0, 1)
        weight *= clipped
        if not weight.any():
            continue
        # As in the N7 preview, the largest white-balanced observation is the
        # minimum neutral estimate. Only raise channels near their sensor white.
        weight *= weight * (3 - 2 * weight)
        peak = rows.max(axis=-1, keepdims=True)
        rows += weight * (peak - rows)
    return camera


# GalleryAI uses the bundled RawTherapee recovery for Bayer RAW.
@lru_cache(maxsize=1)
def bayer_library():
    lib=ctypes.CDLL(str(Path(os.environ['JTL_LIB'])/'libjtlhighlight.so'))
    floats=np.ctypeslib.ndpointer(np.float32,flags='C_CONTIGUOUS')
    lib.recover.argtypes=[floats,ctypes.c_int,ctypes.c_int,ctypes.c_int,floats,floats,ctypes.c_float];lib.recover.restype=ctypes.c_int
    return lib


def recover_bayer(camera,wb,observed,cancelled):
    height,width=camera.shape[:2]
    if min(height,width)<32:return recover(camera,wb,observed,cancelled)
    if cancelled():raise InterruptedError('已取消')
    if not observed.any():return camera
    camera*=65535
    status=bayer_library().recover(camera,width,height,1,np.ascontiguousarray(wb[:3],'f'),observed,1.)
    if status:raise RuntimeError(f'RawTherapee 高光恢复失败（{status}）。')
    if cancelled():raise InterruptedError('已取消')
    camera/=65535
    return camera
