"""Count-correction, rounding cost, and verified Gram factorization in B.12."""
from decimal import Decimal as D
import numpy as np
from scipy.optimize import brentq
from directed import I,root,Da,A,w,lam,hp
from scalar import slope
def sq(x):
    y=x*x
    return I(max(D(0),y.lo),y.hi)
def sqrt0(x):
    if x.hi==0:return I(0)
    return root(I(max(D(0),x.lo),x.hi))
class Forecast:
    def __init__(self,params):
        self.a,self.b,g,sig=map(I,params)
        u=I('.84');c=I('8.14');gc=2*Da
        d1=1/gc;d2=(sq(self.b)+sq(u))/c
        Df=(d1+d2+sqrt0(sq(d1-d2)+4*sq(u)/(c*gc)))/2
        self.alpha=I(int((sig*(1-g)/Df*(2**104)).lo))/(2**104)
        self.beta=self.alpha/g
        self.pc=sq((1-self.a)/self.b)
    def extra_loss(self,x,z):
        a,b,pc=self.a,self.b,self.pc
        lo,hi=x.lo,z.hi
        width=z-x
        d1=sq(sqrt0(z)-sqrt0(x))/(4*(sqrt0(z)+sqrt0(x)))
        d2=3*sq(width)/(32*sqrt0(x)) if lo>0 else z*sqrt0(z)
        d3=sq(width)/4
        fee=2*b*(2*a/3)*sqrt0(a/3)*d1+2*b*d2+sq(b)/4*d3
        yl=max(pc.lo, (pc/z).lo)
        yh=min(D(1),(pc/x).hi) if lo>0 else D(1)
        if yl<=yh:
            center=(1+pc)/2
            # Bound the maximum of a concave quadratic by endpoint/vertex projection.
            yy=I(max(yl,min(yh,center.lo)),max(yl,min(yh,center.hi)))
            jump=sq(b)*(yy-pc)*(1-yy)/(1-a)
            fee+=I(max(D(0),jump.hi))*width/4
        return 2*(self.alpha*37*sq(width)/8+self.beta*fee)
    def entry(self,x,y,p,exact):
        from final_row import hh
        from directed import poly
        if p.lo==p.hi==1:return I(0) if exact else poly(p)
        u=1-p;t=x+y-2*p
        pe=sqrt0(p);edge=2*pe/(1+pe)
        def G(v):return sum(wj*a*hp(p+a*u*v) for wj,a in w)-A*hp(v)-lam
        if p.lo>0 and G(edge).lo>0:opt=edge
        else:
            pt=float((p.lo+p.hi)/2)
            proposal=I(str(brentq(lambda v:slope(pt,v)-float(lam.lo),1e-12,1-1e-12)))
            distance=G(proposal)/(4*Da)
            raw=proposal+I(min(D(0),-distance.hi),max(D(0),-distance.lo))
            opt=I(max(edge.lo,raw.lo),max(edge.hi,raw.hi))
        f=self.a+self.b*pe;f=I(min(D(1),f.lo),min(D(1),f.hi))
        correction=u*(self.alpha*sq(t/u-opt)-self.beta*sq(t/u-f))
        if not exact:return poly(p)+correction
        return sum(wj*hh(p+a*u*opt) for wj,a in w)-u*(A*hh(opt)+lam*opt)+correction
def spectral(energy,grid,m):
    from final_row import V,v,varray
    def matmul(x,y):
        out=v(0)
        for i in range(x.l.shape[1]):
            out=out+x[:,i,None]*y[None,i,:]
        return out
    def transpose(x):return V(x.l.T,x.u.T)
    def exact64(x):return V(x,x)
    n=len(grid);center=[x-I('.5') for x in grid];length=sum(sq(z) for z in center)
    entries=[I(int(i==j))-I(1)/n-center[i]*center[j]/length for i in range(n) for j in range(n)]
    elems=varray(entries);P=V(elems.l.reshape(n,n),elems.u.reshape(n,n))
    PKP=matmul(matmul(P,energy),P)
    mid=(PKP.l+PKP.u)/2
    val,vec=np.linalg.eigh((mid+mid.T)/2)
    def gram(mask):
        factor=exact64(vec[:,mask]*np.sqrt(abs(val[mask])))
        return matmul(factor,transpose(factor))
    neg=gram(val<0);pos=gram(val>=0)
    residual=PKP+neg-pos
    rho=max(np.max(abs(residual.l)),np.max(abs(residual.u)))
    vm=varray([I(1)/n+(m-I('.5'))*z/length for z in center])
    anchor=np.zeros((n,1))
    for target,wt in [(0.08,.17),(.30,.32),(.98,.51)]:
        anchor[np.argmin([abs(float(x.lo)-target) for x in grid])]=wt
    a=exact64(anchor);vcol=vm[:,None]
    linear=matmul(energy,vcol);panchor=matmul(pos,a)
    ct=-matmul(transpose(vcol),linear)[0,0]-matmul(transpose(a),panchor)[0,0]-rho
    print('directed max Gram residual',rho,flush=True)
    return -neg,2*(linear+panchor)[:,0],ct
