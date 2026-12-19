import struct,sys
import hashlib, json, zipfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def get(offset,fmt='I'):return struct.unpack_from('<'+fmt,b,offset)[0]
def ptr(x):return x+get(x)
def field(x,k):
 t=x-get(x,'i')
 return x+get(t+4+2*k,'H') if get(t,"H")>4+2*k else 0
def vector(x,k,fmt='i'):
 p=ptr(field(x,k));return list(struct.unpack_from('<'+fmt*get(p),b,p+4))
def at(x,k,i):return ptr(ptr(field(x,k))+4*(i+1))
def text(x,k):
 p=ptr(field(x,k));return b[p+4:p+4+get(p)].decode()
apk=Path(sys.argv[1])
spec=json.loads((ROOT/'source-manifest.json').read_bytes())['entries']
def relevant(name):
 return (name.startswith('assets/n7v5/') and name.endswith('.tflite') or
         name.startswith(('assets/n7-nezha/', 'assets/nezha112/')) and name.endswith('.bin'))
graphs={}
with zipfile.ZipFile(apk) as z:
 expected=set(filter(relevant,spec))
 if set(filter(relevant,z.namelist())) != expected or any('night602' in k for k in z.namelist()):
  raise ValueError('Unexpected N7 or Night assets')
 for name in sorted(expected):
  b=z.read(name)
  if hashlib.sha256(b).hexdigest()!=spec[name]:
   raise ValueError('Unexpected file: '+name)
  if name.endswith('.tflite'):
   g=at(ptr(0),2,0)
   io=[(text(at(g,0,i),3),vector(at(g,0,i),0)) for i in vector(g,1)+vector(g,2)]
   print(name,io)
   graphs[Path(name).stem]=io
if json.loads((ROOT/'docs/model-io.json').read_bytes())!=json.loads(json.dumps(graphs)):
 raise ValueError('Unexpected model shapes')
print('Verified N7 and Night models, shapes and contexts')
