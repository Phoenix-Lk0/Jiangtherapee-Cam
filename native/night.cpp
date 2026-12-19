#include <android/bitmap.h>
#include <android/asset_manager_jni.h>
#include <android/log.h>
#include <fcntl.h>
#include <jni.h>
#include <sys/mman.h>
#include <sys/resource.h>
#include <sys/stat.h>
#include <sys/system_properties.h>
#include <unistd.h>

#include <algorithm>
#include <array>
#include <cmath>
#include <future>
#include <functional>
#include <mutex>
#include <optional>
#include <string_view>
#include <vector>

#include <jni.h>
#include <android/bitmap.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/resource.h>
#include <chrono>
#include <memory>
#include <future>
#include "compact.hpp"
#include "n7_render.hpp"
#include "n7_preview.hpp"
#include "n7_dng_raster.hpp"
using namespace std;
using U=unsigned;
using Clock=chrono::steady_clock;
double now(){return chrono::duration<double,milli>(Clock::now().time_since_epoch()).count();}
void check(bool b,const char*m){if(!b) throw runtime_error(m);}
struct Map{
 void* data;size_t size;
 Map(string p,size_t n):size(n){
 int fd=open(p.c_str(),O_RDONLY|O_CLOEXEC);struct stat st;
 check(fd>=0,"Night input missing");
 bool ok=!fstat(fd,&st)&&size_t(st.st_size)==n;
 data=ok?mmap(nullptr,n,PROT_READ,MAP_PRIVATE,fd,0):MAP_FAILED;close(fd);
 check(data!=MAP_FAILED,"Night input length");
 }
 ~Map(){munmap(data,size);}
};
struct Frame{
 unique_ptr<Map> buf;n7::Levels lev{};bool compact;
 Frame(string p,size_t n){
 compact=access((p+".levels").c_str(),F_OK)==0;
 if(compact){Map l(p+".levels",20);memcpy(&lev,l.data,20);check(lev.valid(),"Night levels");}
 buf=make_unique<Map>(p+(compact?".u16":".f32"),n*(compact?2:4));
 }
 inline float get(int i,int c) const{
 return compact?(((uint16_t*)buf->data)[i]-lev.black[c])/(lev.white-lev.black[c]):((float*)buf->data)[i];
 }
};
struct Rect{U x,y,w,h;};
class Output {
public:
    Output(JNIEnv* env, jobject bitmap, U width, U height, int flip, const double* matrix,
           const n7::RenderCalibration& calibration)
        : env(env), bitmap(bitmap), width(width), height(height), flip(flip),
          preview(matrix, calibration.exposure), calibration(calibration) {
        check(!AndroidBitmap_getInfo(env, bitmap, &info) && info.format == ANDROID_BITMAP_FORMAT_RGBA_8888
            && info.width == (flip >= 5 ? height : width) && info.height == (flip >= 5 ? width : height),
            "Invalid N7 output bitmap");
        check(!AndroidBitmap_lockPixels(env, bitmap, reinterpret_cast<void**>(&pixels)), "Cannot lock output bitmap");
    }
    ~Output() { AndroidBitmap_unlockPixels(env, bitmap); }
    void paste(Rect core, const std::vector<float>& rgb) {
        const U stride = core.w * 2, plane = stride * core.h * 2;
        for (U y = core.y*2; y < (core.y+core.h)*2; ++y) {
            if (calibration.mapCount) calibration.gains(y, 2*core.x, stride, rowGains);
            for (U x = core.x*2; x < (core.x+core.w)*2; ++x) {
                const size_t i = size_t(y-2*core.y)*stride + x-2*core.x;
                U dx=x, dy=y;
                if (flip == 3) { dx=width-1-x; dy=height-1-y; }
                if (flip == 5) { dx=y; dy=width-1-x; }
                if (flip == 6) { dx=height-1-y; dy=x; }
                auto* dst = pixels + size_t(dy)*info.stride + 4*dx;
                const auto* gain = calibration.mapCount ? &rowGains[x-2*core.x] : nullptr;
                preview.pixel(rgb[i], rgb[i+plane], rgb[i+2*plane], dst, gain);
            }
        }
    }
private:
    JNIEnv* env;
    jobject bitmap;
    U width, height;
    int flip;
    AndroidBitmapInfo info{};
    uint8_t* pixels = nullptr;
    n7::Preview preview;
    const n7::RenderCalibration& calibration;
    std::vector<std::array<float, 3>> rowGains;
};
struct Tile{int x,y,sx,sy,w,h;};
struct Engine{
 int w,h,gw,gh,red,side,core;
 float noise[160];vector<unique_ptr<Frame>> frames;vector<Tile> tiles;
 unique_ptr<Map> motion;
 float enc[65537];
 Engine(string path,int W,int H,int r,int S,const float* ns):w(W),h(H),gw((w+15)/16),gh((h+15)/16),red(r),side(S),core(S*2-144){
 check(w>=16&&h>=16&&!(w%2)&&!(h%2)&&w*int64_t(h)<=64000000&&r>=0&&r<4&&core>0,"Night geometry");
 for(int i=0;i<=65536;i++)enc[i]=asinhf(i*(40.f/65536));
 copy_n(ns,160,noise);
 for(float f:noise)check(isfinite(f)&&f>0,"Night noise");
 motion=make_unique<Map>(path+"/n7-classic.bin",20+20*gw*gh*8);
 for(int f=0;f<20;f++){
 check(((uint8_t*)motion->data)[f]==1,"Night requires all frames");
 frames.emplace_back(new Frame(path+"/"+to_string(f),size_t(w)*h));}
 for(int y=0;y<h;y+=core)for(int x=0;x<w;x+=core){
 int sx=clamp(x-72,0,max(0,w-side*2)),sy=clamp(y-72,0,max(0,h-side*2));
 tiles.push_back({x,y,sx,sy,min(core,w-x),min(core,h-y)});}
 }
 float code(float a)const{
 if(!(a>=0&&a<1))return asinhf(a*40);
 float t=a*65536;int i=int(t);return enc[i]+(enc[i+1]-enc[i])*(t-i);
 }
 void pack(int index,float* dst){
 auto t=tiles.at(index);int W=w/2,H=h/2;
 #pragma omp parallel for num_threads(5) schedule(static)
 for(int f=0;f<20;f++){
 int a=f==9?0:f==0?9:f;
 const Frame& frame=*frames[a];
 auto field=(float*)((char*)motion->data+20)+a*gw*gh*2;
 auto n=noise+a*8;
 // Blur each CFA plane once in two passes, including displaced samples.
 int stride=side+48,x0=t.sx/2-24,y0=t.sy/2-24;
 vector<float> tmp(stride*(stride+4)*4),sm(stride*stride*4);
 auto reflect=[](int v,int l){v=abs(v)%(2*l-2);return min(v,2*l-2-v);};
 auto avg=[](float a,float b,float c,float d,float e){return ((a+e)+4*(b+d)+6*c)*(1.f/16);};
 for(int y=-2;y<stride+2;y++){
 int row=reflect(y+y0,H)*2*w;
 for(int c=0;c<4;c++){
 auto get=[&](int x){return frame.get(row+reflect(x+x0,W)*2+(c&1)+(c>>1)*w,c);};
 float b=get(-2),d=get(-1),e=get(0),g=get(1);
 for(int x=0;x<stride;x++){float q=get(x+2);tmp[((y+2)*stride+x)*4+c]=avg(b,d,e,g,q);b=d;d=e;e=g;g=q;}
 }}
 for(int i=0;i<stride*stride*4;i++){
 auto p=tmp.data()+i;int k=stride*4;
 sm[i]=avg(p[0],p[k],p[2*k],p[3*k],p[4*k]);}
 for(int j=0;j<side;j++)for(int i=0;i<side;i++){
 int x=t.sx/2+i,y=t.sy/2+j;
 float* p=dst+12*((f*side+((red&2)?side-1-j:j))*side+((red&1)?side-1-i:i));
 float gx=clamp((x+.5f)/8-.5f,0.f,float(gw-1)),gy=clamp((y+.5f)/8-.5f,0.f,float(gh-1));
 int l=int(gx),b=int(gy),r=min(l+1,gw-1),d=min(b+1,gh-1);gx-=l;gy-=b;
 auto shift=[&](int c){auto q=field+c;return .5f*((1-gy)*((1-gx)*q[2*(b*gw+l)]+gx*q[2*(b*gw+r)])+gy*((1-gx)*q[2*(d*gw+l)]+gx*q[2*(d*gw+r)]));};
 float X=x+shift(0),Y=y+shift(1);
 if(x>=W||y>=H||!(X>=-.5f&&Y>=-.5f&&X<W-.5f&&Y<H-.5f)){fill_n(p,12,0);continue;}
 int u=int(X+.5f),v=int(Y+.5f);
 bool sat=false;
 for(int k=0;k<4;k++){
 int c=red^k;
 float val=frame.get((2*v+c/2)*w+2*u+(c&1),c);
 sat|=val>=1;
 float mu=0;
 if(unsigned(u-x0)<unsigned(stride)&&unsigned(v-y0)<unsigned(stride))mu=sm[((v-y0)*stride+u-x0)*4+c];
 else{constexpr int a[]={1,4,6,4,1};for(int dy=-2;dy<=2;dy++)for(int dx=-2;dx<=2;dx++)mu+=frame.get((2*reflect(v+dy,H)+c/2)*w+2*reflect(u+dx,W)+(c&1),c)*(a[dy+2]*a[dx+2]/256.f);}
 p[k]=code(val);p[k+4]=code(sqrtf(n[c+4]+n[c]*max(0.f,mu)));}
 p[8]=(red&1)?X-u:u-X;p[9]=(red&2)?Y-v:v-Y;p[10]=1;p[11]=sat;
 }}
 }
 vector<float> decode(int index,const float* src){
 auto t=tiles.at(index);int n=t.w*t.h;vector<float> rgb(n*3);
 for(int y=0;y<t.h;y++)for(int x=0;x<t.w;x++){
 int i=x+t.x-t.sx,j=y+t.y-t.sy;
 if(red&1)i=2*side-1-i;if(red&2)j=2*side-1-j;
 auto p=src+12*((j/2)*side+i/2)+2*(j&1)+(i&1);
 for(int c=0;c<3;c++){float z=p[4*c];check(isfinite(z),"Night nonfinite");rgb[c*n+y*t.w+x]=.025f*sinhf(clamp(z,-7.f,7.f));}}
 return rgb;
 }
};
extern "C" JNIEXPORT jdoubleArray JNICALL Java_com_prismraw_camera_NightNet_process(JNIEnv* e,jobject obj,jstring folder,jint w,jint h,jint flip,jintArray phase,jfloatArray noise,jdoubleArray color,jfloat exposure,jobject bitmap,jobject in,jobject next,jobject out,jint side){
 try{
 double start=now();auto ptr=e->GetStringUTFChars(folder,nullptr);string path(ptr);e->ReleaseStringUTFChars(folder,ptr);
 array<int,4> cfa;float ns[160];double matrix[9];
 check(e->GetArrayLength(phase)==4&&e->GetArrayLength(noise)==160&&e->GetArrayLength(color)==9,"Night metadata");
 e->GetIntArrayRegion(phase,0,4,cfa.data());e->GetFloatArrayRegion(noise,0,160,ns);e->GetDoubleArrayRegion(color,0,9,matrix);
 int red=find(cfa.begin(),cfa.end(),0)-cfa.begin();
 check(red<4&&cfa[red^3]==2&&cfa[red^1]==1&&cfa[red^2]==1,"Night CFA");
 Engine engine(path,w,h,red,side,ns);
 n7::RenderCalibration cal(path+"/n7-render.bin",w,h,cfa,exposure);
 n7::DngRaster raster(path+"/result.dng",w,h);
 unique_ptr<Output> view;if(bitmap)view.reset(new Output(e,bitmap,w,h,flip,matrix,cal));
 auto run=e->GetMethodID(e->GetObjectClass(obj),"invoke","(II)V");
 auto address=[&](jobject buf,int count){check(e->GetDirectBufferCapacity(buf)==int64_t(count)*side*side*48,"Night buffers");return (float*)e->GetDirectBufferAddress(buf);};
 float* inputs[]={address(in,20),address(next,20)};auto result=address(out,1);
 int count=engine.tiles.size();double net=0,wait=0,render=0,prep=now()-start;
 engine.pack(0,inputs[0]);
 for(int k=0;k<count;k++){
 future<void> futurePack;
 if(k+1<count)futurePack=async(launch::async,[&,k]{engine.pack(k+1,inputs[(k+1)&1]);});
 double t=now();e->CallVoidMethod(obj,run,k,count);
 if(e->ExceptionCheck())return nullptr;
 net+=now()-t;t=now();
 auto tile=engine.tiles[k];auto rgb=engine.decode(k,result);
 raster.write(tile.x,tile.y,tile.w,tile.h,rgb);
 if(view)view->paste({U(tile.x/2),U(tile.y/2),U(tile.w/2),U(tile.h/2)},rgb);
 render+=now()-t;t=now();
 if(futurePack.valid())futurePack.get();wait+=now()-t;}
 struct rusage usage{};getrusage(RUSAGE_SELF,&usage);
 double a[33]={prep,0,0,net,render,now()-start,double(usage.ru_maxrss),double(count),double(side),36,net,0,0,0,20,0,double(raster.clipped),16384,8192,57343,65535,cal.exposure,double(cal.mapCount),cal.darktableEv,cal.meterSamples,render,0,wait};
 auto v=e->NewDoubleArray(33);e->SetDoubleArrayRegion(v,0,33,a);return v;
 }catch(const exception& ex){if(!e->ExceptionCheck())e->ThrowNew(e->FindClass("java/io/IOException"),ex.what());return nullptr;}
}