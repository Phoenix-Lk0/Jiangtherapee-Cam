"""Prepare the N7 render and run the Android Classic matcher."""

import ctypes
import json
import os
from pathlib import Path
import struct
import sys
from time import monotonic, sleep
from types import SimpleNamespace

import numpy as np

from run import align_frames, registration_module, registration_parameters, sensor_luts


SRGB_TO_REC2020 = np.array([
    [.6274039, .3292830, .0433131],
    [.0690973, .9195404, .0113623],
    [.0163914, .0880133, .8955953],
], dtype=np.float32)


def sample_mesh(mesh, x, y):
    x = np.clip(x, 0, mesh.shape[1] - 1)
    y = np.clip(y, 0, mesh.shape[0] - 1)
    left, top = x.astype(np.intp), y.astype(np.intp)
    right = np.minimum(left + 1, mesh.shape[1] - 1)
    bottom = np.minimum(top + 1, mesh.shape[0] - 1)
    wx, wy = (x - left)[None, :], (y - top)[:, None]
    upper = mesh[top[:, None], left] * (1 - wx) + mesh[top[:, None], right] * wx
    lower = mesh[bottom[:, None], left] * (1 - wx) + mesh[bottom[:, None], right] * wx
    return upper * (1 - wy) + lower * wy


def write_alignment(job, accepted, positions):
    with (job / "n7-classic.bin").open("wb") as out:
        accepted.tofile(out)
        positions.tofile(out)


def measure_noise(job, width, height, accepted, positions):
    start = monotonic()
    from neif_aligned import estimate, fit_profile

    class SparsePlane:
        # NEIF indexes sparse blocks rather than scanning the entire frame.
        def __init__(self,codes,levels,mask):
            self.codes,self.levels,self.mask=codes,levels,mask
        def __getitem__(self,key):
            codes=self.codes[key]
            white=self.levels[4]
            if self.mask:
                return np.where(codes>=white,1,np.where(codes==0,2,0)).astype(np.uint8)
            phase=2*((key//width)&1)+(key&1)
            black=self.levels[phase]
            return (codes.astype(np.float32)-black)/(white-black)

    def load(frame):
        path=job/f"{frame}.levels"
        if path.is_file():
            levels=np.fromfile(path,dtype="<f4")
            if levels.size!=5 or not np.isfinite(levels).all() or np.any(levels[:4]>=levels[4]):
                raise ValueError("Invalid N7 levels")
            codes=np.memmap(job/f"{frame}.u16",mode="r",dtype="<u2",shape=(width*height,))
            return SparsePlane(codes,levels,False),SparsePlane(codes,levels,True)
        return (np.memmap(job / f"{frame}.f32", dtype="<f4", mode="r"),
                np.memmap(job / f"{frame}.u8", dtype="u1", mode="r"))

    curves = estimate(width, height, accepted, positions, load)
    phases = []
    for phase in curves:
        status = {}
        phases.append(dict(fit_profile(phase, status), pairCurves=len(phase), **status))
    return dict(phases=phases, alignedFrames=int(accepted.sum()), ms=round(1000 * (monotonic() - start), 2))


def meter_exposure(job, spec, opcodes):
    width, height = spec["width"], spec["height"]
    raw = np.memmap(job / "0.f32", mode="r", dtype="<f4", shape=(height, width))
    # Use representative 2x2 CFA cells across the active sensor area.
    ys = np.arange(0, height - 1, 2*max(1, height//192))
    xs = np.arange(0, width - 1, 2*max(1, width//256))
    phase_gains = {}
    offset = 4
    while offset < len(opcodes):
        size = struct.unpack_from(">I", opcodes, offset+12)[0]
        offset += 16
        y, x, _, _, _, _, _, _, rows, cols, sy, sx, oy, ox, _ = struct.unpack_from(">10I4dI", opcodes, offset)
        table = np.frombuffer(opcodes, dtype=">f4", count=rows*cols, offset=offset+76).reshape(rows, cols)
        # DNG sample centers in the 2x reconstruction coordinate system.
        gx = (((xs+x+.5)/width)-ox)/sx
        gy = (((ys+y+.5)/height)-oy)/sy
        phase_gains[2*y+x] = sample_mesh(table, gx, gy)
        offset += size
    cfa = spec["cfa"]
    counts = [cfa.count(c) for c in range(3)]
    camera = np.zeros((len(ys), len(xs), 3), dtype=np.float32)
    for phase, color in enumerate(cfa):
        y, x = divmod(phase, 2)
        values = raw[(ys+y)[:, None], xs+x]
        camera[..., color] += values * phase_gains.get(phase, 1.) / counts[color]

    transform = SRGB_TO_REC2020 @ np.asarray(spec["cameraToSrgb"], dtype=np.float32).reshape(3, 3)
    rgba = np.zeros((len(ys), len(xs), 4), dtype=np.float32)
    rgba[..., :3] = camera @ transform.T
    np.nan_to_num(rgba, copy=False)
    library = ctypes.CDLL(str(Path(os.environ["JTL_LIB"]) / "libJCamDarktableAE.so"))
    compute = library.jcam_darktable_auto_exposure
    compute.argtypes = (ctypes.POINTER(ctypes.c_float), ctypes.c_int, ctypes.c_int)
    compute.restype = ctypes.c_float
    ev = compute(rgba.ctypes.data_as(ctypes.POINTER(ctypes.c_float)), len(xs), len(ys))
    return ev, len(xs)*len(ys)


def prepare_render(job, spec):
    from dng import lens_shading_opcodes

    width, height = spec["width"], spec["height"]
    opcodes = lens_shading_opcodes(job / "0.dng", (2*height, 2*width), None)
    if opcodes and struct.unpack_from(">I", opcodes)[0] != 4:
        print("N7_RENDER incomplete Bayer gain maps, using unity", flush=True)
        opcodes = b""
    ev = 0.0
    samples = 0
    gain = spec.get("renderExposureScale", 1.0)
    if "autoEv" in spec:
        ev, samples = meter_exposure(job, spec, opcodes)
        gain = 2.0 ** (ev + spec["autoEv"])
    (job / "n7-render.bin").write_bytes(struct.pack("<3f", gain, ev, samples) + opcodes)
    print("N7_RENDER", json.dumps(dict(exposureScale=gain, darktableEv=ev, meterSamples=samples,
                                       lensShadingMaps=4 if opcodes else 0)), flush=True)


def motion_grids(aligned, width, height, frames):
    accepted = np.zeros(frames, dtype=np.uint8)
    native_x = np.arange((width + 15) // 16, dtype=np.float32) * 16 + 7.5
    native_y = np.arange((height + 15) // 16, dtype=np.float32) * 16 + 7.5
    positions = np.zeros((frames, native_y.size, native_x.size, 2), dtype="<f4")
    pitch = aligned.grid_pitch_2x
    origin = aligned.grid_origin_2x
    x, y = (2*native_x - origin) / pitch, (2*native_y - origin) / pitch
    for result in aligned.frames:
        f = result.frame_idx
        if result.rejected:
            continue
        if f:
            positions[f, :, :, 0] = .5 * sample_mesh(result.mesh_src_x_2x, x, y) - native_x[None, :]
            positions[f, :, :, 1] = .5 * sample_mesh(result.mesh_src_y_2x, x, y) - native_y[:, None]
        accepted[f] = 1
    if accepted[0] != 1 or not np.isfinite(positions).all():
        raise ValueError("Invalid Classic reference or motion field")
    return accepted, positions


def main(job):
    start = monotonic()
    request = job / "n7-classic.json"
    while not request.is_file():
        if monotonic() - start > 180:
            raise TimeoutError("N7 decoded frames not published")
        sleep(.012)
    spec = json.loads(request.read_text(encoding="utf-8"))
    start = monotonic()
    w, h = spec["width"], spec["height"]
    if (job / "0.dng").is_file():
        prepare_render(job, spec)
    if len(spec["frames"]) == 1:
        write_alignment(job, np.ones(1, dtype=np.uint8),
                        np.zeros((1, (h + 15) // 16, (w + 15) // 16, 2), dtype="<f4"))
        print('N7_CLASSIC_NEON {"accepted":[1],"referenceOnly":true}', flush=True)
        return
    cfa = tuple("RGB"[v] for v in spec["cfa"])
    metas = [SimpleNamespace(cfa=cfa, black=black, span=span, wb=wb)
             for black, span, wb in (zip(*frame) for frame in spec["frames"])]
    work_white = min(16383, min(metas[0].span))
    frames = [np.memmap(job / f"{i}.u16", mode="r", dtype="<u2", shape=(h, w))
              for i in range(len(metas))]
    lookups = []
    shared={}
    for meta in metas:
        key=tuple(meta.black)+tuple(meta.span)
        if key in shared:
            lookups.append(shared[key])
            continue
        luts = sensor_luts(meta.black, meta.span)
        lookups.append(tuple(lut if span == work_white else
                            np.rint(lut * (work_white / span)).astype(np.uint16)
                            for lut, span in zip(luts, meta.span)))

        shared[key]=lookups[-1]

    lut_kernel = None
    if w%2 == 0:
        try:
            library = ctypes.CDLL(str(Path(os.environ["JTL_LIB"]) / "libJCamN7Raw.so"))
            kernel = library.n7_sensor_codes
            ptr = ctypes.c_void_p
            kernel.argtypes = [ptr, ptr, ctypes.c_int, ctypes.c_int, ptr, ptr, ptr, ptr]
            kernel.restype = None
            if all(v.dtype == np.uint16 and v.shape == (65536,) and v.flags.c_contiguous
                   for tables in shared.values() for v in tables):
                lut_kernel = kernel
        except (AttributeError, OSError):
            pass
    print("N7_LUT native", lut_kernel is not None, flush=True)

    def load_codes(i):
        codes = np.empty((h, w), dtype=np.uint16)
        if lut_kernel is not None:
            lut_kernel(frames[i].ctypes.data, codes.ctypes.data, w, h,
                       *(v.ctypes.data for v in lookups[i]))
            return codes
        for phase, lut in enumerate(lookups[i]):
            y, x = divmod(phase, 2)
            codes[y::2, x::2] = lut[frames[i][y::2, x::2]]
        return codes

    stage, native = registration_module(Path(os.environ["JTL_LIB"]))
    parameters = registration_parameters(w, h, spec["iso"], work_white)
    aligned, times, _, _, _ = align_frames(
        stage, native, frames, metas, parameters, False, work_white, spec["iso"], load_codes=load_codes)
    accepted, positions = motion_grids(aligned, w, h, len(frames))
    write_alignment(job, accepted, positions)
    print("N7_CLASSIC_NEON", json.dumps({
        "accepted": accepted.tolist(), "registrationMs": round(1000 * (monotonic() - start), 2),
        "validBlocks": [r.valid_block_count for r in aligned.frames],
        "stagesSeconds": times,
    }), flush=True)
    if spec.get("measureNoise"):
        try:
            noise = measure_noise(job, w, h, accepted, positions)
            (job / "n7-neif.json").write_text(json.dumps(noise, allow_nan=False), encoding="utf-8")
        except (OSError, ValueError, ImportError, MemoryError, np.linalg.LinAlgError) as error:
            print("N7_NEIF unavailable:", error, flush=True)


if __name__ == "__main__":
    main(Path(sys.argv[1]))
