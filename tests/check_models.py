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
spec=json.loads((ROOT/'docs/ema197000.json').read_text())['assets']
z=zipfile.ZipFile(apk)
for name,sha in spec.items():
 if hashlib.sha256(z.read('assets/n7v5/'+name)).hexdigest()!=sha:
  raise ValueError('Unexpected model: '+name)
graphs={}
for name in ['frame','prior','prior-compatible']:
 b=z.read('assets/n7v5/'+name+'.tflite');g=at(ptr(0),2,0)
 io=[(text(at(g,0,i),3),vector(at(g,0,i),0)) for i in vector(g,1)+vector(g,2)]
 print(name,io)
 graphs[name]=io
if json.loads((ROOT/'docs/model-io.json').read_text())!=json.loads(json.dumps(graphs)):
 raise ValueError('Unexpected model shapes')
for name,sha in json.loads((ROOT/'docs/contexts197.json').read_text()).items():
 if hashlib.sha256(z.read('assets/n7-nezha/'+name)).hexdigest()!=sha:
  raise ValueError('Unexpected QNN context: '+name)
z.close()
print('Verified N7 models, shapes and contexts')
