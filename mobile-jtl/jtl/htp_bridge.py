"""Out-of-process QNN execution with a bounded, job-private shared tensor."""
import mmap, os, select, subprocess, tempfile, time, sys
from pathlib import Path

SIDE=320
PIX=SIDE*SIDE
class Htp:
    def __init__(self,mode='vivid'):
        self.proc=None
        self.mem=None
        self.elapsed=0.
        lib=os.environ['JTL_LIB']
        apk=os.environ.get('JTL_APK')
        if not apk: raise RuntimeError('No JTL HTP classpath')
        models=Path(__file__).resolve().parent/'models'
        cache=Path(os.environ.get('JTL_NPU_CACHE',str(Path.cwd()/'htp-cache')))
        cache.mkdir(mode=0o700,exist_ok=True)
        # Keep the runner's OpenCL vendor path out of ART's class loader.
        # FastRPC must be resolved through Android's public library namespace.
        env=dict(CLASSPATH=apk,LD_LIBRARY_PATH='/system/lib64:'+lib,
                 PATH='/system/bin',ANDROID_ROOT='/system',ANDROID_DATA='/data',TMPDIR=str(Path.cwd()))
        for k in ('ANDROID_ART_ROOT','ANDROID_I18N_ROOT','ANDROID_TZDATA_ROOT','ANDROID_RUNTIME_ROOT','BOOTCLASSPATH','DEX2OATBOOTCLASSPATH','SYSTEMSERVERCLASSPATH','EXTERNAL_STORAGE','ADSP_LIBRARY_PATH'):
            if k in os.environ:env[k]=os.environ[k]
        with tempfile.NamedTemporaryFile(dir=Path.cwd(),prefix='htp-',suffix='.bin') as fp, tempfile.TemporaryFile(dir=Path.cwd()) as log:
            fp.truncate(PIX*26*4)
            self.mem=mmap.mmap(fp.fileno(),PIX*26*4)
            self.proc=subprocess.Popen(['/system/bin/app_process','-Djava.io.tmpdir='+str(Path.cwd()),'/system/bin',
                'com.prismraw.camera.JtlHtp',lib,str(models),str(cache),fp.name,mode],env=env,
                stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=log,bufsize=0)
            try:self.wait(b'R',12)
            except Exception as e:
                self.close()
                log.seek(0)
                lines=log.read(4096).decode('utf8','replace').splitlines()
                cause=next((s for s in lines if any(k in s for k in ('Exception','Error','failed','FATAL'))),' '.join(lines[-2:]))
                raise RuntimeError(f'HTP {cause[:260] or e}') from e
    def wait(self,ack,timeout=4):
        p=self.proc
        end=time.monotonic()+timeout
        # Qualcomm may emit a LIBNATIVE banner on stdout while compiling
        # a fresh graph. Ignore complete startup lines, never op responses.
        fresh=ack==b'R'
        line_start=True
        for _ in range(4096 if fresh else 1):
            if not select.select([p.stdout],[],[],max(0,end-time.monotonic()))[0]:break
            byte=p.stdout.read(1)
            if not byte:break
            if line_start and byte==ack:return
            line_start=byte==b'\n'
        raise RuntimeError('JTL HTP worker unavailable or timed out')
    def run(self,index):
        start=time.monotonic()
        op=bytes([index])
        self.proc.stdin.write(op)
        self.wait(op)
        self.elapsed+=time.monotonic()-start
    def close(self):
        p,self.proc=self.proc,None
        if p:
            try:
                p.stdin.close()
                try:p.wait(timeout=.35)
                except subprocess.TimeoutExpired:
                    p.kill()
                    p.wait()
            finally:p.stdout.close()
        if self.mem is not None:
            self.mem.close()
            self.mem=None
    def __del__(self):
        self.close()

def demosaic(signal,pattern,gain,cancelled,progress):
    import numpy as np
    import sensor
    h,w=signal.shape
    dy,dx=next((r,s) for r in range(2) for s in range(2)
               if np.array_equal(np.roll(pattern,(r,s),(0,1)),sensor.GRBG))
    # 15 half-scale 3x3 convolutions plus a final full-scale 3x3.
    # Reflect at the sensor border before shifting to canonical phase.
    # Reflecting twice would move the edge by one pixel on non-GRBG CFA.
    side=512
    halo=36
    core=side-2*halo
    rows,cols=h+2*dy+h%2,w+2*dx+w%2
    def index(n,offset,extent):
        return np.pad(np.arange(n),(halo+offset,halo+offset+n%2+max(0,core-extent)),mode='reflect')
    iy,ix=index(h,dy,rows),index(w,dx,cols)
    out=np.empty((h,w,3),'f')
    total=((rows+core-1)//core)*((cols+core-1)//core)
    count=0
    proc=Htp('bayer')
    try:
        src=np.ndarray((side,side,3),'f',buffer=proc.mem)
        dst=np.ndarray(src.shape,'f',buffer=proc.mem,offset=PIX*13*4)
        src.fill(0)
        for top in range(0,rows,core):
            for left in range(0,cols,core):
                if cancelled():raise InterruptedError('Cancelled')
                y=max(0,min(top,rows-core))
                x=max(0,min(left,cols-core))
                block=signal[iy[y:y+side,None],ix[None,x:x+side]]
                for r in range(2):
                    for s in range(2):
                        src[r::2,s::2,sensor.GRBG[r,s]]=block[r::2,s::2]
                proc.run(9)
                a,b=max(dy,top),max(dx,left)
                c,d=min(dy+h,top+core),min(dx+w,left+core)
                if c>a and d>b:
                    out[a-dy:c-dy,b-dx:d-dx]=dst[halo+a-y:halo+c-y,halo+b-x:halo+d-x]
                count+=1
                if progress:progress(count,total)
        print('JTL GRBG HTP tiles',count,'infer',proc.elapsed,file=sys.stderr,flush=True)
    finally:
        proc.close()
    np.maximum(out,0,out=out)
    np.power(out,2.2,out=out)
    out*=gain
    return out
