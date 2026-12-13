// RC3 for Android. Keep the scene linear until the model and display split.
// No colour-specific threshold. Work on contiguous RGB and central NCHW tiles.
#include <cmath>
#include <cstdint>
#include <algorithm>
#define API extern "C" __attribute__((visibility("default")))
using std::min;
using std::max;
static inline float shoulder(float v, float k, float w) {
    float u=max(v-k,0.f);
    return min(v,k)+w*(u/(w+u));
}
static inline float luminance(float r,float g,float b){
    return g+.2126f*(r-g)+.0722f*(b-g);
}
API void jtl_model(const float * __restrict scene,float * __restrict dst,int n,float w){
    float k=1.f-w;
    for(int i=0;i<n;i++){
        float r=scene[i*3],g=scene[i*3+1],b=scene[i*3+2];
        float hi=max(max(r,g),b);
        float a=hi>k ? shoulder(hi,k,w)/hi : 1.f;
        dst[i]=min(r*a,1.f); dst[i+n]=min(g*a,1.f); dst[i+n*2]=min(b*a,1.f);
    }
}
// Apply the identical RC3 divided difference to the colour displacement.
// Missing sensor evidence and over-range compression are independent.
API void jtl_look(const float * __restrict scene,float * __restrict model,
                  const uint8_t * __restrict loss, int stride, int offset,
                  int width,int height,int plane,int pitch,float w){
    float k=1.f-w;
    for(int y=0;y<height;y++){
        int j=offset+y*stride;
        for(int x=0;x<width;x++,j++){
            const float *p=scene+j*3;
            float r=p[0],g=p[1],b=p[2];
            float hi=max(r,max(g,b)), lo=min(r,min(g,b));
            int m=loss?loss[y*pitch+x]:0;
            if(!m && hi<=k) continue;
            float t=1.f;
            if(hi>k){
                float upper=w/(w+(hi-k));
                t=lo>=k ? upper*(w/(w+(lo-k))) : ((k-lo)+(hi-k)*upper)/(hi-lo);
                float floor=shoulder(lo,k,w);
                r=min(1.f,floor+t*(r-lo));g=min(1.f,floor+t*(g-lo));b=min(1.f,floor+t*(b-lo));
                t=min(1.f,max(t,0.f));
            }
            float a=m*(1.f/255.f);
            float cr=(1-a)*model[j]+a*r, cg=(1-a)*model[j+plane]+a*g, cb=(1-a)*model[j+plane*2]+a*b;
            if(t<1.f){
                float by=luminance(r,g,b);
                float lift=by<1.f ? max(luminance(cr,cg,cb)-by,0.f)/(1.f-by) : 0.f;
                cr=t*cr+(1-t)*(r+lift*(1-r)); cg=t*cg+(1-t)*(g+lift*(1-g)); cb=t*cb+(1-t)*(b+lift*(1-b));
            }
            model[j]=cr;model[j+plane]=cg;model[j+plane*2]=cb;
        }
    }
}
// Compute lost-channel confidence before white balance, one CFA phase at a time.
API void jtl_phase(const uint16_t* raw,int row_stride,int h,int w,
                   float black,float ceiling,uint8_t *out,int pitch){
    for(int y=0;y<h;y++){
        for(int x=0;x<w;x++){
            float v=(float(raw[y*row_stride+x*2])-black)/(ceiling-black);
            float s=min(1.f,max(0.f,(v-.970f)/.025f));
            out[y*pitch+x*4]=uint8_t(std::nearbyint(255.f*(s*s*(3.f-2.f*s))));
        }
    }
}
