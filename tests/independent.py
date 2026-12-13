import hashlib, json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build/fixtures"
BUILD.mkdir(exist_ok=True, parents=True)
def sha(path):
 with path.open("rb") as stream:
  return hashlib.file_digest(stream, "sha256").hexdigest()

import numpy as np,ast,struct
for f in ast.parse((ROOT/'mobile-jsr-sf/n7_dng.py').read_text('utf-8')).body:
 if getattr(f,'name','') in ('field','ifd'):exec(ast.unparse(f))
w,h=4096,3072
f=field
tags={256:f(4,w),257:f(4,h),258:f(3,16),259:f(3,1),262:f(3,32803),271:f(2,'JCam'),272:f(2,'N7-Test'),273:f(4,4096),277:f(3,1),278:f(4,h),279:f(4,w*h*2),33421:f(3,2,2),33422:f(1,0,1,1,2),50706:f(1,1,4,0,0),50708:f(2,'N7 synthetic'),50713:f(3,2,2),50714:f(5,64,1,65,1,133,2,67,1),50717:f(4,4095),50721:f(10,1,1,0,1,0,1,0,1,1,1,0,1,0,1,0,1,1,1),50728:f(5,1,2,1,1,1,2),50778:f(3,21)}
header=(b'II*\x00\x08\x00\x00\x00'+ifd(tags,8)).ljust(4096,b'\0')
rng=np.random.default_rng(401)
for k in range(20):
 path=BUILD/f'ind{k}.dng'
 with path.open('wb') as fp:
  fp.write(header)
  for row in range(0,h,128):
   y,x=np.ogrid[row:row+128,:w];x=x+((k*7)%19-9 if k else 0);y=y+((k*11)%17-8 if k else 0)
   r=np.hypot(x-2150,y-1140)
   s=250+1800*x/w+220*np.sin((x+y)*.011)+175*np.cos(r*.09)+175*((x//75+y//32)%2)+rng.normal(0,5,(128,w))
   s[(x>700+k*23)&(x<920+k*23)&(y>1270)&(y<1490)]=4170
   s[((x+y)%2)==0]*=.65
   if k==13:s=rng.uniform(65,3300,(128,w))
   fp.write(s.clip(0,4095).astype('<u2').tobytes())
 print(path,sha(path))
