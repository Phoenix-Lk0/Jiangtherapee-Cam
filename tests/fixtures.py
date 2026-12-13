import hashlib, json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build/fixtures"
BUILD.mkdir(exist_ok=True, parents=True)
def sha(path):
 with path.open("rb") as stream:
  return hashlib.file_digest(stream, "sha256").hexdigest()

import struct,tifffile,numpy as np
out=BUILD/'op';out.mkdir(exist_ok=True)
S=np.array([[.4124564,.3575761,.1804375],[.2126729,.7151522,.0721750],[.0193339,.1191920,.9503041]])
C=np.array([[1.277,-.273,-.004],[-.114,1.292,-.178],[.031,-.550,1.519]])
F=np.array([[56,49,18],[28,92,8],[2,12,91]])/128
def mat(code,m):
 return (code,'2i',9,tuple(t for v in m.flat for t in (round(v*1000000),1000000)),False)
def save(name,pixels,fm=True,bayer=False,ev=0,op=b'',software=None,ccm=C,order='<',compression=None):
 h,w=pixels.shape[:2]
 tags=[(271,'s',0,'JCam QA',False),(272,'s',0,'PJZ110 synthetic',False),
       (50706,'B',4,(1,4,0,0),False),(50707,'B',4,(1,3,0,0),False),
       (50708,'s',0,'JCam QA color and shading',False),(50714,'H',1,512,False),(50717,'I',1,16383,False),
       (50719,'I',2,(0,0),False),(50720,'I',2,(w,h),False),
       (50728,'2I',3,(1,1)*3,False),(50730,'2i',1,(round(ev*10000),10000),False),
       (50778,'H',1,21,False),(50779,'H',1,17,False),(50829,'I',4,(0,0,h,w),False),
       (33434,'2I',1,(1,80),False),(34855,'H',1,320,False),(33437,'2I',1,(18,10),False),
       (37386,'2I',1,(88,10),False),(306,'s',0,'2026:12:14 00:00:00',False)]
 for i in range(2):
  tags.append(mat(50721+i,np.linalg.inv(S@ccm)))
  if fm:tags.append(mat(50964+i,F if fm==True else F@C))
 if bayer:
  tags.extend([(33421,'H',2,(2,2),False),(33422,'B',4,(0,1,1,2),False),
             (50710,'B',3,(0,1,2),False),(50711,'H',1,1,False)])
 if op:tags.append((51009,7,len(op),op,False))
 tifffile.imwrite(out/(name+'.dng'),np.rint(512+15871*pixels).astype('u2'),metadata=None,compression=compression,software=software or ('JCam test' if bayer else 'JCam N7 V5'),extratags=tags,byteorder=order,photometric=32803 if bayer else 34892)
def grid(h,w,strengths):
 n=17
 gy,gx=np.mgrid[-1:1:17j,-1:1:17j]
 op=struct.pack('>I',4)
 y,x=np.meshgrid((np.arange(h)+.5)/h,(np.arange(w)+.5)/w,indexing='ij')
 iy,ix=(y*(n-1)).astype(int),(x*(n-1)).astype(int)
 dy,dx=y*(n-1)-iy,x*(n-1)-ix
 img=np.empty((h,w))
 for row,col in np.ndindex(2,2):
  g=strengths[2*row+col]**((gx**2+gy**2)/2)
  block=struct.pack('>10I4dI',row,col,h,w,0,1,2,2,n,n,1/(n-1),1/(n-1),0,0,1)+g.astype('>f4').tobytes()
  op+=struct.pack('>4I',9,0x1030000,1,len(block))+block
  gxy=((1-dy)*((1-dx)*g[iy,ix]+dx*g[iy,ix+1])+dy*((1-dx)*g[iy+1,ix]+dx*g[iy+1,ix+1]))
  img[row::2,col::2]=.20/gxy[row::2,col::2]
 return op,img
if __name__=='__main__':
 for label,g in [('strong',[4.93,4.49,4.49,4.45]),('unity',[1]*4),('mild',[1.2]*4),('coloronly',[1.35,1.2,1.2,1.2])]:
  op,img=grid(864,1152,g)
  save(label,img,True,True,op=op)
  if label=='strong':save('bare',img,True,True)
 y,x=np.mgrid[:384,:512]
 m=np.array([[.23,.11,.085],[.10,.18,.09],[.11,.10,.17],[.23,.18,.10],[.12,.13,.13],[.20,.20,.20]])
 rgb=m[(x//86)%6]*(.75+.35*y[...,None]/384)
 rgb[280:,:,:]=np.linspace(.02,.91,512)[None,:,None]
 for k,f in [('bad',True),('removed',False),('valid','real')]:
  save(k,rgb,f)
 save('bigend',rgb,order='>')
 save('display',rgb,ccm=np.eye(3))
 save('bright',rgb,True,ev=1.05)
 save('brightRef',rgb,False,ev=1.05)
 save('generic',rgb,False,ev=1.05,software='unrelated')
 print('Fixtures',len(list(out.glob('*.dng'))))

 for name,f1,f2 in [('removed',0*F,0*F),('bad',F,F),('valid',F@C,F@C),('mixed',F,F@C)]:
  d=dict(analog=[1]*3,neutral=[1]*3,profiles=[dict(color=np.linalg.inv(S@C).flatten().tolist(),
         calibration=np.eye(3).flatten().tolist(),forward=f.flatten().tolist(),illuminant=t) for f,t in [(f1,21),(f2,17)]])
  (out/(name+'.json')).write_text(json.dumps(d))
