"""JCam Night20 reconstruction and mobile export. Supply your own JDD checkpoint."""
import argparse
from pathlib import Path
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from export_n7v5 import Graph, tf


def conv(a, b, k=3, s=1):
    return nn.Conv2d(a, b, k, s, k//2)


def pair(a, b, s=1, k=3):
    return nn.Sequential(conv(a,b,k,s), nn.ReLU(), conv(b,b), nn.ReLU())


def up(a, b):
    return nn.Sequential(conv(a,4*b,1), nn.PixelShuffle(2))


def dec(x):
    return torch.sinh(x.float().clamp(-7.,7.))*.025


class PackedJDD(nn.Module):
    """U-Net in Bayer cell coordinates. Last 16 planes carry RGB x 4 and 4 logits."""
    def __init__(self,w):
        super().__init__()
        self.d0=pair(9,w)
        self.d1=pair(w,w*2,2)
        self.d2=pair(2*w,4*w,2)
        self.u2=up(4*w,2*w)
        self.c1=pair(4*w,2*w)
        self.u1=up(2*w,w)
        self.c0=pair(2*w,w)
        self.out=conv(w+4,16)
        self.init_bilinear()
    @torch.no_grad()
    def init_bilinear(self):
        # Seed the final signed, encoded RAW skip as bilinear demosaicing plus a small
        # nonzero decoder residual. Confidence logits remain trainable and near zero.
        self.out.weight.mul_(.003)
        self.out.bias.zero_()
        self.out.weight[:,-4:].zero_()
        for p,(y,x) in enumerate(((0,0),(0,1),(1,0),(1,1))):
            for ch in range(3):
                for dy in (-1,0,1):
                    for dx in (-1,0,1):
                        v,u=y+dy,x+dx
                        q=2*(v%2)+u%2
                        if (0,1,1,2)[q]!=ch:continue
                        f=(1-.5*abs(dx))*(1-.5*abs(dy)) if ch!=1 else (1.,.25,0.)[abs(dx)+abs(dy)]
                        self.out.weight[4*ch+p,-4+q,1+v//2,1+u//2]=f


class Exchange(nn.Module):
    """One query per site and latent channel. No frame indices or reference privilege."""
    def __init__(self,c,detail):
        super().__init__()
        self.score=nn.Conv2d(c,c,1)
        self.context=nn.Conv2d(c,c,3,padding=1)
        self.detail=detail
        if detail:
            self.compress=nn.Conv2d(c,c//2,1)
            self.expand=nn.Conv2d(c//2,c,1)
            self.correct=nn.Conv2d(c,c,1)
        with torch.no_grad():
            for layer in self.modules():
                if isinstance(layer,nn.Conv2d):layer.bias.zero_()
            nn.init.dirac_(self.context.weight)
            self.context.weight.mul_(.125)
            nn.init.dirac_(self.score.weight)
            self.score.weight.neg_()
            if detail:self.correct.weight.mul_(.125)

    def forward(self,x):
        # Avoid a quadratic frame-pair tensor or assuming that temporal neighbours are related.
        w=torch.sigmoid(self.score(x-x.mean(0,keepdim=True)))
        q=(w*x).mean(0,keepdim=True)/(w.mean(0,keepdim=True)+1.e-4)
        y=x+self.context(q)
        if self.detail:
            d=x-q
            residual=self.expand(F.relu(self.compress(d)))-d
            y=y+self.correct(residual)
        return y

class Equal20(nn.Module):
    def __init__(self):
        super().__init__()
        c=32
        body=PackedJDD(c)
        for name,module in body.named_children():
            if name!='out':setattr(self,name,module)
        self.d0[0]=nn.Conv2d(12,c,3,padding=1)
        self.updates=nn.ModuleList(Exchange(ch,i in (0,4)) for i,ch in enumerate((32,64,128,64,32)))
        self.gate=nn.Conv2d(128,128,1)
        self.score=nn.Conv2d(c,c,1)
        self.tail=nn.Sequential(nn.Conv2d(c,c,3,padding=1),nn.ReLU())
        self.out=nn.Conv2d(c+4,12,3,padding=1)
        with torch.no_grad():
            self.gate.bias.fill_(1)
            self.out.weight.copy_(body.out.weight[:12])
            self.out.bias.copy_(body.out.bias[:12])
            self.out.weight[:,:c].mul_(10)

    def forward(self,x):
        if x.ndim!=4 or x.shape[:2]!=(20,12) or x.shape[2]%4 or x.shape[3]%4:
            raise ValueError('one aligned burst [20,12,H/2,W/2] with packed sides divisible by four')
        f=self.updates
        a=f[0](self.d0(x))
        b=f[1](self.d1(a))
        c=f[2](self.d2(b))
        c=c*torch.sigmoid(self.gate(c))
        d=f[3](self.c1(torch.cat((self.u2(c),b),1)))
        e=self.c0[1](self.c0[0](torch.cat((self.u1(d),a),1)))
        e=self.c0[3](self.c0[2](f[4](e)))
        w=torch.sigmoid(self.score(e))
        merged=(w*e).mean(0,keepdim=True)/(w.mean(0,keepdim=True)+1.e-4)
        return self.out(torch.cat((self.tail(merged),x[:,:4].mean(0,keepdim=True)),1))

    def reconstruct(self,x,axes=()):
        rgb=dec(F.pixel_shuffle(self(x),2))
        return rgb.flip(axes) if axes else rgb


class PreNormExchange(nn.Module):
    def __init__(self, core):
        super().__init__()
        self.core = core
        self.norm = nn.LayerNorm(core.score.in_channels, eps=1e-5, elementwise_affine=True)

    def forward(self, x):
        f = self.core
        z = self.norm(x.movedim(1, -1)).movedim(-1, 1)
        w = torch.sigmoid(f.score(z - z.mean(0, keepdim=True)))
        q = (w*z).mean(0, keepdim=True)/(w.mean(0, keepdim=True) + 1e-4)
        y = x + f.context(q)
        if f.detail:
            d = z - q
            y = y + f.correct(f.expand(F.relu(f.compress(d))) - d)
        return y


class Equal20LN(Equal20):
    def __init__(self):
        super().__init__()
        self.updates = nn.ModuleList(PreNormExchange(f) for f in self.updates)


class Reconstruction(Equal20LN):
    @staticmethod
    def shortcut(x):
        keep=x[:,10:11]
        return (x[:,:4]*keep).mean(0,keepdim=True)/keep.mean(0,keepdim=True).clamp_min(.05)

    def forward(self,x):
        if x.ndim!=4 or x.shape[:2]!=(20,12) or x.shape[2]%4 or x.shape[3]%4:
            raise ValueError('expected one aligned burst [20,12,H/2,W/2]')
        f=self.updates
        a=f[0](self.d0(x))
        b=f[1](self.d1(a))
        c=f[2](self.d2(b))
        c=c*torch.sigmoid(self.gate(c))
        d=f[3](self.c1(torch.cat((self.u2(c),b),1)))
        e=self.c0[1](self.c0[0](torch.cat((self.u1(d),a),1)))
        e=self.c0[3](self.c0[2](f[4](e)))
        w=torch.sigmoid(self.score(e))
        merged=(w*e).mean(0,keepdim=True)/(w.mean(0,keepdim=True)+1.e-4)
        return self.out(torch.cat((self.tail(merged),self.shortcut(x)),1))


class Mobile(Graph):
    def __init__(self):
        super().__init__();self.macs=0
    def cv(self,x,op,act=False):
        n,h,w,c=self.shapes[x]
        a=op.weight.detach().numpy()
        b=op.bias.detach().numpy()
        step=op.stride[0]
        if step==2:
            # TFLite SAME for even spatial sizes pads a 3x3 at bottom/right.
            # Appending 1 row/column of zeros makes the top/left match PyTorch.
            assert a.shape[-2:]==(3,3) and op.padding==(1,1)
            a=np.pad(a,[(0,0),(0,0),(0,1),(0,1)])
        assert c==a.shape[1]
        self.macs+=n*(h//step)*(w//step)*a.size
        return self.op('CONV_2D',[x,self.const(a.transpose(0,2,3,1)),self.const(b)],(n,h//step,w//step,len(b)),'Conv2DOptions',
            Padding=tf.Padding.SAME,StrideH=step,StrideW=step,DilationHFactor=1,DilationWFactor=1,FusedActivationFunction=int(act))
    def pair(self,x,m):
        return self.cv(self.cv(x,m[0],True),m[2],True)
    def up(self,x,m):
        n,h,w,c=self.shapes[x]
        if isinstance(m,nn.ConvTranspose2d):
            a=m.weight.detach().numpy().transpose(2,3,1,0).reshape(-1,c)
            b=np.tile(m.bias.detach().numpy(),4)
        else:
            a=m[0].weight.detach().numpy().reshape(-1,4,c).transpose(1,0,2).reshape(-1,c)
            b=m[0].bias.detach().numpy().reshape(-1,4).T.reshape(-1)
        self.macs+=n*h*w*a.size
        x=self.op('CONV_2D',[x,self.const(a[:,None,None,:]),self.const(b)],(n,h,w,len(b)),'Conv2DOptions',Padding=tf.Padding.VALID,
                  StrideH=1,StrideW=1,DilationHFactor=1,DilationWFactor=1)
        return self.op('DEPTH_TO_SPACE',[x],(n,h*2,w*2,len(b)//4),'DepthToSpaceOptions',BlockSize=2)


class CrossGraph(Mobile):
    def mean(self,x):
        shape=(1,*self.shapes[x][1:])
        return self.op('MEAN',[x,self.const([0],True)],shape,'ReducerOptions',KeepDims=True)


class Export(CrossGraph):
    def avg(self,x,w):
        return self.binary('DIV',self.mean(self.binary('MUL',w,x)),
            self.binary('ADD',self.mean(w),self.const(.0001)))
    def stage(self,x,f):
        logits=self.cv(self.binary('SUB',x,self.mean(x)),f.score)
        q=self.avg(x,self.op('LOGISTIC',[logits]))
        y=self.binary('ADD',x,self.cv(q,f.context))
        if f.detail:
            d=self.binary('SUB',x,q)
            r=self.binary('SUB',self.cv(self.cv(d,f.compress,True),f.expand),d)
            y=self.binary('ADD',y,self.cv(r,f.correct))
        return y
    def forward(self,x,m):
        f=m.updates
        a=self.stage(self.pair(x,m.d0),f[0])
        b=self.stage(self.pair(a,m.d1),f[1])
        c=self.stage(self.pair(b,m.d2),f[2])
        c=self.binary('MUL',c,self.op('LOGISTIC',[self.cv(c,m.gate)]))
        d=self.stage(self.pair(self.concat(self.up(c,m.u2),b),m.c1),f[3])
        e=self.cv(self.concat(self.up(d,m.u1),a),m.c0[0],True)
        e=self.cv(self.stage(e,f[4]),m.c0[2],True)
        z=self.cv(self.avg(e,self.op('LOGISTIC',[self.cv(e,m.score)])),m.tail[0],True)
        return self.cv(self.concat(z,self.mean(self.slice(x,0,4))),m.out)


class LNGraph(Export):
    def norm(self, x, ln):
        shape = self.shapes[x][:3] + (1,)
        def channels(t):
            return self.op('MEAN', [t, self.const([3], True)], shape, 'ReducerOptions', KeepDims=True)
        def vec(p):
            return self.const(p.detach().numpy().reshape(1, 1, 1, -1))
        centered = self.binary('SUB', x, channels(x))
        var = channels(self.binary('MUL', centered, centered))
        inv = self.op('RSQRT', [self.binary('ADD', var, self.const(ln.eps))])
        z = self.binary('MUL', centered, inv)
        return self.binary('ADD', self.binary('MUL', z, vec(ln.weight)), vec(ln.bias))

    def stage(self, x, block):
        z = self.norm(x, block.norm)
        f = block.core
        logits = self.cv(self.binary('SUB', z, self.mean(z)), f.score)
        q = self.avg(z, self.op('LOGISTIC', [logits]))
        y = self.binary('ADD', x, self.cv(q, f.context))
        if f.detail:
            d = self.binary('SUB', z, q)
            r = self.binary('SUB', self.cv(self.cv(d, f.compress, True), f.expand), d)
            y = self.binary('ADD', y, self.cv(r, f.correct))
        return y


class Projected(LNGraph):
    method = 'proj'

    def norm(self, x, ln):
        c = self.shapes[x][-1]
        w, b = ln.weight.detach(), ln.bias.detach()
        avg = torch.full((1,c),1/c)
        def linear(a, matrix, bias=None):
            layer = nn.Conv2d(matrix.shape[1],matrix.shape[0],1)
            with torch.no_grad():
                layer.weight.copy_(matrix[:,:,None,None])
                layer.bias.zero_() if bias is None else layer.bias.copy_(bias)
            return self.cv(a,layer)
        if self.method == 'l2':
            # The last channel adds c*eps to the squared norm. Discard it after L2.
            aug = linear(x, torch.cat([torch.eye(c)-avg, torch.zeros_like(avg)]),
                         torch.tensor([0.]*c+[(c*ln.eps)**.5]))
            unit = self.op('L2_NORMALIZATION',[aug],None,'L2NormOptions')
            return linear(unit, torch.cat([torch.diag(w)*c**.5,torch.zeros(c,1)],1), b)
        centered = linear(x, torch.eye(c)-avg)
        if self.method == 'proj':
            var = linear(self.binary('MUL',centered,centered),avg,torch.tensor([ln.eps]))
        elif self.method == 'repeat':
            var = linear(self.binary('MUL',centered,centered),avg.repeat(c,1),torch.full((c,),ln.eps))
        else:
            raise ValueError(self.method)
        z = self.binary('MUL',centered,self.op('RSQRT',[var]))
        return self.binary('ADD',self.binary('MUL',z,self.const(w.numpy().reshape(1,1,1,c))),self.const(b.numpy().reshape(1,1,1,c)))


class Full(Projected):
 def mean(self,x):
    if getattr(self,'raw',-1)==x:
        self.raw=None
        k=super().slice(self.inp,10,1)
        den=self.op('MAXIMUM',[super().mean(k),self.const(.05)])
        return self.binary('DIV',super().mean(self.binary('MUL',x,k)),den)
    return super().mean(x)
 def slice(self,x,i,c):
    y=super().slice(x,i,c)
    if i==0 and c==4 and x==self.inp:self.raw=y
    return y


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('checkpoint', type=Path)
    parser.add_argument('destination', type=Path)
    args = parser.parse_args()
    z = torch.load(args.checkpoint, map_location='cpu', weights_only=True)
    m = Reconstruction().eval().requires_grad_(False)
    m.load_state_dict({k[4:]: v for k, v in z['model'].items() if k.startswith('jdd.')})
    g = Full()
    g.inp = x = g.tensor((20,328,328,12), name='night601750')
    y = g.forward(x, m)
    assert g.raw is None
    args.destination.parent.mkdir(parents=True, exist_ok=True)
    g.finish([x], [y], args.destination)


if __name__ == '__main__':
    main()
