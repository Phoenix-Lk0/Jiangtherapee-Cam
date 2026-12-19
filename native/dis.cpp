// Nano registration only. No warp, frame weighting, denoise, or RGB output.
#include "kernels.hpp"
#ifdef _WIN32
extern "C" int _fltused=0;
#define API extern "C" __declspec(dllexport)
#else
#define API extern "C" __attribute__((visibility("default")))
#endif
#define ROWS _Pragma("omp parallel for num_threads(nt) schedule(static)")

// All per-burst data is owned by the caller. Per-frame temporary storage is reused.
struct Arena {
    unsigned char *base;
    long long off=0;
    template<typename T> T* take(int n) {
        auto p=base ? reinterpret_cast<T*>(base+off) : nullptr;
        off+=(sizeof(T)*n+63)&~63ll;
        return p;
    }
};
struct Level {
    int w,h,p,q;
    ushort *a;
    short *dx,*dy;
    float *xx,*yy,*xy;
    void init(Arena& mem,int W,int H) {
        w=W;h=H;p=(w+7)&~7;q=(h+7)&~7;
        int n=p*q;
        a=mem.take<ushort>(n);
        dx=mem.take<short>(n);
        dy=mem.take<short>(n);
        xx=mem.take<float>(n/64);
        yy=mem.take<float>(n/64);
        xy=mem.take<float>(n/64);
    }
};
struct BurstData {
    Level L[5];
    ushort *half,*aux[5],*border;
    float *flow[2],*tmp,*m,*cost;
    int *line;
    long long layout(unsigned char* base,int w,int h,int nt) {
        if(w<64 || h<64 || (w|h)&1 || w>16384 || h>16384 || w*h>128000000 || nt<1 || nt>8)return 0;
        Arena mem{base};
        w>>=1;h>>=1;
        half=mem.take<ushort>(w*h);
        line=mem.take<int>((w+16)*nt);
        for(int k=2;k<=4;k++){
            w=(w+1)/2;h=(h+1)/2;
            L[k].init(mem,w,h);
            aux[k]=mem.take<ushort>(L[k].p*L[k].q);
        }
        int W=L[2].p,H=L[2].q,n=2*(W/8)*(H/8);
        border=mem.take<ushort>((W+32)*(H+32));
        for(auto& f:flow)f=mem.take<float>(n);
        tmp=mem.take<float>(n);
        m=mem.take<float>(n);
        cost=mem.take<float>(n);
        return mem.off;
    }
};
extern "C" int omp_get_thread_num();
static inline int reflect(int x,int n){return x<0 ? -x : x>=n ? n+n-2-x : x;}

// Separable 5-tap [1 4 6 4 1], REFLECT_101 on real pixels before patch padding.
// A single private line per worker, retaining integer precision until the final shift.
static void pyr(const ushort* in,int w,int h,int stride,ushort* out,const Level& dst,int* scratch,int nt){
    ROWS
    for(int y=0;y<dst.q;y++){
        int *v=scratch+omp_get_thread_num()*(w+16)+4;
        int r=2*min(y,dst.h-1);
        auto a=in+stride*reflect(r-2,h),b=in+stride*reflect(r-1,h),c=in+stride*r;
        auto d=in+stride*reflect(r+1,h),e=in+stride*reflect(r+2,h);
        for(int x=0;x<w;x++)v[x]=(a[x]+e[x])+4*(b[x]+d[x])+6*c[x];
        v[-2]=v[2];v[-1]=v[1];v[w]=v[w-2];v[w+1]=v[w-3];
        auto row=out+y*dst.p;
        for(int i=0;i<dst.w;i++){
            int x=i*2;
            row[i]=(v[x-2]+v[x+2]+4*(v[x-1]+v[x+1])+6*v[x]+128)>>8;
        }
        for(int i=dst.w;i<dst.p;i++)row[i]=row[dst.w-1];
    }
}
static void guide(BurstData& d,const ushort* raw,int w,int h,const ushort* lut,
                  const ushort* curve,bool ref,int nt){
    const ushort *a=lut,*b=a+65536,*c=b+65536,*e=c+65536;
    ROWS
    for(int y=0;y<h/2;y++){
        auto top=raw+2*y*w,bot=top+w;
        auto out=d.half+y*(w/2);
        for(int x=0;x<w;x+=2)
            out[x/2]=curve[(a[top[x]]+b[top[x+1]]+c[bot[x]]+e[bot[x+1]]+2)>>2];
    }
    ushort* in=d.half;
    w/=2;h/=2;
    int stride=w;
    for(int k=2;k<=4;k++){
        Level& l=d.L[k];
        auto out=ref?l.a:d.aux[k];
        pyr(in,w,h,stride,out,l,d.line,nt);
        w=l.w;h=l.h;stride=l.p;in=out;
    }
}
static inline short grad(int x){return short(clamp(x,-32768,32767));}
static inline float reduce8(float8 a){
    float4 v=a.lo+a.hi;
    return (v.x+v.y)+(v.z+v.w);
}
static void prepare(Level& L,int nt){
    int w=L.p,h=L.q;
    ROWS
    for(int y=0;y<h;y++){
        const auto a=L.a+max(0,y-1)*w,b=L.a+y*w,c=L.a+min(h-1,y+1)*w;
        short* dx=L.dx+y*w;short* dy=L.dy+y*w;
        for(int x=0;x<w;x++){
            int l=max(x-1,0),r=min(x+1,w-1);
            dx[x]=grad(a[r]-a[l]+2*(b[r]-b[l])+c[r]-c[l]);
            dy[x]=grad(c[l]-a[l]+2*(c[x]-a[x])+c[r]-a[r]);
        }
    }
    ROWS
    for(int y=0;y<h;y+=8)for(int x=0;x<w;x+=8){
        float8 xx=0,yy=0,xy=0;
        for(int r=0;r<8;r++){
            int j=(y+r)*w+x;
            auto vx=convert_float8(vload8(0,L.dx+j)),vy=convert_float8(vload8(0,L.dy+j));
            xx+=vx*vx; yy+=vy*vy; xy+=vx*vy;
        }
        float a=reduce8(xx),b=reduce8(yy),c=reduce8(xy),det=a*b-c*c;
        if(__builtin_fabsf(det)<.001f)det=__builtin_inff();
        int idx=(y/8)*(w/8)+(x/8);
        L.xx[idx]=a/det;L.yy[idx]=b/det;L.xy[idx]=-c/det;
    }
}
static inline float4 read4(const float* src,int x,int w){
    float4 v;
    if(x>=0 && x+4<=w)__builtin_memcpy(&v,src+x,16);
    else for(int i=0;i<4;i++)v[i]=src[clamp(x+i,0,w-1)];
    return v;
}
template<int R> static inline void filterrow(const float* src,float* dst,int w,int h,int row){
    constexpr int N=(R+R+1)*(R+R+1);
    const float* in=src+(row>=h?w*h:0);
    int y=row>=h?row-h:row;
    for(int x=0;x<w;x+=4){
        float4 v[N];
        int k=0;
        for(int i=-R;i<=R;i++){
            auto line=in+clamp(y+i,0,h-1)*w;
            for(int j=-R;j<=R;j++)v[k++]=read4(line,x+j,w);
        }
        float4 z=R==1?median1(v):median2(v);
        if(x+4<=w)__builtin_memcpy(dst+row*w+x,&z,16);
        else for(int i=0;x+i<w;i++)dst[row*w+x+i]=z[i];
    }
}
static void search(BurstData& D,int l,int nt){
    Level& L=D.L[l];
    int w=L.p,h=L.q,ws=w/8,hs=h/8,n=ws*hs;
    auto a=L.a,b=D.border;
    float *x=D.flow[l&1],*y=x+n,*tx=D.tmp,*ty=tx+n;
    float *mx=D.m,*my=mx+n,*c1=D.cost,*c2=c1+n;
    // Each propagation pass reads only the finished previous pass. Barriers
    // between stages are required even on two neighbouring thread stripes.
    #pragma omp parallel num_threads(nt)
    {
        #pragma omp for schedule(static) nowait
        for(int r=0;r<h+32;r++){
            auto src=D.aux[l]+clamp(r-16,0,h-1)*w;
            auto dst=b+r*(w+32);
            for(int j=0;j<w+32;j++)dst[j]=src[clamp(j-16,0,w-1)];
        }
        #define BLOCKS _Pragma("omp for schedule(static)") for(int gy=0;gy<hs;gy++) for(int gx=0;gx<ws;gx++)
        BLOCKS {
            if(l==4)x[gy*ws+gx]=y[gy*ws+gx]=0;
            else {
                int pw=D.L[l+1].p/8,ph=D.L[l+1].q/8;
                auto f=D.flow[(l+1)&1];
                InheritU16(f,f+pw*ph,x,y,pw,ph,ws,hs,pw,ws,gx,gy);
            }
        }
        #define RUN1(dir) BLOCKS InverseSearch##dir##1(x,y,a,b,tx,ty,w,w+32,ws,8,8,16,0,h+23,0,w+23,hs,ws,1,gx,gy)
        #define RUN2(dir) BLOCKS InverseSearch##dir##2(x,y,a,b,L.dx,L.dy,L.xx,L.yy,L.xy,tx,ty,w,w+32,ws,w,ws,8,8,16,5,hs,ws,0,h+23,0,w+23,gx,gy)
        RUN1(Fwd);
        RUN2(Fwd);
        RUN1(Bwd);
        RUN2(Bwd);
        #pragma omp for schedule(static)
        for(int r=0;r<hs*2;r++)filterrow<1>(x,mx,ws,hs,r);
        for(int pass=0;pass<8;pass++){
            #pragma omp for schedule(static)
            for(int r=0;r<hs*2;r++)filterrow<2>(pass&1?tx:mx,pass&1?mx:tx,ws,hs,r);
        }
        BLOCKS {
            int i=gy*ws+gx;
            if(x[i]==mx[i] && y[i]==my[i])continue;
            GetDisMat(x,y,c1,a,b,w,w+32,ws,8,16,0,h+23,0,w+23,hs,ws,gx,gy);
            GetDisMat(mx,my,c2,a,b,w,w+32,ws,8,16,0,h+23,0,w+23,hs,ws,gx,gy);
            CalDiff(x,y,mx,my,c1,c2,ws,hs,ws,gx,gy);
        }
    }
}
// Native raw grid at x=7.5+16*i; flow block center x=15.5+32*j.
// Upsample motion only. No intermediate warp of the Bayer mosaics.
static void output(const BurstData& d,int w,int h,float* dst){
    int nx=(w+15)/16,ny=(h+15)/16,p=d.L[2].p/8,q=d.L[2].q/8;
    for(int j=0;j<ny;j++){
        int t=(j+1)/2-1,b=t+1;
        float dy=j&1?.25f:.75f;
        t=max(t,0);b=min(b,q-1);
        for(int i=0;i<nx;i++){
            int l=(i+1)/2-1,r=l+1;
            float dx=i&1?.25f:.75f;
            l=max(l,0);r=min(r,p-1);
            for(int k=0;k<2;k++){
                auto s=d.flow[0]+k*p*q;
                dst[(j*nx+i)*2+k]=4.f*(s[t*p+l]*((1-dx)*(1-dy))+s[t*p+r]*(dx*(1-dy))+
                                       s[b*p+l]*((1-dx)*dy)+s[b*p+r]*(dx*dy));
            }
        }
    }
}
API long long n7_dis_bytes(int w,int h,int nt){
    BurstData d;return d.layout(nullptr,w,h,nt);
}
API int n7_dis_frame(unsigned char* scratch,long long bytes,int w,int h,int nt,
                     const ushort* raw,const ushort* lut,const ushort* curve,float* dst){
    BurstData d;
    auto need=d.layout(scratch,w,h,nt);
    if(!need||!scratch||bytes!=need||!raw||!lut||!curve)return -1;
    guide(d,raw,w,h,lut,curve,dst==nullptr,nt);
    if(!dst){
        for(int k=2;k<=4;k++)prepare(d.L[k],nt);
    }else{
        for(int k=4;k>=2;k--)search(d,k,nt);
        output(d,w,h,dst);
    }
    return 0;
}
