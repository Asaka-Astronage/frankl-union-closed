"""Closed check for both B.22 Hermite supports and B.24 motion.
The floating scalar only selects a trial t, whose derivative is bounded in Decimal."""
from lower_check import *
from math import log,sqrt
from functools import lru_cache
def edge(q,l):
    p=q.sq();te=2*q*(1-q);v=2*q/(1+q);b=1/q-2
    z=[(p+aj*te,aj,w) for aj,w in arms]
    val=vcount(p,te)-l*te
    pp=sum(w*h1(t) for t,aj,w in z)-A*(1-v).log()
    slope=calslope(p,te)-l
    e1=pp+b*slope
    e2=-sum(w*(1+aj*b).sq()/(t*(1-t)) for t,aj,w in z)+A*(b+v).sq()/((1-p)*v*(1-v))-slope/(2*p*q)
    return val,e1,e2,slope
def direct_cal(q):
    td=2*s*q/(s+q)
    l=calslope(I(0),td)
    dead=vcount(I(0),td)-l*td
    e,e1,e2,_=edge(q,l)
    p=q.sq()
    v=(e-dead)/p;d=(e1-v)/p
    return l,dead,v,d,(e2-2*d)/p
def ld(q):
    td=2*s*q/(s+q)
    return (A/(td*(1-td))-sum(w*z/(td*(1-z*td)) for z,w in arms))*2*s.sq()/(s+q).sq()
def cal(q):
    mid=I((q.hi+q.lo)/2)
    l,dead,v,d,_=direct_cal(mid)
    _,_,_,D1,D2=direct_cal(q)
    td=2*s*q/(s+q);p=q.sq();te=2*q*(1-q);ellp=ld(q)
    gell=(td-te)/p
    dx=q-mid
    return l+dx*ellp,dead-dx*td*ellp,v+dx*(2*q*D1+gell*ellp),d+dx*(2*q*D2+(2-1/q-gell)*ellp/p)
def lower_phi(p,l):
    if p.lo==1:return I(0)
    u=p.root();ed=2*u*(1-u)
    if p.lo>0 and (calslope(p,ed)-l).lo>0:return vcount(p,ed)-l*ed
    v0=float(p.lo);vmin=2*sqrt(v0)/(1+sqrt(v0));vmax=1.;ell=float(l.lo);aa=float(A.lo)
    for _ in range(38):
        v=(vmin+vmax)/2
        g=sum(w*a*log((1-(v0+a*(1-v0)*v))/(v0+a*(1-v0)*v)) for a,w in [(.25,.03),(.125,.97)])-aa*log((1-v)/v)
        if g<ell:vmin=v
        else:vmax=v
    t=(1-p)*I(str((vmin+vmax)/2))
    val=vcount(p,t)-l*t
    grad=calslope(p,t)-l
    return I((val-grad.sq()*(1-p)/(8*(A-a))).lo,val.hi)
def cover(ent,start=0,stop=384):
    left,right=('.700','.800') if ent else ('.629','.700')
    count=cur=0;sign=100;der=100;motion=0
    def tile(l,r,n):
        return (I(l+(r-l)*i/n,l+(r-l)*(i+1)/n) for i in range(n))
    qstack=list(tile(D(left),D(right),384))[start:stop]
    while qstack:
        q=qstack.pop()
        p0=q.sq();l,dead,g0,g1=cal(q)
        cc=I('.25')+I('6.5')*(q-I('.629'));scale=I('.505')+I('2.25')*(q-I('.700'))
        d0=DD(p0);d1=Dprime(p0)
        here=((M+scale)/2-g1-scale*d1 if ent else M/2-g1-2*cc*p0).lo
        if here<=(D('5.82079') if ent else D('5.50886')):
            assert q.hi-q.lo>D('1e-10'),(here,q)
            qstack.extend(halve(q));continue
        sign=min(sign,here)
        if ent:
            tm=((s*(a0(p0)-k).root()).sq()-I('.09')*hinge).root()
            assert tm.lo>D('.35')
            # max F=ln(1+exp(-k)). e^.5>1+.5+.5^2/2+.5^3/6>1.645
            assert k.lo>D('.5') and (1+1/I('1.645')).log().hi<D('.49')
            td=2*s*q/(s+q)
            target=2*s*(1-s)
            err=max(abs((target-(1-s.sq())*td).hi),abs((target-(1-s.sq())).lo))
            motion=max(motion,(ld(q)*I(err)-2*L*s.sq()*q*a1(p0)).hi)
        def penalty(p):
            return scale*(DD(p)-d0-d1*(p-p0)) if ent else cc*(p-p0).sq()
        for p in tile(p0.lo-D('.055'),p0.hi+D('.055'),144 if ent else 36):
            e,e1,e2,t=edge(p.root(),l)
            assert t.lo>0
            v=(e-dead)/p
            lower=((e2-2*(e1-v)/p)/p+(scale*Dsecond(p) if ent else 2*cc)).lo
            if lower<=0: # dependency in the univariate entropy second derivative
                z=Dsecond(I(p.lo))
                lower=((e2-2*(e1-v)/p)/p+(scale*z if ent else 2*cc)).lo
            assert lower>0,(q,p,lower)
            der=min(der,lower);cur+=1
        lm=I((l.lo+l.hi)/2);eps=max(lm.lo-l.lo,l.hi-lm.hi)
        top=lower_phi(I(0),lm).hi
        stack=[I(0,p0.hi-D('.055')),I(p0.lo+D('.055'),1)]
        while stack:
            p=stack.pop()
            gr=(lower_phi(I(p.hi),lm)-I(top))/I(p.hi)-I(eps)
            slack=gr-(g0+g1*(p-p0)-penalty(p))
            if slack.lo>=0:count+=1
            else:
                if p.hi-p.lo < D('0.000001') and q.hi-q.lo>D('1e-9'):
                    qstack.extend(halve(q));break
                assert p.hi-p.lo>D('1e-12'),(q,p,slack)
                stack.extend(halve(p))
    assert sign>(D('5.82079') if ent else D('5.50886')) and motion<D(4)
    print(left,right,'direct cells',count,'curvature cells',cur,'curvature floor',der,'coefficient',sign,'motion bound',motion,flush=True)
if __name__=='__main__':
    import sys
    cover(bool(int(sys.argv[1])),*map(int,sys.argv[2:]))
