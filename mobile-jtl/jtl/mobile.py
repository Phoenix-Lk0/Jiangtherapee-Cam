from pathlib import Path
import os, sys, json, ctypes as ct
import numpy as np
from PIL import Image
import engine as eng
import darkroom, sensor, inspection

# Only the demosaic call changes. White balance, CFA, crop, recovery, transform and grading follow JTL.
def demosaic(signal,pattern,gain,cancelled,core=384,progress=None,speed=None):
    lib=ct.CDLL(os.path.join(os.environ['JTL_LIB'],'libjtlbayer.so'))
    ptr=np.ctypeslib.ndpointer(dtype='float32',flags='C_CONTIGUOUS')
    lib.jtl_demosaic.argtypes=[ct.c_char_p,ptr,ct.c_int,ct.c_int,ct.c_int,ct.c_int,ptr];lib.jtl_demosaic.restype=ct.c_char_p
    y,x=np.argwhere(pattern==0)[0];h,w=signal.shape;rgb=np.empty((h,w,3),'f')
    msg=lib.jtl_demosaic(os.fsencode(eng.ASSETS),np.ascontiguousarray(signal),w,h,int(x),int(y),rgb)
    if msg:raise RuntimeError(msg.decode())
    np.maximum(rgb,0,out=rgb);np.power(rgb,2.2,out=rgb);rgb*=gain
    return rgb
sensor.demosaic=demosaic

from threading import Lock
from fast_preview import first_look, read_cached, save_cached
output_lock=Lock()
def send(kind,**v):
    with output_lock:print(json.dumps(dict(event=kind,**v),ensure_ascii=True),flush=True)
def image(name,a):
    target=Path(name+'.png');temp=target.with_suffix('.tmp');Image.fromarray(a).save(temp,format='PNG',compress_level=1);temp.replace(target);return target.name

def mask_sheet(photo,scan,anchor,cancel):
    frames=[]
    for layer,variant in inspection.MASK_CYCLE:
        if cancel():raise InterruptedError()
        frames.append(eng.fit_edge(inspection.draw_layer(photo,scan,layer,variant,anchor),192))
    return image('masks',np.vstack(frames))

def curve_tables(grade):
    axis=np.linspace(0,1,161,dtype='f');indices=(eng.decode(axis)*65536).astype('i').clip(0,65535)
    return [axis.tolist() if pts==darkroom.KNOTS else eng.encode(darkroom.curve(pts)[0][indices].astype('f')/65536).tolist() for pts in grade.curves]

if __name__ == '__main__':
    sys.modules['mobile'] = sys.modules['__main__']
    try:
        from gallery_fast import _worker_fast
        _worker_fast(sys.argv[1])
    except Exception as exc:
        send('error', id=0, text=str(exc))
        os._exit(1)
    # Sessions and Bayer buffers have been released. Leave the remaining native state
    # to process teardown to avoid running competing ONNX Runtime destructors.
    os._exit(0)
