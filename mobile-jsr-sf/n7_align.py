"""Prepare the N7 render and run only the DIS matcher."""

import ctypes
import json
import os
from pathlib import Path
import struct
import sys
from time import monotonic, sleep
from types import SimpleNamespace

# Release idle workers between frames.
os.environ.setdefault("OMP_WAIT_POLICY", "PASSIVE")

import numpy as np

def sensor_luts(black, span):
    ramp = np.arange(65536, dtype=np.int32)
    return [np.clip(ramp - level, 0, length).astype(np.uint16) for level, length in zip(black, span)]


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
    # This filename is the fixed input ABI for Nano and the archive reader.
    target = job / "n7-classic.bin"
    tmp = job / "n7-dis.tmp"
    try:
        with tmp.open("wb") as out:
            accepted.tofile(out)
            positions.tofile(out)
        tmp.replace(target)
    finally:
        tmp.unlink(missing_ok=True)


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
    opcodes = lens_shading_opcodes(job / "0.dng", (height,width) if (job/"night.flag").exists() else (2*height, 2*width), None)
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


class Burst:
    """Only read a frame after Java has closed its files and renamed its marker."""
    def __init__(self, job):
        self.job = job
        self.request = job / "n7-classic.json"
        self.deadline = monotonic() + 180
        self.final = None
        self.before_final = 0
        self.wait = 0.
        head = self.wait_for(job / "0.ready")
        self.spec = head if head is not None else self.final
        self.count = self.spec["count"] if head is not None else len(self.final["frames"])
        self.received = [None] * self.count
        self.received[0] = self.spec["frame"] if head is not None else self.final["frames"][0]

    def wait_for(self, marker=None):
        while self.final is None:
            if self.request.is_file():
                self.final = json.loads(self.request.read_text(encoding="utf-8"))
            elif marker is not None and marker.is_file():
                return json.loads(marker.read_text(encoding="utf-8"))
            elif monotonic() > self.deadline:
                raise TimeoutError("N7 decoded frames not published")
            else:
                sleep(.008)
        return None

    def metadata(self, index):
        if self.received[index] is None:
            t = monotonic()
            info = self.wait_for(self.job / f"{index}.ready")
            self.wait += monotonic() - t
            self.received[index] = info["frame"] if info is not None else self.final["frames"][index]
        black, span, wb = zip(*self.received[index])
        return SimpleNamespace(cfa=tuple("RGB"[v] for v in self.spec["cfa"]),
                               black=black, span=span, wb=wb)

    def finish(self):
        self.wait_for()
        if (any(self.spec[k] != self.final[k] for k in ("width", "height", "iso", "cfa"))
                or self.count != len(self.final["frames"])
                or any(v is not None and v != self.final["frames"][i]
                       for i, v in enumerate(self.received))):
            raise ValueError("DIS inputs changed during decoding")
        if (self.job / "0.dng").is_file():
            prepare_render(self.job, self.final)
        return self.final


"""Inserted into n7_align.py in the signed runtime. Existing Burst and post-alignment processing stay intact."""
def dis_grids(burst):
    w,h=burst.spec['width'],burst.spec['height']
    nt=min(6,os.cpu_count() or 4)
    lib=ctypes.CDLL(str(Path(os.environ['JTL_LIB']) / 'libJCamDis.so'))
    ptr,num,big=ctypes.c_void_p,ctypes.c_int,ctypes.c_longlong
    size=lib.n7_dis_bytes
    size.argtypes=[num,num,num]
    size.restype=big
    frame=lib.n7_dis_frame
    frame.argtypes=[ptr,big,num,num,num,ptr,ptr,ptr,ptr]
    frame.restype=num
    length=size(w,h,nt)
    if not length:
        raise ValueError('unsupported DIS dimensions')
    cache=np.empty(length,dtype='u1')
    positions=np.zeros((burst.count,(h+15)//16,(w+15)//16,2),dtype='<f4')
    u=np.arange(15360,dtype=np.float32)/15359
    curve=np.rint(1024+np.minimum(u**(1/2.1),16*u)*15359).clip(0,16383).astype('<u2')
    last=None
    ms=[]
    for i in range(burst.count):
        meta=burst.metadata(i)
        t=monotonic()
        if burst.final is None and not burst.request.is_file():
            burst.before_final+=1
        key=meta.black+meta.span
        if key!=last:
            if len(meta.span)!=4 or not all(0<v<=65535 for v in meta.span):
                raise ValueError('invalid DIS white point')
            phase=np.empty((4,65536),dtype='<u2')
            for k,lut in enumerate(sensor_luts(meta.black,meta.span)):
                span=meta.span[k]
                # Black-subtracted packed Bayer -> 14-bit guide domain. Keep
                # shifts exact for native 10/12/14-bit, scale other sensors.
                scale={959:16,3839:4,15359:1}.get(span,15359.0/span)
                phase[k]=np.rint(lut.astype(np.float32)*scale).clip(0,15359)
            last=key
        raw=np.memmap(burst.job/f'{i}.u16',mode='r',dtype='<u2',shape=(h,w))
        status=frame(cache.ctypes.data,length,w,h,nt,raw.ctypes.data,phase.ctypes.data,
                     curve.ctypes.data,positions[i].ctypes.data if i else None)
        del raw
        if status!=0 or not np.isfinite(positions[i]).all():
            raise ValueError('invalid DIS field at frame '+str(i))
        ms.append(round((monotonic()-t)*1000,2))
    return np.ones(burst.count,dtype='u1'),positions,dict(
        backend='DIS ARM NEON',threads=nt,scratchBytes=length,
        levels=[4,3,2],refMs=ms[0],auxMs=ms[1:],computeMs=round(sum(ms),2))



def main(job):
    try:
        (job / "n7-classic.bin").unlink(missing_ok=True)
        (job / "n7-dis.tmp").unlink(missing_ok=True)
        burst = Burst(job)
        start = monotonic()
        spec = burst.spec
        w, h = spec["width"], spec["height"]
        if burst.count == 1:
            burst.finish()
            write_alignment(job, np.ones(1, dtype=np.uint8),
                            np.zeros((1, (h + 15) // 16, (w + 15) // 16, 2), dtype="<f4"))
            print('N7_REFERENCE {"accepted":[1],"referenceOnly":true}', flush=True)
            return
        if burst.count < 2:
            raise ValueError("empty RAW burst")
        accepted, positions, details = dis_grids(burst)
        t = monotonic()
        spec = burst.finish()
        t2 = monotonic()
        write_alignment(job, accepted, positions)
        end = monotonic()
        details.update(accepted=accepted.tolist(), registrationMs=round(1000*(end-start),2),
                       finishMs=round(1000*(t2-t),2), writeMs=round(1000*(end-t2),2),
                       planesStartedBeforeFinal=burst.before_final, frameWaitMs=round(1000*burst.wait,2))
        print("N7_DIS_NEON", json.dumps(details), flush=True)
    except Exception as exc:
        print("N7_DIS_ERROR", type(exc).__name__, str(exc), flush=True)
        raise
    if spec.get("measureNoise"):
        try:
            noise = measure_noise(job, w, h, accepted, positions)
            (job / "n7-neif.json").write_text(json.dumps(noise, allow_nan=False), encoding="utf-8")
        except (OSError, ValueError, ImportError, MemoryError, np.linalg.LinAlgError) as error:
            print("N7_NEIF unavailable:", error, flush=True)


if __name__ == "__main__":
    main(Path(sys.argv[1]))
