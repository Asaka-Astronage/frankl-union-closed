"""Independent closed-interval checks. Decimal elementary results expanded on both sides."""
from decimal import Decimal as Dec, getcontext
from functools import lru_cache
from math import sqrt
from scipy.optimize import brentq
from scalar import slope as trial_slope

getcontext().prec=46
def num(x): return x if isinstance(x,Dec) else Dec(str(x))
class I:
    def __init__(self,a,b=None):
        self.lo=num(a);self.hi=self.lo if b is None else num(b)
        assert self.lo<=self.hi
    def __add__(a,b):
        b=box(b);return wide(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-box(b)
    def __rsub__(a,b):return box(b)+-a
    def __mul__(a,b):
        b=box(b);p=[x*y for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return wide(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=box(b);assert b.lo>0 or b.hi<0
        return a*wide(1/b.hi,1/b.lo)
    def __rtruediv__(a,b):return box(b)/a
    def __repr__(a):return f'[{a.lo:.15g}, {a.hi:.15g}]'
def box(x): return x if isinstance(x,I) else I(x)
def wide(a,b):return I(a.next_minus(),b.next_plus())
def ln(x):
    x=box(x); assert x.lo>0
    return wide(x.lo.ln(),x.hi.ln())
def root(x):return wide(x.lo.sqrt(),x.hi.sqrt())
def power(x,n):
    if n==0:return I(1)
    if n==1:return x
    y=power(x,n//2)
    return y*y*x if n%2 else y*y
@lru_cache(maxsize=20000)
def hpnt(x):
    if x==0 or x==1:return I(0)
    v=I(x)
    return -v*ln(v)-(1-v)*ln(1-v)
def h(x):
    x=box(x);assert 0<=x.lo<=x.hi<=1,x
    a,b=hpnt(x.lo),hpnt(x.hi)
    return I(min(a.lo,b.lo),ln2.hi if x.lo<=Dec('.5')<=x.hi else max(a.hi,b.hi))
def hp(x):return ln((1-x)/x)
ln2=ln(2)
s=I('.61120');T=I('9.55');gamma=2*s-1;L=T*gamma
w=[(I('.03'),I('.25')),(I('.97'),I('.125'))]
theta=(I('.5')-s*s)/(s-s*s)-I('.014');r=1-theta
A=sum(wj*h(a) for wj,a in w)/ln2
abar=I('.12875');nu=(1-(1-abar)*(1+gamma))/gamma;B=T+nu
M=B-A;Da=A-abar;delta=I('.00145')
d0=h(s*s)-h(s)
fs=sum(wj*h(s*s+2*a*s*(1-s)) for wj,a in w)-h(s)
k=hp(s*s)-hp(theta*s+r*s*s)
C0=fs+nu*d0+T*(d0+gamma*(h(theta*s+r*s*s)-h(s)))
lam=I(int(Dec('.745')*2**104))/2**104

# Dual arithmetic in q for a first order mean-value enclosure of (B.42).
class Jet:
    def __init__(self,v,d=0):self.v,self.d=box(v),box(d)
    def __add__(a,b):
        b=jet(b);return Jet(a.v+b.v,a.d+b.d)
    __radd__=__add__
    def __neg__(a):return Jet(-a.v,-a.d)
    def __sub__(a,b):return a+-jet(b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        b=jet(b);return Jet(a.v*b.v,a.d*b.v+a.v*b.d)
    __rmul__=__mul__
    def __truediv__(a,b):
        b=jet(b);return Jet(a.v/b.v,(a.d*b.v-a.v*b.d)/(b.v*b.v))
    def __rtruediv__(a,b):return jet(b)/a
def jet(x):return x if isinstance(x,Jet) else Jet(x)
def hj(x):return Jet(h(x.v),hp(x.v)*x.d)
def S2(q,m=None):
    if m is None:m=Jet(s)
    b=(m/q)*(m/q); u=b*hj(q*q); e=m*hj(q)/q
    t0=2*m*q/(m+q);te=2*q*(1-q)
    alpha=(1-m*m)*hj(2*m/(1+m))-b*(1-q*q)*hj(2*q/(1+q))-(1-b)*hj(t0)
    out=(u-e-d0)*(B+L)+(hj(m)-e)*(1-2*A)+(hj(m*m)-u+alpha)*A+delta
    for wj,a in w:
        out+=(b*hj(q*q+te*a)+(1-b)*hj(t0*a)-hj(m)-h(s*s+2*a*s*(1-s))+h(s))*wj
    if m.d.lo!=0 or m.d.hi!=0 or m.v.lo!=s.lo or m.v.hi!=s.hi:
        out+=(hj(m*theta+m*m*r)-hj(m)*theta-hj(m*m)*r-(h(s*theta+s*s*r)-h(s)*theta-h(s*s)*r))*L
    return out

# Upper-support calculation of pp. 82-83, with a fresh subdivision.
coeffs=dict(zip([2,3,4,5,6,7,8,9,10,11,12,14,18,24,32,48,64],
    map(I,'-3.0286009069 1.5241761985 .7620875992 -.3006207733 -1.4477462641 .2177385998 .1633036998 .1270137665 .1016108132 .0831359381 .0692797817 .0502465999 -.0884463871 -.0973559132 .0092178137 .0040526628 .0022671208'.split())))
c=I('.4389971740')
def poly(p):
    z=1-p
    pd=p+(z*ln(z) if p.lo<1 else 0)
    return I('-.5568188705')-I('.000065')+I('2.8444306950')*p-c*pd+sum(v*power(p,n) for n,v in coeffs.items())
@lru_cache(maxsize=None)
def gap(pt):
    p=I(pt)
    if pt==1:return -poly(p)
    if pt==0:edge=I(0)
    else:edge=2*root(p)/(1+root(p))
    def grad(v):return sum(wj*a*hp(p+a*(1-p)*v) for wj,a in w)-A*hp(v)-lam
    def W(v):return sum(wj*h(p+a*(1-p)*v) for wj,a in w)-(1-p)*(A*h(v)+lam*v)
    if pt!=0 and grad(edge).lo>0:
        lower=W(edge)
    else:
        z=brentq(lambda x:trial_slope(float(pt),x)-float(lam.lo),1e-12,1-1e-12)
        v=I(str(z));g=grad(v)
        # inf on the full interval is a lower bound on the constrained minimum.
        lower=W(v)-(1-p)*g*g/(8*Da)
    return lower-poly(p)
def subdivide(lo,hi,cb,target):
    stack=[(Dec(lo),Dec(hi))]
    floor=Dec('Infinity'); count=0; worst=None
    while stack:
        left,right=stack.pop()
        bound=cb(left,right)
        if bound.lo>Dec(target):
            count+=1
            if bound.lo<floor:floor,worst=bound.lo,(left,right)
        else:
            mid=(left+right)/2
            assert right-left>Dec('1e-14'),(left,right,bound)
            stack.extend([(left,mid),(mid,right)])
    return count,floor,worst
def base_box(left,right):
    mid=(left+right)/2
    return S2(Jet(mid)).v+S2(Jet(I(left,right),1)).d*(I(left,right)-mid)
def poly_box(left,right):
    p=I(left,right);wbox=I(right)-left
    second=sum(n*(n-1)*coef*power(p,n-2) for n,coef in coeffs.items())
    extra=I(0)
    if right==1:extra=c*wbox/2
    else:second-=c/(1-p)
    loss=I(max(Dec(0),-second.lo))*wbox*wbox/8+extra
    return I(min(gap(left).lo,gap(right).lo))-loss
def run():
    print('Appendix A.2')
    def ed(u):
        u=I(u)
        return Da*ln(u/(1-u))+A*ln2+sum(wj*a*ln((1+(1-2*a)*u)/(2*a+(1-2*a)*u)) for wj,a in w)
    u=I('.55')
    vals=[s*h('.82')-I('.350')*I('.82'),s*h(I('.82')*I('.82'))-I('.82')*h('.82'),
          I('.640')*h('.844')/I('.844'),h('.08676'),C0-theta*I('.000072')-r*delta,
          -ln('.3888'),A,A*ln2+abar*ln(4),ed('.55'),ed('.70'),
          -(1-3*u/4)*ln(1-u)-ln(1+u),I('.75')*ln(1-u)+(1-3*u/4)/(1-u)-1/(1+u)]
    edges=[('.001','.003'),('.000020','.000021'),('.3283','.3284'),('.2949','.295'),('.0000364','.0000365'),('.940','.945'),('.551','.552'),('.55','.58'),('.55','.58'),('.80','.86'),('.030','.032'),('.060','.063')]
    for i,(v,(a,b)) in enumerate(zip(vals,edges),1):
        print(i,v)
        assert Dec(a)<v.lo<=v.hi<Dec(b)
    print('B.21(c) baseline: leaves, lower endpoint, weakest box',subdivide('.629','.800',base_box,'.000030894641'))
    assert all(coef.hi<((M+c)/(n*(n-1))).lo for n,coef in coeffs.items())
    print('B.11 polynomial support: leaves, lower endpoint, weakest box',subdivide('0','1',poly_box,'.000018849872'))
if __name__=='__main__':run()
