__kernel void getGrayDs4(float ratio,__global ushort *src,int sSrc,int wSrc,int hSrc,
                            __global uchar *dst,int sDst,int wDst,int hDst)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=wDst||xyPos.y>=hDst)
     {
         return;
     }
     float4 L0 = convert_float4(vload4(0,src+(xyPos.y*4+0)*sSrc+xyPos.x*4));
     float4 L1 = convert_float4(vload4(0,src+(xyPos.y*4+1)*sSrc+xyPos.x*4));
     float4 L2 = convert_float4(vload4(0,src+(xyPos.y*4+2)*sSrc+xyPos.x*4));
     float4 L3 = convert_float4(vload4(0,src+(xyPos.y*4+3)*sSrc+xyPos.x*4));
     float4 L=(L0+L1+L2+L3);
     float val=ratio*fmax(L.s0+L.s1+L.s2+L.s3-1024.f,0.f);
     val /= 64.f;
     val = clamp(val,0.f,255.f)/255.f;
     val = 255.f*native_powr(val,1.f/2.2f);
     dst[xyPos.y*sDst+xyPos.x]=convert_uchar(val);
 }
  __kernel void getGrayDs4FromRgb(float ratio,__global ushort *src,int sSrc,int wSrc,int hSrc,
                                  __global uchar *dst,int sDst,int wDst,int hDst)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=wDst||xyPos.y>=hDst)
     {
         return;
     }
     float3 L00 = convert_float3(vload3(0,src+(xyPos.y*4+0)*sSrc+xyPos.x*4*3));
     float3 L01 = convert_float3(vload3(0,src+(xyPos.y*4+0)*sSrc+xyPos.x*4*3+3));
     float3 L02 = convert_float3(vload3(0,src+(xyPos.y*4+0)*sSrc+xyPos.x*4*3+6));
     float3 L03 = convert_float3(vload3(0,src+(xyPos.y*4+0)*sSrc+xyPos.x*4*3+9));
     float3 L10 = convert_float3(vload3(0,src+(xyPos.y*4+1)*sSrc+xyPos.x*4*3));
     float3 L11 = convert_float3(vload3(0,src+(xyPos.y*4+1)*sSrc+xyPos.x*4*3+3));
     float3 L12 = convert_float3(vload3(0,src+(xyPos.y*4+1)*sSrc+xyPos.x*4*3+6));
     float3 L13 = convert_float3(vload3(0,src+(xyPos.y*4+1)*sSrc+xyPos.x*4*3+9));
     float3 L20 = convert_float3(vload3(0,src+(xyPos.y*4+2)*sSrc+xyPos.x*4*3));
     float3 L21 = convert_float3(vload3(0,src+(xyPos.y*4+2)*sSrc+xyPos.x*4*3+3));
     float3 L22 = convert_float3(vload3(0,src+(xyPos.y*4+2)*sSrc+xyPos.x*4*3+6));
     float3 L23 = convert_float3(vload3(0,src+(xyPos.y*4+2)*sSrc+xyPos.x*4*3+9));
     float3 L30 = convert_float3(vload3(0,src+(xyPos.y*4+3)*sSrc+xyPos.x*4*3));
     float3 L31 = convert_float3(vload3(0,src+(xyPos.y*4+3)*sSrc+xyPos.x*4*3+3));
     float3 L32 = convert_float3(vload3(0,src+(xyPos.y*4+3)*sSrc+xyPos.x*4*3+6));
     float3 L33 = convert_float3(vload3(0,src+(xyPos.y*4+3)*sSrc+xyPos.x*4*3+9));
     float3 L=(L00+L01+L02+L03+L10+L11+L12+L13+L20+L21+L22+L23+L30+L31+L32+L33);
     float val=ratio*fmax(L.s0+L.s1+L.s2-0.f,0.f);
     val /= 3072.f;
     val = clamp(val,0.f,255.f)/255.f;
     val = 255.f*native_powr(val,1.f/2.2f);
     dst[xyPos.y*sDst+xyPos.x]=convert_uchar(val);
 }
  __kernel void getGrayDs4FromMipi(float ratio,__global uchar *src,int sSrc,int wSrc,int hSrc,
                                   __global uchar *dst,int sDst,int wDst,int hDst)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=wDst||xyPos.y>=hDst)
     {
         return;
     }
     int idx = xyPos.y*4*sSrc+xyPos.x*5;
     ushort c0 = convert_ushort(src[idx]);
     ushort c1 = convert_ushort(src[idx+1]);
     ushort c2 = convert_ushort(src[idx+2]);
     ushort c3 = convert_ushort(src[idx+3]);
     ushort c4 = convert_ushort(src[idx+4]);
     ushort s0 = (c0 << 2) + (c4 & 0x3);
     ushort s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     ushort s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     ushort s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     float val = convert_float(s0)+convert_float(s1)+convert_float(s2)+convert_float(s3);
     idx+=sSrc;
     c0 = convert_ushort(src[idx]);
     c1 = convert_ushort(src[idx+1]);
     c2 = convert_ushort(src[idx+2]);
     c3 = convert_ushort(src[idx+3]);
     c4 = convert_ushort(src[idx+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     val += (convert_float(s0)+convert_float(s1)+convert_float(s2)+convert_float(s3));
     idx+=sSrc;
     c0 = convert_ushort(src[idx]);
     c1 = convert_ushort(src[idx+1]);
     c2 = convert_ushort(src[idx+2]);
     c3 = convert_ushort(src[idx+3]);
     c4 = convert_ushort(src[idx+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     val += (convert_float(s0)+convert_float(s1)+convert_float(s2)+convert_float(s3));
     idx+=sSrc;
     c0 = convert_ushort(src[idx]);
     c1 = convert_ushort(src[idx+1]);
     c2 = convert_ushort(src[idx+2]);
     c3 = convert_ushort(src[idx+3]);
     c4 = convert_ushort(src[idx+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     val += (convert_float(s0)+convert_float(s1)+convert_float(s2)+convert_float(s3));
     val = ratio*fmax(val-1024.f,0);
     val /= 64.f;
     val = clamp(val,0.f,255.f)/255.f;
     val = 255.f*native_powr(val,1.f/2.2f);
     dst[xyPos.y*sDst+xyPos.x]=convert_uchar(val);
 }
  __kernel void warpNSeprateQuad4Cell(__global ushort *src,__global ushort *dst,
                                      int stride,int width,int height,
                                     float3 hm0,float3 hm1,float3 hm2,
                                     int xDim,int yDim)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x+0.5f);
     pos.y=convert_int(fxy.y+0.5f);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>(width/4)-1) pos.x = (width/4-1)*2-pos.x;
     if(pos.y>(height/4)-1) pos.y = (height/4-1)*2-pos.y;
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+0]=src[(pos.y*4+0)*stride+pos.x*4+0];
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+1]=src[(pos.y*4+0)*stride+pos.x*4+1];
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+2]=src[(pos.y*4+0)*stride+pos.x*4+2];
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+3]=src[(pos.y*4+0)*stride+pos.x*4+3];
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+0]=src[(pos.y*4+1)*stride+pos.x*4+0];
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+1]=src[(pos.y*4+1)*stride+pos.x*4+1];
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+2]=src[(pos.y*4+1)*stride+pos.x*4+2];
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+3]=src[(pos.y*4+1)*stride+pos.x*4+3];
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+0]=src[(pos.y*4+2)*stride+pos.x*4+0];
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+1]=src[(pos.y*4+2)*stride+pos.x*4+1];
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+2]=src[(pos.y*4+2)*stride+pos.x*4+2];
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+3]=src[(pos.y*4+2)*stride+pos.x*4+3];
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+0]=src[(pos.y*4+3)*stride+pos.x*4+0];
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+1]=src[(pos.y*4+3)*stride+pos.x*4+1];
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+2]=src[(pos.y*4+3)*stride+pos.x*4+2];
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+3]=src[(pos.y*4+3)*stride+pos.x*4+3];
 }
  __kernel void warpNSeprate(__global ushort *src,__global ushort *dst,
                            int stride,int width,int height,
                            float3 hm0,float3 hm1,float3 hm2,
                            int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x+0.5f);
     pos.y=convert_int(fxy.y+0.5f);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>(width/2)-1) pos.x = (width/2-1)*2-pos.x;
     if(pos.y>(height/2)-1) pos.y = (height/2-1)*2-pos.y;
     dst[(xyPos.y*2+0)*stride+xyPos.x*2+0]=src[(pos.y*2+0)*stride+pos.x*2+0];
     dst[(xyPos.y*2+0)*stride+xyPos.x*2+1]=src[(pos.y*2+0)*stride+pos.x*2+1];
     dst[(xyPos.y*2+1)*stride+xyPos.x*2+0]=src[(pos.y*2+1)*stride+pos.x*2+0];
     dst[(xyPos.y*2+1)*stride+xyPos.x*2+1]=src[(pos.y*2+1)*stride+pos.x*2+1];
 }
 __kernel void warpNch(__global int *lut,__global ushort *src,__global ushort *dst,
                         int stride,int width,int height,
                         float3 hm0,float3 hm1,float3 hm2,
                         int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x+0.5f);
     pos.y=convert_int(fxy.y+0.5f);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>width-1) pos.x = (width-1)*2-pos.x;
     if(pos.y>height-1) pos.y = (height-1)*2-pos.y;
     int val = clamp(convert_int(src[pos.y*stride+pos.x]),0,16383);
     int idx = (pos.y%2)*2+(pos.x%2);
     val += lut[idx];
     dst[xyPos.y*stride+xyPos.x]=convert_ushort(val);
 }
 __kernel void warpLRgb(__global ushort *src,__global ushort *dst,
                         int stride,int width,int height,
                         float3 hm0,float3 hm1,float3 hm2,
                         int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     float2 dis = (fxy - floor(fxy));
     int2 pos;
     pos.x=convert_int(fxy.x);
     pos.y=convert_int(fxy.y);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>width-2) pos.x = (width-2)*2-pos.x;
     if(pos.y>height-2) pos.y = (height-2)*2-pos.y;
     float3 L00=convert_float3(vload3(0,src+pos.y*stride+pos.x*3));
     float3 L01=convert_float3(vload3(0,src+pos.y*stride+pos.x*3+3));
     float3 L10=convert_float3(vload3(0,src+(pos.y+1)*stride+pos.x*3));
     float3 L11=convert_float3(vload3(0,src+(pos.y+1)*stride+pos.x*3+3));
     float3 L=L00*(1.f-dis.x)*(1.f-dis.y)+L01*dis.x*(1.f-dis.y)+L10*(1.f-dis.x)*dis.y+L11*dis.x*dis.y;
     L=clamp(L,0.f,16383.f);
     vstore3(convert_ushort3(L),0,dst+xyPos.y*stride+xyPos.x*3);
 }
 __inline float cubic_weight(float x)
 {
     if(fabs(x)<=1.f){
         return (1.5f*fabs(x)-2.5f)*fabs(x)*fabs(x)+1.f;
     }
     else if(fabs(x)<2.f){
         return ((-0.5f*fabs(x)+2.5f)*fabs(x)-4.f)*fabs(x)+2.f;
     }
     else{
         return 0.f;
     }
 }
 __kernel void warpCRgb(__global ushort *src,__global ushort *dst,
                         int stride,int width,int height,
                         float3 hm0,float3 hm1,float3 hm2,
                         int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x);
     pos.y=convert_int(fxy.y);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>width-3) pos.x = (width-3)*2-pos.x;
     if(pos.y>height-3) pos.y = (height-3)*2-pos.y;
     int x1 = pos.x - 1;
     int x2 = pos.x;
     int x3 = pos.x + 1;
     int x4 = pos.x + 2;
     int y1 = pos.y - 1;
     int y2 = pos.y;
     int y3 = pos.y + 1;
     int y4 = pos.y + 2;
     x1 = clamp(x1,0,width-1);
     x2 = clamp(x2,0,width-1);
     x3 = clamp(x3,0,width-1);
     x4 = clamp(x4,0,width-1);
     y1 = clamp(y1,0,height-1);
     y2 = clamp(y2,0,height-1);
     y3 = clamp(y3,0,height-1);
     y4 = clamp(y4,0,height-1);
     float wx1 = cubic_weight(fxy.x-x1);
     float wx2 = cubic_weight(fxy.x-x2);
     float wx3 = cubic_weight(fxy.x-x3);
     float wx4 = cubic_weight(fxy.x-x4);
     float wy1 = cubic_weight(fxy.y-y1);
     float wy2 = cubic_weight(fxy.y-y2);
     float wy3 = cubic_weight(fxy.y-y3);
     float wy4 = cubic_weight(fxy.y-y4);
     float3 L=wy1*wx1*convert_float3(vload3(0,src+y1*stride+x1*3));
     L+=wy1*wx2*convert_float3(vload3(0,src+y1*stride+x2*3));
     L+=wy1*wx3*convert_float3(vload3(0,src+y1*stride+x3*3));
     L+=wy1*wx4*convert_float3(vload3(0,src+y1*stride+x4*3));
     L+=wy2*wx1*convert_float3(vload3(0,src+y2*stride+x1*3));
     L+=wy2*wx2*convert_float3(vload3(0,src+y2*stride+x2*3));
     L+=wy2*wx3*convert_float3(vload3(0,src+y2*stride+x3*3));
     L+=wy2*wx4*convert_float3(vload3(0,src+y2*stride+x4*3));
     L+=wy3*wx1*convert_float3(vload3(0,src+y3*stride+x1*3));
     L+=wy3*wx2*convert_float3(vload3(0,src+y3*stride+x2*3));
     L+=wy3*wx3*convert_float3(vload3(0,src+y3*stride+x3*3));
     L+=wy3*wx4*convert_float3(vload3(0,src+y3*stride+x4*3));
     L+=wy4*wx1*convert_float3(vload3(0,src+y4*stride+x1*3));
     L+=wy4*wx2*convert_float3(vload3(0,src+y4*stride+x2*3));
     L+=wy4*wx3*convert_float3(vload3(0,src+y4*stride+x3*3));
     L+=wy4*wx4*convert_float3(vload3(0,src+y4*stride+x4*3));
     L=clamp(L,0.f,16383.f);
     vstore3(convert_ushort3(L),0,dst+xyPos.y*stride+xyPos.x*3);
 }
 __kernel void warpNSeprateFromMipi(__global uchar *src,int sMipi,
                                    __global ushort *dst,
                                    int stride,int width,int height,
                                    float3 hm0,float3 hm1,float3 hm2,
                                    int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x+0.5f);
     pos.y=convert_int(fxy.y+0.5f);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>(width/2)-1) pos.x = (width/2-1)*2-pos.x;
     if(pos.y>(height/2)-1) pos.y = (height/2-1)*2-pos.y;
     int idx = pos.x%2;
     int id0 = pos.y*2*sMipi+5*(pos.x-idx)*2/4;
     ushort c0 = convert_ushort(src[id0]);
     ushort c1 = convert_ushort(src[id0+1]);
     ushort c2 = convert_ushort(src[id0+2]);
     ushort c3 = convert_ushort(src[id0+3]);
     ushort c4 = convert_ushort(src[id0+4]);
     ushort s0 = (c0 << 2) + (c4 & 0x3);
     ushort s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     if(1==idx) s0 = (c2 << 2) + ((c4 >> 4) & 0x3);
     if(1==idx) s1 = (c3 << 2) + ((c4 >> 6) & 0x3);
     dst[(xyPos.y*2+0)*stride+xyPos.x*2+0]=s0;
     dst[(xyPos.y*2+0)*stride+xyPos.x*2+1]=s1;
     id0+=sMipi;
     c0 = convert_ushort(src[id0]);
     c1 = convert_ushort(src[id0+1]);
     c2 = convert_ushort(src[id0+2]);
     c3 = convert_ushort(src[id0+3]);
     c4 = convert_ushort(src[id0+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     if(1==idx) s0 = (c2 << 2) + ((c4 >> 4) & 0x3);
     if(1==idx) s1 = (c3 << 2) + ((c4 >> 6) & 0x3);
     dst[(xyPos.y*2+1)*stride+xyPos.x*2+0]=s0;
     dst[(xyPos.y*2+1)*stride+xyPos.x*2+1]=s1;
 }
 __kernel void warpNSeprateQuad4CellFromMipi(__global uchar *src,int sMipi,
                                             __global ushort *dst,
                                             int stride,int width,int height,
                                             float3 hm0,float3 hm1,float3 hm2,
                                             int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x+0.5f);
     pos.y=convert_int(fxy.y+0.5f);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>(width/4)-1) pos.x = (width/4-1)*2-pos.x;
     if(pos.y>(height/4)-1) pos.y = (height/4-1)*2-pos.y;
     int id0 = pos.y*4*sMipi+pos.x*5;
     ushort c0 = convert_ushort(src[id0]);
     ushort c1 = convert_ushort(src[id0+1]);
     ushort c2 = convert_ushort(src[id0+2]);
     ushort c3 = convert_ushort(src[id0+3]);
     ushort c4 = convert_ushort(src[id0+4]);
     ushort s0 = (c0 << 2) + (c4 & 0x3);
     ushort s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     ushort s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     ushort s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+0]=s0;
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+1]=s1;
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+2]=s2;
     dst[(xyPos.y*4+0)*stride+xyPos.x*4+3]=s3;
     id0+=sMipi;
     c0 = convert_ushort(src[id0]);
     c1 = convert_ushort(src[id0+1]);
     c2 = convert_ushort(src[id0+2]);
     c3 = convert_ushort(src[id0+3]);
     c4 = convert_ushort(src[id0+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+0]=s0;
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+1]=s1;
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+2]=s2;
     dst[(xyPos.y*4+1)*stride+xyPos.x*4+3]=s3;
     id0+=sMipi;
     c0 = convert_ushort(src[id0]);
     c1 = convert_ushort(src[id0+1]);
     c2 = convert_ushort(src[id0+2]);
     c3 = convert_ushort(src[id0+3]);
     c4 = convert_ushort(src[id0+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+0]=s0;
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+1]=s1;
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+2]=s2;
     dst[(xyPos.y*4+2)*stride+xyPos.x*4+3]=s3;
     id0+=sMipi;
     c0 = convert_ushort(src[id0]);
     c1 = convert_ushort(src[id0+1]);
     c2 = convert_ushort(src[id0+2]);
     c3 = convert_ushort(src[id0+3]);
     c4 = convert_ushort(src[id0+4]);
     s0 = (c0 << 2) + (c4 & 0x3);
     s1 = (c1 << 2) + ((c4 >> 2) & 0x3);
     s2 = (c2 << 2) + ((c4 >> 4) & 0x3);
     s3 = (c3 << 2) + ((c4 >> 6) & 0x3);
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+0]=s0;
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+1]=s1;
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+2]=s2;
     dst[(xyPos.y*4+3)*stride+xyPos.x*4+3]=s3;
 }
 __kernel void warpNchFromMipi(__global int *lut,__global uchar *src,int sMipi,
                             __global ushort *dst,/*int4 pattern,*/
                             int stride,int width,int height,
                             float3 hm0,float3 hm1,float3 hm2,
                             int xDim,int yDim)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=xDim||xyPos.y>=yDim)
     {
         return;
     }
     float2 fxy;
     fxy.x=hm0.s0*convert_float(xyPos.x)+hm0.s1*convert_float(xyPos.y)+hm0.s2;
     fxy.y=hm1.s0*convert_float(xyPos.x)+hm1.s1*convert_float(xyPos.y)+hm1.s2;
     float scale = 1.f/(hm2.s0*convert_float(xyPos.x)+hm2.s1*convert_float(xyPos.y)+1.f);
     fxy*=scale;
     int2 pos;
     pos.x=convert_int(fxy.x+0.5f);
     pos.y=convert_int(fxy.y+0.5f);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>width-1) pos.x=(width-1)*2-pos.x;
     if(pos.y>height-1) pos.y=(height-1)*2-pos.y;
     pos.x = clamp(pos.x,0,width-1);
     pos.y = clamp(pos.y,0,height-1);
     int idx = pos.x%4;
     int start_x = (pos.x-idx);
     int id0 = pos.y*sMipi+start_x/4*5;
     int c0 = convert_int(src[id0]);
     int c1 = convert_int(src[id0+1]);
     int c2 = convert_int(src[id0+2]);
     int c3 = convert_int(src[id0+3]);
     int c4 = convert_int(src[id0+4]);
     int s0 = (c0 << 2) + (c4 & 0x3);
     if(1==idx) s0 = (c1 << 2) + ((c4 >> 2) & 0x3);
     if(2==idx) s0 = (c2 << 2) + ((c4 >> 4) & 0x3);
     if(3==idx) s0 = (c3 << 2) + ((c4 >> 6) & 0x3);
     idx = (pos.y%2)*2+(pos.x%2);
     s0 += lut[idx];
     dst[xyPos.y*stride+xyPos.x]=convert_ushort(s0);
 }
 __kernel void blur3X(__global uchar *src,__global uchar *dst,
                     int stride,int width,int height)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int left = (xyPos.x-1)<0 ? 0:(xyPos.x-1);
     int right = (xyPos.x+1)>=width ? (width-1):(xyPos.x+1);
     float sum=convert_float(src[xyPos.y*stride+left]);
     sum+=2.f*convert_float(src[xyPos.y*stride+xyPos.x]);
     sum+=convert_float(src[xyPos.y*stride+right]);
     sum/=4.f;
     // sum=clamp(sum,0.f,255.f);
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(sum);
 }
 __kernel void blur3Y(__global uchar *src,__global uchar *dst,
                     int stride,int width,int height)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int up = (xyPos.y-1)<0 ? 0:(xyPos.y-1);
     int down = (xyPos.y+1)>=height ? (height-1):(xyPos.y+1);
     float sum=convert_float(src[up*stride+xyPos.x]);
     sum+=2.f*convert_float(src[xyPos.y*stride+xyPos.x]);
     sum+=convert_float(src[down*stride+xyPos.x]);
     sum/=4.f;
     // sum=clamp(sum,0.f,255.f);
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(sum);
 }
 __kernel void laplacian(__global uchar *src,
                         __global ushort *dst,
                         int sSrc,int sDst,
                         int width,int height)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int x = clamp(xyPos.x,1,width-2);
     int y = clamp(xyPos.y,1,height-2);
     int idx = (y-1)*sSrc+x-1;
     float3 L0 = convert_float3(vload3(0,src+idx))/255.f;
     float3 L1 = convert_float3(vload3(0,src+idx+sSrc))/255.f;
     float3 L2 = convert_float3(vload3(0,src+idx+sSrc*2))/255.f;
     float val = 16383.f*fabs(L0.s1+L1.s0+L1.s2+L2.s1-4.f*L1.s1);
     dst[xyPos.y*sDst+x]=convert_ushort(val);
 }
