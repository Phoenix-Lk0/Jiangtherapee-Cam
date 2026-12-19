// N7 auxiliary DNG only. Use the existing LibRaw revision, with thread-local decoder scratch.
#include <libraw/libraw.h>
#include <jni.h>
#include <fstream>
#include <sstream>
#include <memory>
#include <unistd.h>
#include <android/log.h>
#include "compact.hpp"
#include "packed10.hpp"
#include <arm_neon.h>

// Classic's 31x31 global L1 search. Both matrices are uint8 after the
// original NumPy conversion. x0,y0 are half-guide offsets at shift (-15,-15).
extern "C" __attribute__((visibility("default"))) int n7_coarse(
        const uint8_t* ref,const uint8_t* half,uint32_t* costs,
        int h,int w,int rows,int cols,int y0,int x0) {
    if (!ref || !half || !costs || h<=0 || w<=0 || h>4096 || w>4096 ||
        x0<0 || y0<0 || x0+4LL*(w-1)+30>=cols || y0+4LL*(h-1)+30>=rows) return 0;
    try {
        // Each phase is independent. Keep the scratch allocations outside
        // the parallel section so allocation failure can use the CV fallback.
        const int pitch=w+7;
        const size_t plane=size_t(pitch)*(h+7);
        std::vector<uint8_t> scratch(3*plane);
        #pragma omp parallel for num_threads(3) schedule(static)
        for(int group=0; group<3; ++group) {
            auto* tmp=scratch.data()+group*plane;
            for(int phase=group;phase<16;phase+=3) {
                int dx=phase%4,dy=phase/4;
                for(int y=0;y<h+(30-dy)/4;++y) {
                    const auto* src=half+size_t(y0+4*y+dy)*cols+x0+dx;
                    auto* row=tmp+size_t(y)*pitch;
                    for(int x=0;x<w+(30-dx)/4;++x)row[x]=src[4*x];
                }
                for(int sy=dy;sy<31;sy+=4)for(int sx=dx;sx<31;sx+=4) {
                    uint32x4_t sum=vdupq_n_u32(0);
                    uint32_t tail=0;
                    for(int y=0;y<h;++y) {
                        const auto* a=ref+size_t(y)*w;
                        const auto* b=tmp+size_t(y+sy/4)*pitch+sx/4;
                        int x=0;
                        for(;x+16<=w;) {
                            // At most 128 * 2 * 255 per u16 lane.
                            uint16x8_t acc=vdupq_n_u16(0);
                            const int end=std::min(x+2048,w);
                            for(;x+16<=end;x+=16)
                                acc=vpadalq_u8(acc,vabdq_u8(vld1q_u8(a+x),vld1q_u8(b+x)));
                            sum=vpadalq_u16(sum,acc);
                        }
                        for(;x<w;++x)tail+=std::abs(int(a[x])-int(b[x]));
                    }
                    costs[sy*31+sx]=vaddvq_u32(sum)+tail;
                }
            }
        }
        return 1;
    } catch(const std::exception&) {return 0;}
}

extern "C" JNIEXPORT jboolean JNICALL Java_com_prismraw_camera_N7Job_expandRaw10(
        JNIEnv* env,jclass,jobject input,jobject output,jint w,jint h) {
    const jlong n=jlong(w)*h;
    if (!input || !output || w<4 || h<2 || w%4 || h%2 || n>0x3fffffff ||
        env->GetDirectBufferCapacity(input)!=n/4*5 || env->GetDirectBufferCapacity(output)!=n*2)
        return JNI_FALSE;
    auto* src=static_cast<const unsigned char*>(env->GetDirectBufferAddress(input));
    auto* dst=static_cast<unsigned short*>(env->GetDirectBufferAddress(output));
    if (!src || !dst || (uintptr_t(dst)&1)) return JNI_FALSE;
    n7::unpack10(src,dst,unsigned(n/4));
    return JNI_TRUE;
}

// Phase-specific precomputed LUTs come from the exact same NumPy path used by Classic.
// Keeping both input and output contiguous removes four strided array gathers per frame.
extern "C" __attribute__((visibility("default"))) void n7_sensor_codes(
    const uint16_t* __restrict src, uint16_t* __restrict dst, int w, int h,
    const uint16_t* a,const uint16_t* b,const uint16_t* c,const uint16_t* d) {
    for(int y=0;y<h;++y) {
        const auto* l=y%2?c:a;
        const auto* r=y%2?d:b;
        for(int x=0;x<w;x+=2){dst[x]=l[src[x]];dst[x+1]=r[src[x+1]];}
        src+=w;dst+=w;
    }
}

struct CameraRaw : LibRaw {using LibRaw::adjust_bl;};
static std::string path(JNIEnv* env,jstring v){
 const char* text=env->GetStringUTFChars(v,nullptr);
 if(!text)throw std::runtime_error("Missing RAW path");
 std::string s(text);env->ReleaseStringUTFChars(v,text);return s;
}
using std::vector;
static uint32_t be32(const unsigned char*p){return uint32_t(p[0])<<24|uint32_t(p[1])<<16|uint32_t(p[2])<<8|p[3];}
static double be64f(const unsigned char*p){uint64_t u=uint64_t(be32(p))<<32|be32(p+4);double d;memcpy(&d,&u,8);return d;}
static float be32f(const unsigned char*p){uint32_t u=be32(p);float d;memcpy(&d,&u,4);return d;}
struct Gain {int top,left,bottom,right,rp,cp,h,w;double sy,sx,oy,ox;vector<float>data;};
struct CheckGain {CameraRaw& lib; vector<Gain> gains;
 void opcodes(){
  auto&lev=lib.imgdata.color.dng_levels;
  for(int stage=0;stage<3;stage++){
   auto &op=lev.rawopcodes[stage];if(!op.len)continue;const auto*p=(const unsigned char*)op.data;size_t at=4;if(op.len<4)throw std::runtime_error("Truncated DNG opcodes");uint32_t count=be32(p);if(count>256)throw std::runtime_error("Too many DNG opcodes");
   for(uint32_t i=0;i<count;i++){
    if(at+16>op.len)throw std::runtime_error("Truncated DNG opcode header");int id=be32(p+at),flags=be32(p+at+8);uint32_t n=be32(p+at+12);at+=16;if(n>op.len-at)throw std::runtime_error("Truncated DNG opcode body");const auto*b=p+at;
    if(id==9&&stage==1){
     if(n<76)throw std::runtime_error("Invalid GainMap");Gain g;g.top=be32(b);g.left=be32(b+4);g.bottom=be32(b+8);g.right=be32(b+12);int plane=be32(b+16),planes=be32(b+20);g.rp=be32(b+24);g.cp=be32(b+28);g.h=be32(b+32);g.w=be32(b+36);g.sy=be64f(b+40);g.sx=be64f(b+48);g.oy=be64f(b+56);g.ox=be64f(b+64);int mp=be32(b+72);
     if(plane!=0||planes!=1||mp!=1||g.w<1||g.h<1||g.w>256||g.h>256||n!=76+size_t(g.w)*g.h*4||g.rp<1||g.cp<1||!(g.sx>0&&g.sy>0))throw std::runtime_error("Unsupported GainMap layout");
     for(int j=0;j<g.w*g.h;j++){float v=be32f(b+76+j*4);if(!std::isfinite(v)||v<=0||v>64)throw std::runtime_error("Invalid GainMap value");g.data.push_back(v);}gains.push_back(std::move(g));
    }else if(!(flags&1))throw std::runtime_error("Unsupported required DNG opcode "+std::to_string(id));at+=n;
   }
  }
 }
};
static std::string compact(const std::string& input,const std::string& prefix){
 auto decoder=std::make_unique<CameraRaw>();
 auto& lib=*decoder;
 auto& d=lib.imgdata;
 if(lib.open_file(input.c_str())||!d.idata.dng_version||d.idata.colors!=3||d.idata.filters<1000||
    d.sizes.raw_width>12000||d.sizes.raw_height>12000||uint64_t(d.sizes.raw_width)*d.sizes.raw_height>64000000||
    lib.unpack()||!d.rawdata.raw_image) return {};
 const auto& sz=d.sizes;
 const int w=sz.width,h=sz.height,l=sz.left_margin,t=sz.top_margin;
 auto& lev=d.color.dng_levels;
 const int bh=int(lev.dng_fcblack[4]),bw=int(lev.dng_fcblack[5]);
 if((w|h)&1 || w<64 || h<64 || l+w>sz.raw_width || t+h>sz.raw_height ||
    sz.raw_pitch<2*(l+w) || sz.raw_pitch%2 || bh<0 || bw<0 || bh>2 || bw>2) return {};
 CheckGain{lib,{}}.opcodes();
 n7::Levels levels{};
 levels.white=lev.dng_whitelevel[0];
 int phase[4];
 for(int p=0;p<4;p++){
   int y=t+p/2,x=l+p%2,c=lib.COLOR(y,x);
   if(c<0||c>3)return {};
   phase[p]=c==3?1:c;
   levels.black[p]=lev.dng_fblack+lev.dng_fcblack[c];
   if(bh && bw)levels.black[p]+=lev.dng_fcblack[6+(y%bh)*bw+x%bw];
 }
 if(!levels.valid())return {};
 for(int y=0;y<8;y++)for(int x=0;x<8;x++){
   if(lib.COLOR(t+y,l+x)!=lib.COLOR(t+(y&1),l+(x&1)))return {};
 }
 auto& color=d.color;const auto& raw=d.rawdata.color;
 lib.adjust_bl();
 const bool perChannel=std::all_of(raw.linear_max,raw.linear_max+4,[](auto level){return level>0;});
 if(!std::isfinite(raw.cam_mul[1])||raw.cam_mul[1]<=0)return {};
 std::ostringstream json;json.precision(10);
 json<<"{\"width\":"<<w<<",\"height\":"<<h<<",\"flip\":"<<sz.flip<<",\"white\":"<<levels.white<<",\"phase\":[";
 for(int p=0;p<4;p++)json<<(p?",":"")<<phase[p];
 json<<"],\"classic\":[";
 for(int p=0;p<4;p++){
    const int c=lib.COLOR(p/2,p%2);
    const auto black=color.cblack[c];
    auto white=perChannel?unsigned(raw.linear_max[c]):raw.maximum;
    if(white<=black)white=raw.maximum;
    if(white<=black||white>65535)return {};
    const float wb=raw.cam_mul[c];
    if(c!=3&&(!std::isfinite(wb)||wb<=0))return {};
    json<<(p?",":"")<<"["<<black<<","<<white-black<<","<<(wb>0?double(wb)/raw.cam_mul[1]:1.)<<"]";
 }
 json<<"]}";
 std::ofstream sensor(prefix+".u16",std::ios::binary);
 if(sz.raw_pitch==2*w && !l)
   sensor.write(reinterpret_cast<const char*>(d.rawdata.raw_image+size_t(t)*w),size_t(w)*h*2);
 else for(int y=0;y<h;y++)
   sensor.write(reinterpret_cast<const char*>(d.rawdata.raw_image+size_t(y+t)*(sz.raw_pitch/2)+l),w*2);
 sensor.close();if(!sensor)return {};
 std::ofstream file(prefix+".levels",std::ios::binary);
 file.write(reinterpret_cast<const char*>(&levels),sizeof(levels));file.close();
 return file?json.str():std::string{};
}
extern "C" JNIEXPORT jstring JNICALL Java_com_prismraw_camera_N7Job_compactRaw(JNIEnv* env,jclass,jstring input,jstring prefix){
 try {
   auto r=compact(path(env,input),path(env,prefix));if(!r.empty())return env->NewStringUTF(r.c_str());
 }catch(const std::exception& ex){__android_log_print(ANDROID_LOG_WARN,"JCamN7","Aux RAW fallback: %s",ex.what());}
 return nullptr;
}
