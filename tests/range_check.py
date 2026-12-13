"""Check the APK's arm64 RC3 math against its unaccelerated implementation."""
import os,sys,numpy as np, pathlib
import capture, pipeline, engine, mobile, gallery_fast, darkroom, linear_dng, tifffile
lib=capture.native
assert lib and gallery_fast._FAST_LIB
rng=np.random.default_rng(1003)
source=pathlib.Path(sys.argv[1])
maximum=0.
for amount in (0,10,60,100):
    for h,w in [(17,67),(165,259),(91,80)]:
        frame=rng.random((h,w,3),dtype='f')*rng.uniform(.01,5.,(h,w,1)).astype('f')
        frame[0,:,:]=0.
        frame[1,:,:]=1.
        frame[2,:,:]=.8
        frame[3,:,:]=.99
        rgb=pipeline.prepare_scene(frame,pipeline.Basic(0,amount,0),True)
        actual=np.zeros((1,3,h,w),'f')
        lib.jtl_model(frame.ctypes.data,actual.ctypes.data,w*h,rgb.bend)
        assert np.max(abs(engine.hwc(actual)-rgb.model_input()))<2e-6
        proposal=rng.random((1,3,h,w),dtype='f')
        region=np.s_[1:h-2,3:w-3]
        for missing in (None,rng.integers(0,256,(h,w+4),dtype='u1')[1:h-2,3:w-3],np.zeros((h-3,w-6),'u1')):
            test=proposal.copy()
            base,t=rgb.crop(region).display_range()
            oracle=engine.hwc(proposal)[region]
            ref=pipeline.automatic(base,oracle,100,missing,transfer=t)
            lib.jtl_look(frame.ctypes.data,test.ctypes.data,None if missing is None else missing.ctypes.data,
                         w,w+3,w-6,h-3,h*w,0 if missing is None else missing.strides[0],rgb.bend)
            diff=float(np.max(abs(ref-engine.hwc(test)[region])))
            maximum=max(maximum,diff)
            assert diff<2e-6,diff
            assert np.array_equal(proposal[:,:,:1],test[:,:,:1])
            if missing is None:
                mask=frame[region].max(axis=2)<1-rgb.bend
                assert np.array_equal(engine.hwc(test)[region][mask],oracle[mask])
print('RC3 model, central tile, unchanged linear pixels and mask stride PASS, peak delta',maximum,flush=True)
with engine.raw_core.Reader(source) as raw:
    a=raw.raw_image_visible
    pat=raw.raw_pattern
    cal=capture.Calibration.resolve(raw,a,pat)
    left,top,w,h=raw.visible_crop
    left-=raw.sizes.left_margin
    top-=raw.sizes.top_margin
    sites=cal.evidence(a,pat,top,left,h,w,lambda:False)
    print('R7',cal,'fully lost cells',int((sites.min(axis=2)==255).sum()),flush=True)
    for y,x in ((1,0),(0,1),(1,1),(0,0)):
        args=(a,pat,top+y,left+x,353,509,lambda:False)
        fast=cal.evidence(*args)
        capture.native=None
        slow=cal.evidence(*args)
        capture.native=lib
        assert np.array_equal(fast,slow)
print('CFA phase parity PASS',flush=True)
from fast_preview import save_cached,read_cached
path=source.with_name('op')/'strong.dng'
p=engine.load(path)
p.clipping=np.full(p.preview_master.shape[:2],123,'u1')
key=source.with_name('test-r7.cr3')/'probe.npz'
save_cached(p,key)
q=read_cached(path,key)
assert q is not None and np.array_equal(q.clipping,p.clipping) and np.array_equal(q.proxy,p.proxy)
print('Cached mask PASS',flush=True)
# Exercise a clipped linear file and the compressed-raster path using the
# same normalized pixels. Limit fixtures to the isolated test directory.
ref=None
for tag in ('uncompressed','deflate'):
    q=source.with_name('op')/(tag+'.dng')
    outputs=[]
    for edge in (None,233):
        d={}
        im,_=linear_dng.read(q,edge,lambda:False,info=d)
        assert np.isfinite(im).all() and d['clipping'].max()==255
        outputs.extend([im.copy(),d['clipping']])
    if ref:
        for a,b in zip(ref,outputs):
            assert np.max(np.abs(a.astype('f')-b))<2e-6
    ref=outputs
print('Clipped Linear DNG compressed/uncompressed, preview/export PASS',flush=True)
print('PASS RC3',flush=True)
os._exit(0)
