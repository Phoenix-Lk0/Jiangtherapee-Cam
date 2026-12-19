import os
import cv2
import numpy as np
import darkroom
import ort_mobile as ort
import legacy_texture as texture
from engine import (ASSETS, PROFILES, DEFAULT_PROFILE, display, encode,
                    linear, nchw, hwc, preview_input, fit_edge)

def prepare(rgb,grade,speed=None):return darkroom.apply(texture.chroma(rgb,grade.chroma,speed),grade)


def style_input(photo, rgb):
    if photo.method != 'Linear RGB' or rgb.max() <= 1:
        return rgb
    # Use one divisor per pixel to preserve RGB ratios at the model boundary.
    peak = np.maximum(np.maximum(rgb[..., 0], rgb[..., 1]), rgb[..., 2])
    np.maximum(peak, 1, out=peak)
    return rgb / peak[..., None]


def normalized_axis(indices, start, size):
    return np.clip((indices.astype('f') + (.5 - start)) * (2. / size) - 1., -1, 1)


def prepare_proxy(photo, grade, scene=False):
    rgb = photo.proxy
    if grade.vignette:
        ys, xs = photo.crop
        height, width = rgb.shape[:2]
        x = normalized_axis(np.arange(width), xs.start, xs.stop-xs.start)
        y = normalized_axis(np.arange(height), ys.start, ys.stop-ys.start)
        rgb = darkroom.apply_vignette(rgb, grade.vignette, x, y)
    return rgb if scene else prepare(rgb, grade)

SIGNALS=['regions',*(f'features_{depth}' for depth in (3,6,9,12)),*(f'routing_{idx}' for idx in range(3))]

class Engine:
    def __init__(self,profile=DEFAULT_PROFILE):
        if profile not in PROFILES:raise ValueError(profile)
        self.profile=profile
        self.folder=ASSETS/'vivid' if profile=='vivid' else ASSETS
        self.sessions={}

    def session(self,key):
        if key not in self.sessions:
            if key in ('portrait','landscape'):self.sessions.pop('portrait' if key=='landscape' else 'landscape',None)
            opts=ort.SessionOptions();opts.intra_op_num_threads=min(4,os.cpu_count() or 1);opts.inter_op_num_threads=1
            opts.add_session_config_entry('session.intra_op.allow_spinning','0')
            self.sessions[key]=ort.InferenceSession(str(self.folder/(('legacy_'+key if key in ('portrait','landscape') else key)+'.onnx')),opts,providers=['CPUExecutionProvider'])
        return self.sessions[key]

    def predict(self,photo,grade):
        preview,controls,_=self.preview_pass(photo,grade,False)
        return preview,controls

    def preview_pass(self,photo,grade,inspect,rgb=None):
        if rgb is None:rgb=prepare_proxy(photo,grade)
        key='landscape' if photo.proxy.shape[1]==512 else 'portrait'
        names=['graded_rgb','fine','prior','grid1','grid2'];extra=SIGNALS if inspect else []
        out,fine,prior,grid1,grid2,*fields=self.session(key).run(names+extra,{'linear_rgb':nchw(style_input(photo,rgb))})
        clean=hwc(out)[photo.crop];signals=dict(zip(extra,fields)) if inspect else None
        if inspect:signals['clean']=display(clean)
        return texture.grain_preview(clean,grade,photo.iso,photo.full_scale),(hwc(fine),hwc(prior),grid1,grid2),signals

    def analyze_preview(self,photo,grade,options=None):
        if options is not None and options.terminate:raise InterruptedError('已取消')
        rgb=prepare_proxy(photo,grade);key='landscape' if rgb.shape[1]==512 else 'portrait'
        if options is not None and options.terminate:raise InterruptedError('已取消')
        rendered,fine,prior,grid1,grid2,*fields=self.session(key).run(['graded_rgb','fine','prior','grid1','grid2',*SIGNALS],{'linear_rgb':nchw(style_input(photo,rgb))},options)
        source=display(rgb[photo.crop]);codes=np.rint(np.clip(encode(hwc(rendered)[photo.crop]),0,1)*65535).astype('uint16')
        small=np.rint(codes/np.float32(257)).astype('uint8');return grade,small,(hwc(fine),hwc(prior),grid1,grid2),source,dict(zip(SIGNALS,fields),proxy_codes=codes)

    def render_preview(self,photo,scan,edge,cancelled,options=None):
        if cancelled():raise InterruptedError('已取消')
        grade,_,controls,source,fields=scan;image=preview_input(photo,edge,cancelled);height,width=image.shape[:2];base_size=source.shape[1::-1];native_edge=photo.full_scale*max(base_size)
        if native_edge>=max(base_size) and edge<=max(base_size):codes=fit_edge(fields['proxy_codes'],edge)
        else:
            codes=np.empty((height,width,3),'uint16');self.tiles(photo,grade,controls,image,True,codes,lambda *counts:None,cancelled,options=options)
        if cancelled():raise InterruptedError('已取消')
        method=cv2.INTER_AREA if max(height,width)>=max(base_size) else cv2.INTER_LINEAR
        clean=cv2.resize(codes,base_size,interpolation=method)
        view=texture.preview_codes(codes,grade,photo.iso,native_edge/max(height,width));small=cv2.resize(view,base_size,interpolation=method)
        return (grade,small,controls,source,dict(fields,clean=np.rint(clean/257.).astype('uint8'))),edge,view,display(image)

    def tiles(self,photo,grade,controls,image,already,dest,progress,cancelled,tile=384,options=None,speed=None):
        fine,prior,grid1,grid2=controls
        height,width=image.shape[:2];ph,pw=photo.proxy.shape[:2];ys,xs=photo.crop
        sx=(xs.stop-xs.start)/width;sy=(ys.stop-ys.start)/height
        xmin=-round(xs.start/sx);ymin=-round(ys.start/sy)
        xmax=width+round((pw-xs.stop)/sx);ymax=height+round((ph-ys.stop)/sy)
        total=((width+tile-1)//tile)*((height+tile-1)//tile);count=0
        halo=(16 if self.profile=='vivid' else 28) if speed else 32
        atlas=self.folder/'atlas.onnx';maps=dict(fine_grid=nchw(fine),prior_grid=nchw(prior)) if speed and speed.available(atlas) else None
        for top in range(0,height,tile):
            for left in range(0,width,tile):
                if cancelled():raise InterruptedError('已取消')
                bottom,right=min(height,top+tile),min(width,left+tile)
                first=max(xmin,left-halo);last=min(xmax,right+halo);upper=max(ymin,top-halo);lower=min(ymax,bottom+halo)
                xx=np.arange(first,last,dtype=np.int32);yy=np.arange(upper,lower,dtype=np.int32)
                sample=image[upper:lower,first:last] if 0<=first and last<=width and 0<=upper and lower<=height else image[yy.clip(0,height-1)[:,None],xx.clip(0,width-1)[None,:]]
                source=linear(sample,already)
                if grade.vignette:
                    vx=normalized_axis(xx.clip(0,width-1),0,width)
                    vy=normalized_axis(yy.clip(0,height-1),0,height)
                    source=darkroom.apply_vignette(source,grade.vignette,vx,vy)
                source=prepare(source,grade)
                px=(xs.start+(xx.astype('f')+.5)*sx)/pw;py=(ys.start+(yy.astype('f')+.5)*sy)/ph
                pos=np.empty((1,len(yy),len(xx),2),dtype='f');pos[0,:,:,0]=2*(px-.5*sx/pw)-1;pos[0,:,:,1]=(2*(py-.5*sy/ph)-1)[:,None]
                inputs=dict(source=nchw(style_input(photo,source)),grid1=grid1,grid2=grid2,position=pos);result=None
                if maps and speed.available(atlas):result=speed.run(atlas,dict(inputs,**maps,uv_x=px,uv_y=py))
                if result is None:result=self.session('tile').run(None,dict(inputs,fine=nchw(sample_map(fine,px,py)),prior=nchw(sample_map(prior,px,py))),options)[0]
                central=result[0,:,top-upper:bottom-upper,left-first:right-first].transpose(1,2,0)
                dest[top:bottom,left:right]=np.rint(np.clip(encode(central),0,1)*65535).astype('uint16')
                count+=1;progress(count,total)

def sample_map(field,px,py):
    height,width=field.shape[:2];xx=np.clip(px*width-.5,0,width-1);yy=np.clip(py*height-.5,0,height-1)
    base_x=xx.astype('i');base_y=yy.astype('i');nx=np.minimum(base_x+1,width-1);ny=np.minimum(base_y+1,height-1)
    dx=(xx-base_x).astype('f')[None,:,None];dy=(yy-base_y).astype('f')[:,None,None]
    first=int(base_y[0]);last=int(ny[-1]);slab=field[first:last+1]
    rows=slab[:,base_x]*(1-dx)+slab[:,nx]*dx
    return rows[base_y-first]*(1-dy)+rows[ny-first]*dy

