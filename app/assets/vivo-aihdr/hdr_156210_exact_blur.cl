#pragma OPENCL EXTENSION cl_khr_fp16 : enable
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
 __kernel void cubicResizeC3(__global ushort *rgbSrc,int srcStride,int srcW,int srcH,
                              __global ushort *rgbDst,int dstStride,int dstW,int dstH)
 {
     int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=dstW||xyPos.y>=dstH)
     {
         return;
     }
     float2 fSrcPos;
     fSrcPos.x=(convert_float(xyPos.x)+0.5f)*native_recip(convert_float(dstW-0))*convert_float(srcW-0) - 0.5f;
     fSrcPos.y=(convert_float(xyPos.y)+0.5f)*native_recip(convert_float(dstH-0))*convert_float(srcH-0) - 0.5f;
     int2 pos;
     pos.x=convert_int(fSrcPos.x);
     pos.y=convert_int(fSrcPos.y);
     if(pos.x<0) pos.x=-pos.x;
     if(pos.y<0) pos.y=-pos.y;
     if(pos.x>srcW-3) pos.x = (srcW-3)*2-pos.x;
     if(pos.y>srcH-3) pos.y = (srcH-3)*2-pos.y;
     int x1 = pos.x - 1;
     int x2 = pos.x;
     int x3 = pos.x + 1;
     int x4 = pos.x + 2;
     int y1 = pos.y - 1;
     int y2 = pos.y;
     int y3 = pos.y + 1;
     int y4 = pos.y + 2;
     x1 = clamp(x1,0,srcW-1);
     x2 = clamp(x2,0,srcW-1);
     x3 = clamp(x3,0,srcW-1);
     x4 = clamp(x4,0,srcW-1);
     y1 = clamp(y1,0,srcH-1);
     y2 = clamp(y2,0,srcH-1);
     y3 = clamp(y3,0,srcH-1);
     y4 = clamp(y4,0,srcH-1);
     float wx1 = cubic_weight(fSrcPos.x-x1);
     float wx2 = cubic_weight(fSrcPos.x-x2);
     float wx3 = cubic_weight(fSrcPos.x-x3);
     float wx4 = cubic_weight(fSrcPos.x-x4);
     float wy1 = cubic_weight(fSrcPos.y-y1);
     float wy2 = cubic_weight(fSrcPos.y-y2);
     float wy3 = cubic_weight(fSrcPos.y-y3);
     float wy4 = cubic_weight(fSrcPos.y-y4);
     float3 L=wy1*wx1*convert_float3(vload3(0,rgbSrc+y1*srcStride+x1*3));
     L+=wy1*wx2*convert_float3(vload3(0,rgbSrc+y1*srcStride+x2*3));
     L+=wy1*wx3*convert_float3(vload3(0,rgbSrc+y1*srcStride+x3*3));
     L+=wy1*wx4*convert_float3(vload3(0,rgbSrc+y1*srcStride+x4*3));
     L+=wy2*wx1*convert_float3(vload3(0,rgbSrc+y2*srcStride+x1*3));
     L+=wy2*wx2*convert_float3(vload3(0,rgbSrc+y2*srcStride+x2*3));
     L+=wy2*wx3*convert_float3(vload3(0,rgbSrc+y2*srcStride+x3*3));
     L+=wy2*wx4*convert_float3(vload3(0,rgbSrc+y2*srcStride+x4*3));
     L+=wy3*wx1*convert_float3(vload3(0,rgbSrc+y3*srcStride+x1*3));
     L+=wy3*wx2*convert_float3(vload3(0,rgbSrc+y3*srcStride+x2*3));
     L+=wy3*wx3*convert_float3(vload3(0,rgbSrc+y3*srcStride+x3*3));
     L+=wy3*wx4*convert_float3(vload3(0,rgbSrc+y3*srcStride+x4*3));
     L+=wy4*wx1*convert_float3(vload3(0,rgbSrc+y4*srcStride+x1*3));
     L+=wy4*wx2*convert_float3(vload3(0,rgbSrc+y4*srcStride+x2*3));
     L+=wy4*wx3*convert_float3(vload3(0,rgbSrc+y4*srcStride+x3*3));
     L+=wy4*wx4*convert_float3(vload3(0,rgbSrc+y4*srcStride+x4*3));
     L=clamp(L,0.f,16383.f);
     vstore3(convert_ushort3(L),0,rgbDst+xyPos.y*dstStride+xyPos.x*3);
 }
 __kernel void rawDs(__global ushort *raw,int stride,int w,int h,
                      int step,__global ushort *rawDs,int strideds,int wds,int hds)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=wds||xyPos.y>=hds)
     {
         return;
     }
     float sum=0.f;
     float div=0.f;
     for(int dy=0;dy<step;dy++)
     {
         for(int dx=0;dx<step;dx++)
         {
             sum+=convert_float(raw[(xyPos.y*step+dy)*stride+(xyPos.x*step+dx)]);
             div+=1.f;
         }
     }
     rawDs[xyPos.y*strideds+xyPos.x]=convert_ushort(sum/div);
 }
  __kernel void demosaicFromUpackRaw(__global ushort *raw,int rawstride,
                                      __global ushort *rgb,int rgbstride,
                                      float maxIn,float fblk,
                                      float fblkZoom,float maxOut,
                                      __global float *ratio,
                                      int width,int height)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=(width/2)||xyPos.y>=(height/2))
     {
         return;
     }
     int2 oriPos=xyPos*2;
     int up=(oriPos.y-1)<0?(oriPos.y+1):(oriPos.y-1);
     int down=(oriPos.y+2)>=height?(oriPos.y):(oriPos.y+2);
     int left=(oriPos.x-1)<0?(oriPos.x+1):(oriPos.x-1);
     int right=(oriPos.x+2)>=width?(oriPos.x):(oriPos.x+2);
     float val00=clamp((convert_float(raw[up*rawstride+left])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val01=clamp((convert_float(raw[up*rawstride+oriPos.x])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val02=clamp((convert_float(raw[up*rawstride+oriPos.x+1])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val03=clamp((convert_float(raw[up*rawstride+right])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val10=clamp((convert_float(raw[oriPos.y*rawstride+left])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val11=clamp((convert_float(raw[oriPos.y*rawstride+oriPos.x])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val12=clamp((convert_float(raw[oriPos.y*rawstride+oriPos.x+1])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val13=clamp((convert_float(raw[oriPos.y*rawstride+right])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val20=clamp((convert_float(raw[(oriPos.y+1)*rawstride+left])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val21=clamp((convert_float(raw[(oriPos.y+1)*rawstride+oriPos.x])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val22=clamp((convert_float(raw[(oriPos.y+1)*rawstride+oriPos.x+1])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val23=clamp((convert_float(raw[(oriPos.y+1)*rawstride+right])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val30=clamp((convert_float(raw[down*rawstride+left])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val31=clamp((convert_float(raw[down*rawstride+oriPos.x])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val32=clamp((convert_float(raw[down*rawstride+oriPos.x+1])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float val33=clamp((convert_float(raw[down*rawstride+right])*maxIn-fblk)*fblkZoom,0.f,1.f);
     float3 rgb00,rgb01,rgb10,rgb11;
     int k=0;
     rgb00.s0=(val00*ratio[0+k]+val01*ratio[1+k]+val02*ratio[2+k]);
     rgb00.s0+=(val10*ratio[3+k]+val11*ratio[4+k]+val12*ratio[5+k]);
     rgb00.s0+=(val20*ratio[6+k]+val21*ratio[7+k]+val22*ratio[8+k]);
     k+=9;
     rgb00.s1=(val00*ratio[0+k]+val01*ratio[1+k]+val02*ratio[2+k]);
     rgb00.s1+=(val10*ratio[3+k]+val11*ratio[4+k]+val12*ratio[5+k]);
     rgb00.s1+=(val20*ratio[6+k]+val21*ratio[7+k]+val22*ratio[8+k]);
     k+=9;
     rgb00.s2=(val00*ratio[0+k]+val01*ratio[1+k]+val02*ratio[2+k]);
     rgb00.s2+=(val10*ratio[3+k]+val11*ratio[4+k]+val12*ratio[5+k]);
     rgb00.s2+=(val20*ratio[6+k]+val21*ratio[7+k]+val22*ratio[8+k]);
     k+=9;
     rgb01.s0=(val01*ratio[0+k]+val02*ratio[1+k]+val03*ratio[2+k]);
     rgb01.s0+=(val11*ratio[3+k]+val12*ratio[4+k]+val13*ratio[5+k]);
     rgb01.s0+=(val21*ratio[6+k]+val22*ratio[7+k]+val23*ratio[8+k]);
     k+=9;
     rgb01.s1=(val01*ratio[0+k]+val02*ratio[1+k]+val03*ratio[2+k]);
     rgb01.s1+=(val11*ratio[3+k]+val12*ratio[4+k]+val13*ratio[5+k]);
     rgb01.s1+=(val21*ratio[6+k]+val22*ratio[7+k]+val23*ratio[8+k]);
     k+=9;
     rgb01.s2=(val01*ratio[0+k]+val02*ratio[1+k]+val03*ratio[2+k]);
     rgb01.s2+=(val11*ratio[3+k]+val12*ratio[4+k]+val13*ratio[5+k]);
     rgb01.s2+=(val21*ratio[6+k]+val22*ratio[7+k]+val23*ratio[8+k]);
     k+=9;
     rgb10.s0=(val10*ratio[0+k]+val11*ratio[1+k]+val12*ratio[2+k]);
     rgb10.s0+=(val20*ratio[3+k]+val21*ratio[4+k]+val22*ratio[5+k]);
     rgb10.s0+=(val30*ratio[6+k]+val31*ratio[7+k]+val32*ratio[8+k]);
     k+=9;
     rgb10.s1=(val10*ratio[0+k]+val11*ratio[1+k]+val12*ratio[2+k]);
     rgb10.s1+=(val20*ratio[3+k]+val21*ratio[4+k]+val22*ratio[5+k]);
     rgb10.s1+=(val30*ratio[6+k]+val31*ratio[7+k]+val32*ratio[8+k]);
     k+=9;
     rgb10.s2=(val10*ratio[0+k]+val11*ratio[1+k]+val12*ratio[2+k]);
     rgb10.s2+=(val20*ratio[3+k]+val21*ratio[4+k]+val22*ratio[5+k]);
     rgb10.s2+=(val30*ratio[6+k]+val31*ratio[7+k]+val32*ratio[8+k]);
     k+=9;
     rgb11.s0=(val11*ratio[0+k]+val12*ratio[1+k]+val13*ratio[2+k]);
     rgb11.s0+=(val21*ratio[3+k]+val22*ratio[4+k]+val23*ratio[5+k]);
     rgb11.s0+=(val31*ratio[6+k]+val32*ratio[7+k]+val33*ratio[8+k]);
     k+=9;
     rgb11.s1=(val11*ratio[0+k]+val12*ratio[1+k]+val13*ratio[2+k]);
     rgb11.s1+=(val21*ratio[3+k]+val22*ratio[4+k]+val23*ratio[5+k]);
     rgb11.s1+=(val31*ratio[6+k]+val32*ratio[7+k]+val33*ratio[8+k]);
     k+=9;
     rgb11.s2=(val11*ratio[0+k]+val12*ratio[1+k]+val13*ratio[2+k]);
     rgb11.s2+=(val21*ratio[3+k]+val22*ratio[4+k]+val23*ratio[5+k]);
     rgb11.s2+=(val31*ratio[6+k]+val32*ratio[7+k]+val33*ratio[8+k]);
     vstore3(convert_ushort3(rgb00*maxOut),0,rgb+xyPos.y*2*rgbstride+xyPos.x*2*3);
     vstore3(convert_ushort3(rgb01*maxOut),0,rgb+xyPos.y*2*rgbstride+(xyPos.x*2+1)*3);
     vstore3(convert_ushort3(rgb10*maxOut),0,rgb+(xyPos.y*2+1)*rgbstride+xyPos.x*2*3);
     vstore3(convert_ushort3(rgb11*maxOut),0,rgb+(xyPos.y*2+1)*rgbstride+(xyPos.x*2+1)*3);
 }
  __kernel void sobel(__global uchar *gray,__global uchar *dst,int stride,int width,int height)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int up = (xyPos.y-1)<0 ? 0:(xyPos.y-1);
     int down = (xyPos.y+1)>=height ? (height-1):(xyPos.y+1);
     int left = (xyPos.x-1)<0 ? 0:(xyPos.x-1);
     int right = (xyPos.x+1)>=width ? (width-1):(xyPos.x+1);
     float dx = (convert_float(gray[up*stride+right])-convert_float(gray[up*stride+left]));
     dx += 2.f*(convert_float(gray[xyPos.y*stride+right])-convert_float(gray[xyPos.y*stride+left]));
     dx += (convert_float(gray[down*stride+right])-convert_float(gray[down*stride+left]));
     float dy = (convert_float(gray[down*stride+left])-convert_float(gray[up*stride+left]));
     dy += 2.f*(convert_float(gray[down*stride+xyPos.x])-convert_float(gray[up*stride+xyPos.x]));
     dy += (convert_float(gray[down*stride+right])-convert_float(gray[up*stride+right]));
     float dxy=native_sqrt(dx*dx+dy*dy);
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(dxy);
 }
  __kernel void applyLSC( __global float *lscR,__global float *lscG,__global float *lscB,
                          int stride_lsc,int width_lsc,int height_lsc,
                          __global ushort *u16c3img,int stride,int width,int height)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float2 fLscPos;
     fLscPos.x=convert_float(xyPos.x)/convert_float(width-1)*convert_float(width_lsc-1);
     fLscPos.y=convert_float(xyPos.y)/convert_float(height-1)*convert_float(height_lsc-1);
     float2 dis=fLscPos-floor(fLscPos);
     int2 xy0=convert_int2(floor(fLscPos));
     int2 xy1;
     xy1.x=min(xy0.x+1,width_lsc-1);
     xy1.y=min(xy0.y+1,height_lsc-1);
     float3 lsc00,lsc01,lsc10,lsc11;
     lsc00.s0=lscR[xy0.y*stride_lsc+xy0.x];
     lsc01.s0=lscR[xy0.y*stride_lsc+xy1.x];
     lsc10.s0=lscR[xy1.y*stride_lsc+xy0.x];
     lsc11.s0=lscR[xy1.y*stride_lsc+xy1.x];
     lsc00.s1=lscG[xy0.y*stride_lsc+xy0.x];
     lsc01.s1=lscG[xy0.y*stride_lsc+xy1.x];
     lsc10.s1=lscG[xy1.y*stride_lsc+xy0.x];
     lsc11.s1=lscG[xy1.y*stride_lsc+xy1.x];
     lsc00.s2=lscB[xy0.y*stride_lsc+xy0.x];
     lsc01.s2=lscB[xy0.y*stride_lsc+xy1.x];
     lsc10.s2=lscB[xy1.y*stride_lsc+xy0.x];
     lsc11.s2=lscB[xy1.y*stride_lsc+xy1.x];
     float3 lsc=(1.f-dis.y)*((1.f-dis.x)*lsc00+dis.x*lsc01)+dis.y*((1.f-dis.x)*lsc10+dis.x*lsc11);
     float3 rgb=lsc*convert_float3(vload3(0,u16c3img+xyPos.y*stride+xyPos.x*3));
     rgb=clamp(rgb,0,16383.f);
     vstore3(convert_ushort3(rgb),0,u16c3img+xyPos.y*stride+xyPos.x*3);
 }
  __kernel void rgbDs2Gray(__global int *histMap,__global ushort *u16c3ref,__global ushort *u16c3mat,
                         float div_ref,float div_mat,int scale,
                         int stride,int width,int height,
                         __global uchar *u8c1ref,__global uchar *u8c1mat,
                         int stride_ds,int width_ds,int height_ds)
 {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width_ds||xyPos.y>=height_ds)
     {
         return;
     }
     int2 oriPos=xyPos*scale;
     float3 rgb_ref=div_ref*convert_float3(vload3(0,u16c3ref+oriPos.y*stride+oriPos.x*3));
     float3 rgb_mat=div_mat*convert_float3(vload3(0,u16c3mat+oriPos.y*stride+oriPos.x*3));
     rgb_ref=clamp(rgb_ref,0.f,1.f);
     rgb_mat=clamp(rgb_mat,0.f,1.f);
     float gray_ref=(rgb_ref.s0*0.2989f+rgb_ref.s1*0.5870f+rgb_ref.s2*0.1140f)*255.f;
     float gray_mat=(rgb_mat.s0*0.2989f+rgb_mat.s1*0.5870f+rgb_mat.s2*0.1140f)*255.f;
     int u8gray_mat=convert_int(gray_mat);
     u8c1ref[xyPos.y*stride_ds+xyPos.x]=convert_uchar(gray_ref);
     u8c1mat[xyPos.y*stride_ds+xyPos.x]=convert_uchar(histMap[u8gray_mat]);
 }
  __kernel void blurDiff(__global uchar *garyref,int refstride,
                          __global uchar *garymatch,int matchstride,
                          __global uchar *diff,int diffstride,
                          int radius,int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int row_start = max(xyPos.y-radius,0);
     int row_end = min(xyPos.y+radius,height-1);
     int col_start = max(xyPos.x-radius,0);
     int col_end = min(xyPos.x+radius,width-1);
     float sumRef=0.f;
     float sumMatch=0.f;
     float div=0.f;
     for(int row=row_start;row<=row_end;row++){
         for(int col=col_start;col<=col_end;col++){
             sumRef=sumRef+convert_float(garyref[row*refstride+col]);
             sumMatch=sumMatch+convert_float(garymatch[row*matchstride+col]);
             div=div+1.f;
         }
     }
     diff[xyPos.y*diffstride+xyPos.x]=convert_uchar(fabs(sumRef-sumMatch)/div);
 }
  __kernel void getDs2Ds2GammaXY(__global uchar *garyref,int refstride,
                                  __global uchar *garymatch,int matchstride,
                                  __global uchar *x,__global uchar *y,int stride,
                                  int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float tmpx=convert_float(garyref[xyPos.y*2*refstride+xyPos.x*2]);
     float tmpy=convert_float(garymatch[xyPos.y*2*matchstride+xyPos.x*2]);
     tmpx = native_powr(tmpx/255.f,1.f/2.2f)*255.f;
     tmpy = native_powr(tmpy/255.f,1.f/2.2f)*255.f;
     x[xyPos.y*stride+xyPos.x]=convert_uchar(tmpx);
     y[xyPos.y*stride+xyPos.x]=convert_uchar(tmpy);
 }
  __kernel void spiltFlowXY(__global float *flow,int flowstride,
                              __global float *flowx,__global float *flowy,int stride,
                              int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     flow[xyPos.y*flowstride+xyPos.x*2+0]=flowx[xyPos.y*stride+xyPos.x];
     flow[xyPos.y*flowstride+xyPos.x*2+1]=flowy[xyPos.y*stride+xyPos.x];
 }
  __kernel void rgbDs2Expose(__global ushort *u16c3rgb,
                             float div,float thresh,int scale,
                             int stride,int width,int height,
                             __global uchar *u8c1expsoe,
                             int stride_ds,int width_ds,int height_ds)
 {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width_ds||xyPos.y>=height_ds)
     {
         return;
     }
     int2 oriPos=xyPos*scale;
     float3 rgb=div*convert_float3(vload3(0,u16c3rgb+oriPos.y*stride+oriPos.x*3));
     float rgbmax=fmax(fmax(rgb.s0,rgb.s1),rgb.s2);
     float expose=(rgbmax>thresh?255.f:0.f);
     u8c1expsoe[xyPos.y*stride_ds+xyPos.x]=convert_uchar(expose);
 }
  __kernel void getCoarseMotion(__global float *flow,int flowstride,
                                 int flowW,int flowH,float mvxscale,float mvyscale,
                                 __global uchar *diff,int diffstride,
                                 __global uchar *gradient,int gradstride,
                                 float mm_thresholdH,float mm_thresholdL,
                                 __global uchar *motion,int motionstride,
                                 int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float2 flowPos;
     flowPos.x=(convert_float(xyPos.x)+0.5f)/convert_float(width)*convert_float(flowW)-0.5f;
     flowPos.y=(convert_float(xyPos.y)+0.5f)/convert_float(height)*convert_float(flowH)-0.5f;
     float2 dis=flowPos-floor(flowPos);
     int2 xy=convert_int2(floor(flowPos));
     xy.x=clamp(xy.x,0,flowW-2);
     xy.y=clamp(xy.y,0,flowH-2);
     float2 ratio=(float2)(mvxscale,mvyscale);
     float2 flowVal00=vload2(0,flow+xy.y*flowstride+xy.x*2);
     float2 flowVal01=vload2(0,flow+xy.y*flowstride+xy.x*2+2);
     float2 flowVal10=vload2(0,flow+(xy.y+1)*flowstride+xy.x*2);
     float2 flowVal11=vload2(0,flow+(xy.y+1)*flowstride+xy.x*2+2);
     float2 flowXYVal=(flowVal00*(1.f-dis.x)+flowVal01*dis.x)*(1.f-dis.y)+(flowVal10*(1.f-dis.x)+flowVal11*dis.x)*dis.y;
     flowXYVal*=ratio;
     float flowVal=native_sqrt(flowXYVal.x*flowXYVal.x+flowXYVal.y*flowXYVal.y);
     float diffVal=convert_float(diff[xyPos.y*diffstride+xyPos.x])/255.f;
     float gradVal=convert_float(gradient[xyPos.y*gradstride+xyPos.x])/255.f;
     int mask0=0;
     int mask1=0;
     int mask2=0;
     int mask3=0;
     int mask4=0;
     if((diffVal>(5.f*mm_thresholdH))&&(flowVal>0.2f))
     {
         mask4=1;
     }
     if((diffVal<=(5.f*mm_thresholdH))&&(diffVal>(3.f*mm_thresholdH))&&(flowVal>0.7f))
     {
         mask0=1;
     }
     if((diffVal<=(3.f*mm_thresholdH))&&(diffVal>(2.f*mm_thresholdH))&&(flowVal>1.0f))
     {
         mask1=1;
     }
     if((diffVal<=(2.f*mm_thresholdH))&&(diffVal>(1.f*mm_thresholdH))&&(flowVal>0.9f))
     {
         mask2=1;
     }
     if((diffVal<=(1.f*mm_thresholdH))&&(diffVal>(1.f*mm_thresholdL))&&(flowVal>3.f)&&(flowVal<40.f)&&(gradVal<0.8f))
     {
         mask3=1;
     }
     float motionVal=0.f;
     if((mask0+mask1+mask2+mask3+mask4)>0)
     {
         motionVal=255.f;
     }
     motion[xyPos.y*motionstride+xyPos.x]=convert_uchar(motionVal);
 }
  __kernel void adaptiveErosion(__global uchar *src,__global uchar *dst,
                                  int stride,int radius,float thresh,
                                  int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int row_start = max(xyPos.y-radius,0);
     int row_end = min(xyPos.y+radius,height-1);
     int col_start = max(xyPos.x-radius,0);
     int col_end = min(xyPos.x+radius,width-1);
     float sum=0.f;
     float div=0.f;
     for(int row=row_start;row<=row_end;row++){
         for(int col=col_start;col<=col_end;col++){
             sum=sum+convert_float(src[row*stride+col]);
             div=div+1.f;
         }
     }
     float blur=sum/div;
     float val=convert_float(src[xyPos.y*stride+xyPos.x]);
     if(blur<thresh)
     {
         val=0.f;
     }
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(val);
 }
  __kernel void adaptiveDilationGuide(__global uchar *src,__global uchar *dst,
                                      int stride,int radius,float thresh,
                                      int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int row_start = max(xyPos.y-radius,0);
     int row_end = min(xyPos.y+radius,height-1);
     int col_start = max(xyPos.x-radius,0);
     int col_end = min(xyPos.x+radius,width-1);
     float sum=0.f;
     float div=0.f;
     for(int row=row_start;row<=row_end;row++){
         for(int col=col_start;col<=col_end;col++){
             sum=sum+convert_float(src[row*stride+col]);
             div=div+1.f;
         }
     }
     float blur=sum/div;
     float val=convert_float(src[xyPos.y*stride+xyPos.x]);
     if(blur>thresh)
     {
         val=255.f;
     }
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(255.f-val);
 }
  __kernel void connectivityDeleteSmallRgnByArea(__global ushort *labelMap,int labelstride,global int *labelAreas,
                                                  __global uchar *motion,int stride,
                                                  int area_thresh,float fillvalue,
                                                  int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int label=convert_int(labelMap[xyPos.y*labelstride+xyPos.x]);
     float tmp=convert_float(motion[xyPos.y*stride+xyPos.x]);
     int area=0;
     if(label>0){
         area=labelAreas[label-1];
     }
     if((label>0)&&(area<area_thresh))
     {
         tmp=fillvalue;
     }
     motion[xyPos.y*stride+xyPos.x]=convert_uchar(255.f-tmp);
 }
  __kernel void blur(__global uchar *src,__global uchar *dst,
                      int stride,int radius,
                      int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int row_start = max(xyPos.y-radius,0);
     int row_end = min(xyPos.y+radius,height-1);
     int col_start = max(xyPos.x-radius,0);
     int col_end = min(xyPos.x+radius,width-1);
     float sum=0.f;
     float div=0.f;
     for(int row=row_start;row<=row_end;row++){
         for(int col=col_start;col<=col_end;col++){
             sum=sum+convert_float(src[row*stride+col]);
             div=div+1.f;
         }
     }
     // Exact floor of an integer mask mean; sum <= 25*255 in radius-2 host path.
     uint blur=convert_uint(sum)/convert_uint(div);
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(blur);
 }
  __kernel void blurPost(__global uchar *src,__global uchar *dst,
                          int stride,int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float val0=convert_float(src[xyPos.y*stride+xyPos.x]);
     float val1=convert_float(dst[xyPos.y*stride+xyPos.x]);
     float val=clamp(val0*2.f+val1,0.f,255.f);
     dst[xyPos.y*stride+xyPos.x]=convert_uchar(val);
     src[xyPos.y*stride+xyPos.x]=convert_uchar(0);
 }
  __kernel void warpFromFlowWithMotion(__global ushort *src,__global ushort *dst,int stride,
                                      __global uchar *motion,int motionStride,int width_ds,int height_ds,
                                      __global float *flow,int flowstride,float mvxscale,float mvyscale,
                                     int flowW,int flowH,
                                      int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float motionVal=convert_float(motion[xyPos.y/2*motionStride+xyPos.x/2]);
     if(motionVal==0.f)
     {
         float3 vals=(float3)(0.f,0.f,0.f);
         vstore3(convert_ushort3(vals),0,dst+xyPos.y*stride+xyPos.x*3);
         return;
     }
     float2 flowPos;
     flowPos.x=(convert_float(xyPos.x)+0.5f)/convert_float(width)*convert_float(flowW)-0.5f;
     flowPos.y=(convert_float(xyPos.y)+0.5f)/convert_float(height)*convert_float(flowH)-0.5f;
     float2 dis=flowPos-floor(flowPos);
     int2 xy=convert_int2(floor(flowPos));
     xy.x=clamp(xy.x,0,flowW-2);
     xy.y=clamp(xy.y,0,flowH-2);
     float2 ratio=(float2)(mvxscale,mvyscale);
     float2 flowVal00=vload2(0,flow+xy.y*flowstride+xy.x*2);
     float2 flowVal01=vload2(0,flow+xy.y*flowstride+xy.x*2+2);
     float2 flowVal10=vload2(0,flow+(xy.y+1)*flowstride+xy.x*2);
     float2 flowVal11=vload2(0,flow+(xy.y+1)*flowstride+xy.x*2+2);
     float2 flowXYVal=(flowVal00*(1.f-dis.x)+flowVal01*dis.x)*(1.f-dis.y)+(flowVal10*(1.f-dis.x)+flowVal11*dis.x)*dis.y;
     flowXYVal*=ratio;
     flowXYVal.x+=convert_float(xyPos.x);
     flowXYVal.y+=convert_float(xyPos.y);
     dis=flowXYVal-floor(flowXYVal);
     xy=convert_int2(floor(flowXYVal));
     xy.x=clamp(xy.x,0,width-2);
     xy.y=clamp(xy.y,0,height-2);
     float3 rgb00=convert_float3(vload3(0,src+xy.y*stride+xy.x*3));
     float3 rgb01=convert_float3(vload3(0,src+xy.y*stride+xy.x*3+3));
     float3 rgb10=convert_float3(vload3(0,src+(xy.y+1)*stride+xy.x*3));
     float3 rgb11=convert_float3(vload3(0,src+(xy.y+1)*stride+xy.x*3+3));
     float3 rgb=(rgb00*(1.f-dis.x)+rgb01*dis.x)*(1.f-dis.y)+(rgb10*(1.f-dis.x)+rgb11*dis.x)*dis.y;
     vstore3(convert_ushort3(rgb),0,dst+xyPos.y*stride+xyPos.x*3);
 }
  __kernel void patchMatch_calcBox(__global int *max_flow,__global float *flow,float mvxscale,float mvyscale,
                                  int flowstride,int flowW,int flowH,
                                  __global uchar *patchmask,__global uchar *grayref,__global uchar *graymat,
                                  int dsstride,int dswidth,int dsheight,
                                  int left,int top,int right,int bottom,int oriwidth,int oriheight,
                                  __global int *flowrect,int flowrectstride,
                                  __global uchar *grayrefrect,__global uchar *graymatrect,int grayrectstride,
                                  int rect_width,int rect_height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=rect_width||xyPos.y>=rect_height)
     {
         return;
     }
     patchmask[(xyPos.y+top)/2*dsstride+(xyPos.x+left)/2]=convert_uchar(255.f);
     float2 flowPos;
     flowPos.x=(convert_float(xyPos.x+left)+0.5f)/convert_float(oriwidth)*convert_float(flowW)-0.5f;
     flowPos.y=(convert_float(xyPos.y+top)+0.5f)/convert_float(oriheight)*convert_float(flowH)-0.5f;
     float2 dis=flowPos-floor(flowPos);
     int2 xy=convert_int2(floor(flowPos));
     xy.x=clamp(xy.x,0,flowW-2);
     xy.y=clamp(xy.y,0,flowH-2);
     float2 ratio=(float2)(mvxscale,mvyscale);
     float2 flowVal00=vload2(0,flow+xy.y*flowstride+xy.x*2);
     float2 flowVal01=vload2(0,flow+xy.y*flowstride+xy.x*2+2);
     float2 flowVal10=vload2(0,flow+(xy.y+1)*flowstride+xy.x*2);
     float2 flowVal11=vload2(0,flow+(xy.y+1)*flowstride+xy.x*2+2);
     float2 flowXYVal=(flowVal00*(1.f-dis.x)+flowVal01*dis.x)*(1.f-dis.y)+(flowVal10*(1.f-dis.x)+flowVal11*dis.x)*dis.y;
     flowXYVal*=ratio;
     int2 i32flowXYVal=convert_int2(round(flowXYVal));
     flowrect[xyPos.y*flowrectstride+xyPos.x*2+0]=i32flowXYVal.x;
     flowrect[xyPos.y*flowrectstride+xyPos.x*2+1]=i32flowXYVal.y;
     int maxdis = max(abs(i32flowXYVal.x),abs(i32flowXYVal.y));
     atomic_max(max_flow,maxdis);
     float2 fpos;
     fpos.x=(convert_float(xyPos.x+left)+0.5f)/convert_float(oriwidth)*convert_float(dswidth)-0.5f;
     fpos.y=(convert_float(xyPos.y+top)+0.5f)/convert_float(oriheight)*convert_float(dsheight)-0.5f;
     float2 fdis=fpos-floor(fpos);
     int2 fxy=convert_int2(floor(fpos));
     fxy.x=clamp(fxy.x,0,dswidth-2);
     fxy.y=clamp(fxy.y,0,dsheight-2);
     float refgray00=convert_float(grayref[fxy.y*dsstride+fxy.x]);
     float refgray01=convert_float(grayref[fxy.y*dsstride+fxy.x+1]);
     float refgray10=convert_float(grayref[(fxy.y+1)*dsstride+fxy.x]);
     float refgray11=convert_float(grayref[(fxy.y+1)*dsstride+fxy.x+1]);
     float refgray=(refgray00*(1.f-fdis.x)+refgray01*fdis.x)*(1.f-fdis.y)+(refgray10*(1.f-fdis.x)+refgray11*fdis.x)*fdis.y;
     grayrefrect[xyPos.y*grayrectstride+xyPos.x]=convert_uchar(refgray);
     float matgray00=convert_float(graymat[fxy.y*dsstride+fxy.x]);
     float matgray01=convert_float(graymat[fxy.y*dsstride+fxy.x+1]);
     float matgray10=convert_float(graymat[(fxy.y+1)*dsstride+fxy.x]);
     float matgray11=convert_float(graymat[(fxy.y+1)*dsstride+fxy.x+1]);
     float matgray=(matgray00*(1.f-fdis.x)+matgray01*fdis.x)*(1.f-fdis.y)+(matgray10*(1.f-fdis.x)+matgray11*fdis.x)*fdis.y;
     graymatrect[xyPos.y*grayrectstride+xyPos.x]=convert_uchar(matgray);
 }
  __inline int compute_distance_light(__global uchar *grayref,__global uchar *graymatch,int graystride,
                                      int ax,int ay,int bx,int by,int rect_w,int rect_h)
  {
      ax=clamp(ax,0,rect_w-1);
      ay=clamp(ay,0,rect_h-1);
      bx=clamp(bx,0,rect_w-1);
      by=clamp(by,0,rect_h-1);
      int diff=convert_int(grayref[ay*graystride+ax])-convert_int(graymatch[by*graystride+bx]);
      return abs(diff);
  }
  __inline int compute_distance(__global uchar *grayref,__global uchar *graymatch,int graystride,
                                  int ax,int ay,int bx,int by,int rect_w,int rect_h)
  {
      int sum_diff = 0;
      bx=clamp(bx,0,rect_w-1);
      by=clamp(by,0,rect_h-1);
      int left=max(max(-3,-ax),-bx);
      int top=max(max(-3,-ay),-by);
      int right=min(min(3,rect_w-1-ax),rect_w-1-bx);
      int down=min(min(3,rect_h-1-ay),rect_h-1-by);
      for(int drow=top;drow<=down;drow++)
      {
          for(int dcol=left;dcol<=right;dcol++)
          {
              int diff=convert_int(grayref[(ay+drow)*graystride+(ax+dcol)])-convert_int(graymatch[(by+drow)*graystride+(bx+dcol)]);
              sum_diff += (diff*diff);
          }
      }
      return sum_diff;
  }
  __inline void update_light(int *best_dis,int *best_x,int *best_y,int new_dis,int new_x,int new_y)
  {
      if(new_dis<*best_dis)
      {
          *best_dis=new_dis;
          *best_x=new_x;
          *best_y=new_y;
      }
  }
  __inline void update(int *best_dis,int *best_x,int *best_y,int new_dis,int new_x,int new_y,int x,int y)
  {
      if(new_dis<*best_dis)
      {
          *best_dis=new_dis;
          *best_x=new_x;
          *best_y=new_y;
      }
      // else if(new_dis==*best_dis)
      // {
      //     int new_flow=abs(new_x-x)+abs(new_y-y);
      //     int best_flow=abs(*best_x-x)+abs(*best_y-y);
      //     if(new_flow<best_flow)
      //     {
      //         *best_x=new_x;
      //         *best_y=new_y;
      //         *best_dis=new_dis;
      //     }
      // }
  }
  __inline int randomNum(__global short *randomTab,int randomStride,int randomChannels,
                          int x,int y,int z,int upper_bound,int lower_bound)
  {
      int randomnum=convert_int(randomTab[y*randomStride+x*randomChannels+z]);
     return (randomnum % (upper_bound - lower_bound + 1)) + lower_bound;
 }
  __inline void random_search_light(__global uchar *grayref,__global uchar *graymatch,int graystride,int rect_w,int rect_h,
                                     __global short *randomTab,int randomStride,int randomChannels,
                                      int x,int y,int *best_dis,int *best_x,int *best_y,int max_iter,int rx,int ry)
 {
      for(int i=0;i<max_iter;i++)
      {
          if( (rx==0) || (ry==0))
          {
              break;
          }
          int min_rand_x= ((rx<*best_x) ? (-rx):(-*best_x));
          int max_rand_x= ((rx<(rect_w-1-*best_x)) ? rx:(rect_w-1-*best_x));
          int new_x = *best_x+randomNum(randomTab,randomStride,randomChannels,x,y,0,min_rand_x,max_rand_x+1);
          int min_rand_y= ((ry<*best_y) ? (-ry):(-*best_y));
          int max_rand_y= ((ry<(rect_h-1-*best_y)) ? ry:(rect_h-1-*best_y));
          int new_y= *best_y+randomNum(randomTab,randomStride,randomChannels,x,y,1,min_rand_y,max_rand_y+1);
          int new_dis= compute_distance_light(grayref,graymatch,graystride,x,y,new_x,new_y,rect_w,rect_h);
          update_light(best_dis,best_x,best_y,new_dis,new_x,new_y);
         rx/=2;
          ry/=2;
      }
  }
  __inline void random_search(__global uchar *grayref,__global uchar *graymatch,int graystride,int rect_w,int rect_h,
                             __global short *randomTab,int randomStride,int randomChannels,
                              int x,int y,int *best_dis,int *best_x,int *best_y,int max_iter,int rx,int ry)
 {
      for(int i=0;i<max_iter;i++)
      {
          if( (rx==0) || (ry==0))
          {
              break;
          }
          int min_rand_x= ((rx<*best_x) ? (-rx):(-*best_x));
          int max_rand_x= ((rx<(rect_w-1-*best_x)) ? rx:(rect_w-1-*best_x));
          int new_x = *best_x+randomNum(randomTab,randomStride,randomChannels,x,y,0,min_rand_x,max_rand_x+1);
          int min_rand_y= ((ry<*best_y) ? (-ry):(-*best_y));
          int max_rand_y= ((ry<(rect_h-1-*best_y)) ? ry:(rect_h-1-*best_y));
          int new_y= *best_y+randomNum(randomTab,randomStride,randomChannels,x,y,1,min_rand_y,max_rand_y+1);
          int new_dis= compute_distance(grayref,graymatch,graystride,x,y,new_x,new_y,rect_w,rect_h);
          update(best_dis,best_x,best_y,new_dis,new_x,new_y,x,y);
         rx/=2;
          ry/=2;
      }
  }
  __kernel void patchMatch_propagation_light0(__global short *randomTab,int randomStride,
                                              __global int *max_flow,
                                              __global uchar *grayref,__global uchar *graymatch,int graystride,
                                              __global int *flowbox,int flowboxstride,
                                              int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int origin_x=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
     int origin_y=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
     int best_x=origin_x;
     int best_y=origin_y;
     int best_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,best_x,best_y,width,height);
     if(0==best_dis)
     {
         return;
     }
     if(xyPos.y>0)
     {
         int new_x=clamp(flowbox[(xyPos.y-1)*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[(xyPos.y-1)*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update_light(&best_dis,&best_x,&best_y,new_dis,new_x,new_y);
     }
     if(xyPos.x>0)
     {
         int new_x=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x-1)*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x-1)*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update_light(&best_dis,&best_x,&best_y,new_dis,new_x,new_y);
     }
     if((best_x!=origin_x)||(best_y!=origin_y))
     {
         random_search_light(grayref,graymatch,graystride,width,height,randomTab,randomStride,2,xyPos.x,xyPos.y,&best_dis,&best_x,&best_y,5,30,30);
     }
     else
     {
         int tmp_x=clamp(xyPos.x+randomNum(randomTab,randomStride,2,xyPos.x,xyPos.y,0,-5,6),0,width-1);
         int tmp_y=clamp(xyPos.y+randomNum(randomTab,randomStride,2,xyPos.x,xyPos.y,1,-5,6),0,height-1);
         int new_x=clamp(flowbox[tmp_y*flowboxstride+tmp_x*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[tmp_y*flowboxstride+tmp_x*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         random_search_light(grayref,graymatch,graystride,width,height,randomTab,randomStride,2,xyPos.x,xyPos.y,&best_dis,&best_x,&best_y,5,max_flow[0]/2,max_flow[0]/2);
         update_light(&best_dis,&best_x,&best_y,new_dis,new_x,new_y);
     }
     atomic_xchg(flowbox+xyPos.y*flowboxstride+xyPos.x*2+0,best_x-xyPos.x);
     atomic_xchg(flowbox+xyPos.y*flowboxstride+xyPos.x*2+1,best_y-xyPos.y);
 }
  __kernel void patchMatch_propagation_light1(__global short *randomTab,int randomStride,
                                              __global int *max_flow,
                                              __global uchar *grayref,__global uchar *graymatch,int graystride,
                                              __global int *flowbox,int flowboxstride,
                                              int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int origin_x=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
     int origin_y=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
     int best_x=origin_x;
     int best_y=origin_y;
     int best_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,best_x,best_y,width,height);
     if(0==best_dis)
     {
         return;
     }
     if(xyPos.y<(height-2))
     {
         int new_x=clamp(flowbox[(xyPos.y+1)*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[(xyPos.y+1)*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update_light(&best_dis,&best_x,&best_y,new_dis,new_x,new_y);
     }
     if(xyPos.x<(width-2))
     {
         int new_x=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x+1)*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x+1)*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update_light(&best_dis,&best_x,&best_y,new_dis,new_x,new_y);
     }
     if((best_x!=origin_x)||(best_y!=origin_y))
     {
         random_search_light(grayref,graymatch,graystride,width,height,randomTab,randomStride,2,xyPos.x,xyPos.y,&best_dis,&best_x,&best_y,5,30,30);
     }
     else
     {
         int tmp_x=clamp(xyPos.x+randomNum(randomTab,randomStride,2,xyPos.x,xyPos.y,0,-5,6),0,width-1);
         int tmp_y=clamp(xyPos.y+randomNum(randomTab,randomStride,2,xyPos.x,xyPos.y,1,-5,6),0,height-1);
         int new_x=clamp(flowbox[tmp_y*flowboxstride+tmp_x*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[tmp_y*flowboxstride+tmp_x*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance_light(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         random_search_light(grayref,graymatch,graystride,width,height,randomTab,randomStride,2,xyPos.x,xyPos.y,&best_dis,&best_x,&best_y,5,max_flow[0]/2,max_flow[0]/2);
         update_light(&best_dis,&best_x,&best_y,new_dis,new_x,new_y);
     }
     atomic_xchg(flowbox+xyPos.y*flowboxstride+xyPos.x*2+0,best_x-xyPos.x);
     atomic_xchg(flowbox+xyPos.y*flowboxstride+xyPos.x*2+1,best_y-xyPos.y);
 }
  __kernel void patchMatch_propagation(__global short *randomTab,int randomStride,
                                      __global int *max_flow,int cur_a,
                                      __global uchar *grayref,__global uchar *graymatch,int graystride,
                                      __global int *flowbox,int flowboxstride,
                                      int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     if(((xyPos.x+xyPos.y)%2)==cur_a)
     {
         return;
     }
     int origin_x=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
     int origin_y=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
     int best_x=origin_x;
     int best_y=origin_y;
     int best_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,best_x,best_y,width,height);
     if(0==best_dis)
     {
         return;
     }
     if(xyPos.y>0)
     {
         int new_x=clamp(flowbox[(xyPos.y-1)*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[(xyPos.y-1)*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     }
     if(xyPos.x>0)
     {
         int new_x=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x-1)*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x-1)*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     }
     if(xyPos.y<(height-1))
     {
         int new_x=clamp(flowbox[(xyPos.y+1)*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[(xyPos.y+1)*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     }
     if(xyPos.x<(width-1))
     {
         int new_x=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x+1)*2+0]+xyPos.x,0,width-1);
         int new_y=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x+1)*2+1]+xyPos.y,0,height-1);
         int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     }
     // if(xyPos.y>5)
     // {
     //     int new_x=clamp(flowbox[(xyPos.y-5)*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
     //     int new_y=clamp(flowbox[(xyPos.y-5)*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
     //     int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
     //     update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     // }
     // if(xyPos.x>5)
     // {
     //     int new_x=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x-5)*2+0]+xyPos.x,0,width-1);
     //     int new_y=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x-5)*2+1]+xyPos.y,0,height-1);
     //     int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
     //     update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     // }
     // if(xyPos.y<(height-5))
     // {
     //     int new_x=clamp(flowbox[(xyPos.y+5)*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
     //     int new_y=clamp(flowbox[(xyPos.y+5)*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
     //     int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
     //     update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     // }
     // if(xyPos.x<(width-5))
     // {
     //     int new_x=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x+5)*2+0]+xyPos.x,0,width-1);
     //     int new_y=clamp(flowbox[xyPos.y*flowboxstride+(xyPos.x+5)*2+1]+xyPos.y,0,height-1);
     //     int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
     //     update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
     // }
     if(0!=best_dis)
     {
         if((best_x!=origin_x)||(best_y!=origin_y))
         {
             random_search(grayref,graymatch,graystride,width,height,randomTab,randomStride,2,xyPos.x,xyPos.y,&best_dis,&best_x,&best_y,5,30,30);
         }
         // else
         // {
         //     int tmp_x=clamp(xyPos.x+randomNum(randomTab,randomStride,2,xyPos.x,xyPos.y,0,-5,6),0,width-1);
         //     int tmp_y=clamp(xyPos.y+randomNum(randomTab,randomStride,2,xyPos.x,xyPos.y,1,-5,6),0,height-1);
         //     int new_x=clamp(flowbox[tmp_y*flowboxstride+tmp_x*2+0]+xyPos.x,0,width-1);
         //     int new_y=clamp(flowbox[tmp_y*flowboxstride+tmp_x*2+1]+xyPos.y,0,height-1);
         //     int new_dis=compute_distance(grayref,graymatch,graystride,xyPos.x,xyPos.y,new_x,new_y,width,height);
         //     random_search(grayref,graymatch,graystride,width,height,randomTab,randomStride,2,xyPos.x,xyPos.y,&best_dis,&best_x,&best_y,5,max_flow[0]/2,max_flow[0]/2);
         //     update(&best_dis,&best_x,&best_y,new_dis,new_x,new_y,xyPos.x,xyPos.y);
         // }
     }
     atomic_xchg(flowbox+xyPos.y*flowboxstride+xyPos.x*2+0,best_x-xyPos.x);
     atomic_xchg(flowbox+xyPos.y*flowboxstride+xyPos.x*2+1,best_y-xyPos.y);
 }
  __kernel void patchMatch_reconstruction(__global ushort *match,int matchstride,
                                          int oriwidth,int oriheight,
                                          int left,int top,int right,int bottom,
                                          __global int *flowbox,int flowboxstride,
                                          __global int *accum1,int accum1stride,
                                          __global int *accum2,int accum2stride,
                                          int width,int height)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     int bx=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
     int by=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
     int inleft=max(max(-3,-xyPos.x),-bx);
     int intop=max(max(-3,-xyPos.y),-by);
     int inright=min(min(3,width-1-xyPos.x),width-1-bx);
     int indown=min(min(3,height-1-xyPos.y),height-1-by);
     for(int drow=intop;drow<=indown;drow++)
     {
         for(int dcol=inleft;dcol<=inright;dcol++)
         {
             int3 rgbtmp=convert_int3(vload3(0,match+(top+by+drow)*matchstride+(left+bx+dcol)*3));
             atomic_add(accum1+(xyPos.y+drow)*accum1stride+(xyPos.x+dcol)*3+0,rgbtmp.s0);
             atomic_add(accum1+(xyPos.y+drow)*accum1stride+(xyPos.x+dcol)*3+1,rgbtmp.s1);
             atomic_add(accum1+(xyPos.y+drow)*accum1stride+(xyPos.x+dcol)*3+2,rgbtmp.s2);
             atomic_add(accum2+(xyPos.y+drow)*accum2stride+(xyPos.x+dcol),1);
         }
     }
 }
  __kernel void patchMatch_fillwarp(__global ushort *warp,__global ushort *mat,int stride,
                                  int oriwidth,int oriheight,
                                  int left,int top,int right,int bottom,
                                  __global int *accum1,int accum1stride,
                                  __global int *accum2,int accum2stride,
                                  __global int *flowbox,int flowboxstride,
                                  int width,int height)
  {
      int2  xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float3 rgb=convert_float3(vload3(0,accum1+xyPos.y*accum1stride+xyPos.x*3));
     float div=convert_float(accum2[xyPos.y*accum2stride+xyPos.x]);
     if(div>0.f)
     {
         rgb/=div;
     }
     else
     {
         int bx=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+0]+xyPos.x,0,width-1);
         int by=clamp(flowbox[xyPos.y*flowboxstride+xyPos.x*2+1]+xyPos.y,0,height-1);
         rgb=convert_float3(vload3(0,mat+(top+by)*stride+(left+bx)*3));
     }
     vstore3(convert_ushort3(rgb),0,warp+(top+xyPos.y)*stride+(left+xyPos.x)*3);
 }
  __kernel void rebuildmat(__global ushort *ref,float ratio,float patch_match_thresh,
                          float motion_error_thresh0,float motion_error_thresh1,
                          __global ushort *mat,__global ushort *warp,
                          int u16stride,int width,int height,
                          __global uchar *motionmask,__global uchar *patchmask,
                          int u8stride,int width_ds,int height_ds)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float motion_level=convert_float(motionmask[xyPos.y/2*u8stride+xyPos.x/2])/255.f;
     if(motion_level==0.f)
     {
         return;
     }
     float3 rgbref=convert_float3(vload3(0,ref+xyPos.y*u16stride+xyPos.x*3))/16383.f;
     float3 rgbmat=convert_float3(vload3(0,mat+xyPos.y*u16stride+xyPos.x*3))/16383.f;
     float3 rgbwarp=convert_float3(vload3(0,warp+xyPos.y*u16stride+xyPos.x*3))/16383.f;
     float patch_level=convert_float(patchmask[xyPos.y/2*u8stride+xyPos.x/2])/255.f;
     float ref_max=fmax(fmax(rgbref.s0,rgbref.s1),rgbref.s2);
      if(ref_max>0.9f)
      {
          float ref_mean=(rgbref.s0+rgbref.s1+rgbref.s2)/3.f;
          float warp_mean=(rgbwarp.s0+rgbwarp.s1+rgbwarp.s2)/3.f*ratio;
          float error=(ref_mean-warp_mean)/(ref_mean+0.00001f);
          float motion_fix_weight=(error - motion_error_thresh0) / (motion_error_thresh1 - motion_error_thresh0);
          motion_fix_weight=clamp(motion_fix_weight,0.f,1.f);
          rgbwarp=motion_fix_weight*rgbref/ratio+(1.f-motion_fix_weight)*rgbwarp;
      }
      rgbwarp=motion_level*rgbwarp+(1.f-motion_level)*rgbmat;
      vstore3(convert_ushort3(rgbwarp*16383.f),0,mat+xyPos.y*u16stride+xyPos.x*3);
  }
  __kernel void getfusionmaskFromTwo(__global ushort *evref,float gainref,
                                      __global ushort *evmat,float gainmat,
                                      int u16stride, float div,
                                      float highlight_blend_min,float highlight_blend_max,
                                      float highlight_error_thresh0,float highlight_error_thresh1,
                                      __global uchar *fusion,int u8stride,
                                      int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float3 rgbref=convert_float3(vload3(0,evref+xyPos.y*u16stride+xyPos.x*3))*div*gainref;
     float3 rgbmat=convert_float3(vload3(0,evmat+xyPos.y*u16stride+xyPos.x*3))*div*gainmat;
     float refmax=fmax(fmax(rgbref.s0,rgbref.s1),rgbref.s2);
     float matmax=fmax(fmax(rgbmat.s0,rgbmat.s1),rgbmat.s2);
     float highlight_blend_weight=refmax-highlight_blend_min;
     highlight_blend_weight=clamp(highlight_blend_weight,0.f,highlight_blend_max-highlight_blend_min)/(highlight_blend_max-highlight_blend_min);
     float highlight_fix_weight=(matmax-highlight_error_thresh0)/(highlight_error_thresh1-highlight_error_thresh0);
     highlight_fix_weight=clamp(highlight_fix_weight,0.f,1.f);
     fusion[xyPos.y*u8stride+xyPos.x]=convert_uchar(highlight_blend_weight*highlight_fix_weight*255.f);
 }
  __kernel void getfusionmaskFromThree(__global ushort *ev0,float gain0,
                                      __global ushort *evn,float gainn,
                                      __global ushort *evm,float gainm,
                                      int u16stride, float div,
                                      float highlight_blend_min,float highlight_blend_max,
                                      float highlight_error_thresh0,float highlight_error_thresh1,
                                      __global uchar *fusion0,__global uchar *fusion1,int u8stride,
                                      int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float3 rgbref=convert_float3(vload3(0,ev0+xyPos.y*u16stride+xyPos.x*3))*div*gain0;
     float3 rgbmat=convert_float3(vload3(0,evn+xyPos.y*u16stride+xyPos.x*3))*div*gainn;
     float fusionval0=convert_float(fusion0[xyPos.y*u8stride+xyPos.x])/255.f;
     rgbref=rgbref*(1.f-fusionval0)+rgbmat*fusionval0;
     rgbmat=convert_float3(vload3(0,evm+xyPos.y*u16stride+xyPos.x*3))*div*gainm;
     float refmax=fmax(fmax(rgbref.s0,rgbref.s1),rgbref.s2);
     float matmax=fmax(fmax(rgbmat.s0,rgbmat.s1),rgbmat.s2);
     float highlight_blend_weight=refmax-highlight_blend_min;
     highlight_blend_weight=clamp(highlight_blend_weight,0.f,highlight_blend_max-highlight_blend_min)/(highlight_blend_max-highlight_blend_min);
     float highlight_fix_weight=(matmax-highlight_error_thresh0)/(highlight_error_thresh1-highlight_error_thresh0);
     highlight_fix_weight=clamp(highlight_fix_weight,0.f,1.f);
     fusion1[xyPos.y*u8stride+xyPos.x]=convert_uchar(highlight_blend_weight*highlight_fix_weight*255.f);
 }
  __kernel void mergeEv0NM(__global ushort *ev0,float gain0,
                          __global ushort *evn,float gainn,
                          __global ushort *evm,float gainm,
                          __global ushort *output,
                          int u16stride, float div,
                          __global uchar *fusion0,__global uchar *fusion1,int u8stride,
                          float dgain,__global float *lsc_luma,int lsc_stride,int width_lsc,int height_lsc,
                          int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float2 fLscPos;
     fLscPos.x=convert_float(xyPos.x)/convert_float(width-1)*convert_float(width_lsc-1);
     fLscPos.y=convert_float(xyPos.y)/convert_float(height-1)*convert_float(height_lsc-1);
     float2 dis=fLscPos-floor(fLscPos);
     int2 xy0=convert_int2(floor(fLscPos));
     int2 xy1;
     xy1.x=min(xy0.x+1,width_lsc-1);
     xy1.y=min(xy0.y+1,height_lsc-1);
     float lsc00=lsc_luma[xy0.y*lsc_stride+xy0.x];
     float lsc01=lsc_luma[xy0.y*lsc_stride+xy1.x];
     float lsc10=lsc_luma[xy1.y*lsc_stride+xy0.x];
     float lsc11=lsc_luma[xy1.y*lsc_stride+xy1.x];
     float lscgain=(1.f-dis.y)*((1.f-dis.x)*lsc00+dis.x*lsc01)+dis.y*((1.f-dis.x)*lsc10+dis.x*lsc11);
     float3 rgb0=convert_float3(vload3(0,ev0+xyPos.y*u16stride+xyPos.x*3))*div*gain0;
     float3 rgbn=convert_float3(vload3(0,evn+xyPos.y*u16stride+xyPos.x*3))*div*gainn;
     float3 rgbm=convert_float3(vload3(0,evm+xyPos.y*u16stride+xyPos.x*3))*div*gainm;
     float fusionval0=convert_float(fusion0[xyPos.y*u8stride+xyPos.x])/255.f;
     float fusionval1=convert_float(fusion1[xyPos.y*u8stride+xyPos.x])/255.f;
     float3 rgb=rgb0*(1.f-fusionval0)+rgbn*fusionval0;
     rgb=rgb*(1.f-fusionval1)+rgbm*fusionval1;
     rgb*=dgain;
     rgb*=lscgain;
     rgb*=16383.f;
     rgb.s0=rgb.s0<1.f?1.2599210498948732f:rgb.s0;
     rgb.s1=rgb.s1<1.f?1.2599210498948732f:rgb.s1;
     rgb.s2=rgb.s2<1.f?1.2599210498948732f:rgb.s2;
     rgb = round(1024.f*native_log(rgb));
     vstore3(convert_ushort3(rgb.s012),0,output+xyPos.y*u16stride+xyPos.x*3);
 }
  __kernel void mergeEv0N(__global ushort *ev0,float gain0,
                          __global ushort *evn,float gainn,
                          __global ushort *output,
                          int u16stride, float div,
                          __global uchar *fusion0,int u8stride,
                          float dgain,__global float *lsc_luma,int lsc_stride,int width_lsc,int height_lsc,
                          int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float2 fLscPos;
     fLscPos.x=convert_float(xyPos.x)/convert_float(width-1)*convert_float(width_lsc-1);
     fLscPos.y=convert_float(xyPos.y)/convert_float(height-1)*convert_float(height_lsc-1);
     float2 dis=fLscPos-floor(fLscPos);
     int2 xy0=convert_int2(floor(fLscPos));
     int2 xy1;
     xy1.x=min(xy0.x+1,width_lsc-1);
     xy1.y=min(xy0.y+1,height_lsc-1);
     float lsc00=lsc_luma[xy0.y*lsc_stride+xy0.x];
     float lsc01=lsc_luma[xy0.y*lsc_stride+xy1.x];
     float lsc10=lsc_luma[xy1.y*lsc_stride+xy0.x];
     float lsc11=lsc_luma[xy1.y*lsc_stride+xy1.x];
     float lscgain=(1.f-dis.y)*((1.f-dis.x)*lsc00+dis.x*lsc01)+dis.y*((1.f-dis.x)*lsc10+dis.x*lsc11);
     float3 rgb0=convert_float3(vload3(0,ev0+xyPos.y*u16stride+xyPos.x*3))*div*gain0;
     float3 rgbn=convert_float3(vload3(0,evn+xyPos.y*u16stride+xyPos.x*3))*div*gainn;
     float fusionval0=convert_float(fusion0[xyPos.y*u8stride+xyPos.x])/255.f;
     float3 rgb=rgb0*(1.f-fusionval0)+rgbn*fusionval0;
     rgb*=dgain;
     rgb*=lscgain;
     rgb*=16383.f;
     rgb.s0=rgb.s0<1.f?1.2599210498948732f:rgb.s0;
     rgb.s1=rgb.s1<1.f?1.2599210498948732f:rgb.s1;
     rgb.s2=rgb.s2<1.f?1.2599210498948732f:rgb.s2;
     rgb = round(1024.f*native_log(rgb));
     vstore3(convert_ushort3(rgb.s012),0,output+xyPos.y*u16stride+xyPos.x*3);
 }
  __kernel void mergeEv0(__global ushort *ev0,float gain0,
                          __global ushort *output,
                          int u16stride, float div,
                          float dgain,__global float *lsc_luma,int lsc_stride,int width_lsc,int height_lsc,
                          int width,int height)
  {
      int2 xyPos = (int2)(get_global_id(0), get_global_id(1));
     if(xyPos.x>=width||xyPos.y>=height)
     {
         return;
     }
     float2 fLscPos;
     fLscPos.x=convert_float(xyPos.x)/convert_float(width-1)*convert_float(width_lsc-1);
     fLscPos.y=convert_float(xyPos.y)/convert_float(height-1)*convert_float(height_lsc-1);
     float2 dis=fLscPos-floor(fLscPos);
     int2 xy0=convert_int2(floor(fLscPos));
     int2 xy1;
     xy1.x=min(xy0.x+1,width_lsc-1);
     xy1.y=min(xy0.y+1,height_lsc-1);
     float lsc00=lsc_luma[xy0.y*lsc_stride+xy0.x];
     float lsc01=lsc_luma[xy0.y*lsc_stride+xy1.x];
     float lsc10=lsc_luma[xy1.y*lsc_stride+xy0.x];
     float lsc11=lsc_luma[xy1.y*lsc_stride+xy1.x];
     float lscgain=(1.f-dis.y)*((1.f-dis.x)*lsc00+dis.x*lsc01)+dis.y*((1.f-dis.x)*lsc10+dis.x*lsc11);
     float3 rgb=convert_float3(vload3(0,ev0+xyPos.y*u16stride+xyPos.x*3))*div*gain0;
     rgb*=dgain;
     rgb*=lscgain;
     rgb*=16383.f;
     rgb.s0=rgb.s0<1.f?1.2599210498948732f:rgb.s0;
     rgb.s1=rgb.s1<1.f?1.2599210498948732f:rgb.s1;
     rgb.s2=rgb.s2<1.f?1.2599210498948732f:rgb.s2;
     rgb = round(1024.f*native_log(rgb));
     vstore3(convert_ushort3(rgb.s012),0,output+xyPos.y*u16stride+xyPos.x*3);
 }
  
