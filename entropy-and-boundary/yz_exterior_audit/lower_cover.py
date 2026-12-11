"""Independent closed cover of B.45. Monotonicity of a repeated divided difference
avoids subtracting nearby interval evaluations. Use positive coefficient power
series to bound the squared feature norm when direct evaluation loses precision."""
from lower_check import *
from baseline import reserve
from hermite_check import cal as hermite_cal
from functools import lru_cache
@lru_cache(maxsize=50000)
def diffat(x0,q0):
    x,q=I(x0),I(q0)
    if abs(x0-q0)<D('1e-8'):
        return a2(I(min(x0,q0),max(x0,q0)))/2
    return (a0(x)-a0(q)-(x-q)*a1(q))/(x-q).sq()
def d2(x,q):
    # A0'''=-2/x^3-D'''(x)<0. Hermite-Genocchi representation.
    return I(diffat(x.hi,q.hi).lo,diffat(x.lo,q.lo).hi)
def centered(x,c):
    q,p=c.q,c.p
    dx=x-q;xx=x.sq()
    ax=d2(x,q);ap=d2(q*x,p);ac=d2(xx,p)
    root=(a0(xx)-k).root()
    if (hinge-2*(s*c.tau-c.tm)*root).lo<=0:return I(-1)
    az=ax/a1(q)
    R2=(1/x+az)/p
    if R2.lo<=0:return I(-1)
    # Both extensions dominate the smaller square-root arm in this region.
    da=(x+q)*a1(p)+(x+q).sq()*dx*ac
    S2=a1(p)+(x+q).sq()*ac-(da/(root+c.tau)).sq()
    U2=2*p*(M*ap-c.c)+L*S2-c.rho*ax
    # Optional upper-arm correction. The other arm cannot win for x>.18
    # after the larger crossing (B.20(b)).
    if x.lo>D('.18') and h1(I(xx.lo)).hi<k.lo and (x*root-s*c.tau).hi<0 and dx.sq().lo>0:
        U2+=L*(x*root-s*c.tau).sq()/(s*x*dx.sq())
    v=I(0);poly=I(0);qp=I(1)
    nmax=26 if max(q.hi,x.hi)<D('.8') else 105
    for n in range(1,nmax):
        w=M/(n*(n+1))
        if n==1:w-=c.lin
        if n==2:w+=c.c
        v+=w*(poly-n*qp*az).sq()
        poly=x*poly+n*qp;qp*=q
    m=I(max(q.hi,x.hi));t=m.sq()
    power=I(1)
    for _ in range(nmax-2):power*=t
    # D_n <= n(n-1) max(x,q)^(n-2)/2. Split the square before summing the tail.
    tail=M*nmax**2*power*(1+t)/(2*(1-t).sq()*(1-t))+2*M*az.sq()*qp.sq()/(1-p)
    return I('.000075')+dx.sq()*(U2-c.w*(v+tail)/R2+I('.000010')*R2)
@lru_cache(maxsize=30000)
def calibration(l,r):
    q=I(l,r);v=Cal(q)
    _,_,_,g=hermite_cal(q)
    v.lin=g+2*v.c*v.p
    v.rho=2*q*((M+L)*a1(v.p)+g)/a1(q)
    return v
def verify(start=0,stop=32):
    goals=D('.000000047323')
    pending=[]
    for j in range(start,stop):
        l=D('.629')+D('.071')*j/32;r=D('.629')+D('.071')*(j+1)/32
        cuts=[D(2)**i for i in range(-28,-1)]+[D('.35'),D('.5'),l-D('.012'),r+D('.012'),D('.75'),D('.85'),D('.9'),D(1)]
        cuts=sorted(set(cuts))
        for x,y in zip(cuts,cuts[1:]):pending.append((I(x,y),I(l,r)))
    count=0;modes=Counter();least=1
    while pending:
        x,q=pending.pop()
        if (x-q).lo>=D('-.012') and (x-q).hi<=D('.012'):continue
        cal=calibration(q.lo,q.hi)
        v=I(-100)
        if x.lo>=D('.36') and x.hi<=D('.9') and (a0(x.sq())-k).lo>0:
            v=centered(x,cal);mode='centered'
        v+=reserve(q.lo,q.hi)-I('.000075') if v.lo>-1 else I(0)
        if v.lo<=goals:
            v=cal.compact(x);mode='direct'
            if v.lo>-90:v+=reserve(q.lo,q.hi)-I('.000075')
        if v.lo>goals:
            count+=1;least=min(least,v.lo);modes[mode]+=1
            if count%50000==0:print('accepted',count,'q',q.lo,'x',x.lo,flush=True)
            continue
        assert max(x.hi-x.lo,q.hi-q.lo)>D('1e-12'),(x,q,v)
        if x.hi-x.lo>3*(q.hi-q.lo)*x.lo:pending.extend((v,q) for v in halve(x))
        else:pending.extend((x,v) for v in halve(q))
    print('B.45 compact closed leaves',count,dict(modes),'floor',least)
if __name__=='__main__':
    from collections import Counter
    import sys
    verify(*map(int,sys.argv[1:]))
