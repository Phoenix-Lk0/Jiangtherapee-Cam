/* JTL Vivid CPU chroma. Same scene-linear input, separable radius four,
 * shared Cb/Cr weight and fixed-luma gamut limit as the OpenCL kernels.
 * No strided array ufuncs, vendor libraries or optional instruction sets. */
#include <math.h>
#include <pthread.h>
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>

typedef struct { float b, r; } UV;
typedef struct { float r, g, b; } RGB;
typedef struct {
    const float *src;
    float *dst;
    int w,h,begin,end;
    float scale;
    RGB *encoded;
    UV *raw,*blur;
} Strip;

static inline int bound(int k, int size) {
    return k<0 ? 0 : (k>=size ? size-1 : k);
}
static inline float encode(float x) {
    return x<=.0031308f ? 12.92f*x : 1.055f*powf(x,1.f/2.4f)-.055f;
}
static inline float decode(float x) {
    return x<=.04045f ? x/12.92f : powf((x+.055f)/1.055f,2.4f);
}
static inline float limit(float c,float d) {
    if (d<0) return c/fmaxf(-d,1e-8f);
    if (d>0) return fmaxf(1-c,0)/fmaxf(d,1e-8f);
    return 1;
}

static inline UV joint(const UV *const rows[9], int x, int width, float scale) {
    static const float spatial[]={.45f,.64f,.82f,.95f,1.f,.95f,.82f,.64f,.45f};
    const UV c=rows[4][x];
    float sb=0, sr=0, sum=1;
    for (int k=0;k<9;k++) {
        if (k==4) continue;
        // Zero width marks a vertical pass with pre-clamped row pointers.
        const UV v=rows[k][width ? bound(x+k-4,width) : x];
        const float b=v.b-c.b, r=v.r-c.r;
        const float weight=spatial[k]*expf(-(b*b+r*r)*scale);
        sb+=b*weight;
        sr+=r*weight;
        sum+=weight;
    }
    return (UV){c.b+sb/sum,c.r+sr/sum};
}

static void horizontal(Strip *s,int y) {
    int w=s->w;
    const float *p=s->src+3*(size_t)y*w;
    RGB *enc=s->encoded+(y%5)*w;
    UV *raw=s->raw+(y%5)*w;
    UV *filtered=s->blur+(y%9)*w;
    for (int x=0;x<w;x++,p+=3) {
        RGB c={encode(p[0]),encode(p[1]),encode(p[2])};
        const float l=.2126f*c.r+.7152f*c.g+.0722f*c.b;
        enc[x]=c;
        raw[x]=(UV){(c.b-l)/1.8556f,(c.r-l)/1.5748f};
    }
    const UV *rows[9];
    for (int k=0;k<9;k++) rows[k]=raw;
    for (int x=0;x<w;x++) filtered[x]=joint(rows,x,w,s->scale);
}

static void *render(void *arg) {
    Strip *s=arg;
    const int w=s->w;
    int next=bound(s->begin-4,s->h);
    for (int y=s->begin;y<s->end;y++) {
        // Keep the original centre through y+4 and filtered rows y-4..y+4.
        while (next<=y+4 && next<s->h) horizontal(s,next++);
        const UV *rows[9];
        for (int k=0;k<9;k++) rows[k]=s->blur+(bound(y+k-4,s->h)%9)*w;
        const RGB *enc=s->encoded+(y%5)*w;
        const UV *raw=s->raw+(y%5)*w;
        const float *in=s->src+3*(size_t)y*w;
        float *out=s->dst+3*(size_t)y*w;
        for (int x=0;x<w;x++,in+=3,out+=3) {
            const UV uv=joint(rows,x,0,s->scale);
            const float r=1.5748f*(uv.r-raw[x].r);
            const float b=1.8556f*(uv.b-raw[x].b);
            const float g=-(.2126f*r+.0722f*b)/.7152f;
            const RGB c=enc[x];
            const float a=fminf(1,fminf(limit(c.r,r),fminf(limit(c.g,g),limit(c.b,b))));
            if (a>0 && (r!=0 || b!=0)) {
                out[0]=decode(c.r+r*a);
                out[1]=decode(c.g+g*a);
                out[2]=decode(c.b+b*a);
            } else {
                out[0]=in[0]; out[1]=in[1]; out[2]=in[2];
            }
        }
    }
    return NULL;
}

int jtl_chroma(const float *src, size_t input, float *dst, size_t output,
               int w, int h, float scale) {
    if (!src || !dst || src==dst || w<1 || h<1 || w>65536 || h>65536 ||
        !isfinite(scale) || scale<=0 || input!=3*(size_t)w*h || output!=input) return 0;
    enum { MAX_WORKERS=4 };
    int n=1;
    long cpus=sysconf(_SC_NPROCESSORS_ONLN);
    while (n<MAX_WORKERS && n<cpus && h>=48*(n+1) && input>=3*32768*(n+1)) n++;
    // Allocate before writing any output. This is 172 bytes/column/worker.
    RGB *rgb=malloc(5*n*w*sizeof(RGB));
    UV *uv=malloc(14*n*w*sizeof(UV));
    if (!rgb || !uv) { free(rgb); free(uv); return 0; }
    Strip job[MAX_WORKERS];
    pthread_t thread[MAX_WORKERS];
    int started[MAX_WORKERS]={0};
    for (int i=0;i<n;i++) {
        job[i]=(Strip){src,dst,w,h,i*h/n,(i+1)*h/n,scale,rgb+5*i*w,
                       uv+14*i*w,uv+(14*i+5)*w};
        if (i<n-1 && pthread_create(&thread[i],NULL,render,&job[i])==0) started[i]=1;
        else render(&job[i]);
    }
    for (int i=0;i<n-1;i++) if (started[i]) pthread_join(thread[i],NULL);
    free(rgb);
    free(uv);
    return 1;
}
