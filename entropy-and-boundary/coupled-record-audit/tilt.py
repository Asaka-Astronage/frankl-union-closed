"""Independent finite enumeration for one deleted bit, high mask 63.
Only uses Python standard library. Diagnostic parameters are not a physical cap.
"""
from math import exp,log,fsum,comb
from collections import defaultdict
from itertools import product
from records import h

def H(p): return -fsum(w*log(w) for w in p.values() if w>0)
def project(p,fn):
    d=defaultdict(float)
    for x,w in p.items(): d[fn(x)]+=w
    return d
def orlaw(p,q):
    z=defaultdict(float)
    for x,a in p.items():
        for y,b in q.items():z[x|y]+=a*b
    return z
def expect(p,f):return fsum(w*f(x) for x,w in p.items())
def rates(p,b,V):
    z=project(p,lambda x:x&(V^b))
    q={x: p.get(x,0)/v for x,v in z.items()}
    return (expect(z,q.get),expect(z,lambda x:h(q[x])),
            expect(z,lambda x:h(.91*q[x])/.91-h(q[x])+q[x]*log(.91))/expect(z,q.get))
def marked(k):
    s=sorted(range(32),key=lambda i:(i.bit_count(),i))
    return sorted(s[k+1:]+[i+32 for i in s[33-k:]]+[95]+[96+i for i in s[14:]])
def run(k,t,cap=.39,mode=1,inspect=None):
    F=marked(k);assert len(F)==49 and all(x|y in F for x,y in product(F,repeat=2))
    # Check bit 6 is allowed, and no forced nonmaximal column precedes it.
    inc=[{x for x in F if x>>i&1} for i in range(7)]
    assert all(not a<=b for i,a in enumerate(inc) for j,b in enumerate(inc) if i!=j and i!=6)
    f=lambda x:int(bool(x&64))*(1+mode*.5*(x&1))
    w={x:exp(t*f(x)) for x in F}
    p={x:a/fsum(w.values()) for x,a in w.items()}
    V=63
    v=lambda x:x&V
    m,e,psi=rates(p,64,127)
    R0=[rates(p,1<<i,127) for i in range(6)]
    assert e<=.295 or (e<=.35 and psi>.158 and min(l[1] for l in R0)>.295)
    pv=project(p,v)
    cond=lambda x:p[x]/pv[v(x)]
    lo=min(rates(pv,1<<i,V)[1] for i in range(6))
    assert all(e0>.35 or (e0>.295 and r<=.158) for m0,e0,r in [rates(pv,1<<i,V) for i in range(6)])
    peak=max(expect(p,lambda x:x>>i&1) for i in range(7))
    low=lambda u:p.get(u,0)/pv[u]
    mult=project({x:1 for x in F},v)
    a=.12875;s=1-cap;gamma=2*s-1;B=9.55+2*s*a/gamma-1;L=9.55*gamma
    theta=(.5-s*s)/(s*cap)-.014
    # common pair on each visible mask with optimal diagonal t_gate=.5
    # for all nondeterministic omission rates <=.5. Amplitude q in such cells.
    P=defaultdict(float)
    for mask in range(64):
        M=project(pv,lambda x:x&mask)
        prob=theta**mask.bit_count()*(1-theta)**(6-mask.bit_count())
        for x,u in pv.items():
            for y,w0 in pv.items():
                if (x^y)&mask:continue
                px=low(x);py=low(y)
                assert (px<=.50000001 or px==1) and (py<=.50000001 or py==1)
                z=x|y; mass=prob*u*w0/M[x&mask]
                a0=px*py+min(px,1-px)*min(py,1-py)
                P[z]+=mass*a0;P[z|64]+=mass*(1-a0)
    # full ordered pairs disintegrated on the ternary high counts plus exterior OR
    cells=defaultdict(lambda:defaultdict(float))
    for x,y in product(F,repeat=2):cells[x&y&V,(x|y)&V,(x|y)&64][x]+=p[x]*p[y]
    pk=defaultdict(float)
    for (i,j,_),c in cells.items():pk[i,j]+=fsum(c.values())
    def tc(p,coords):return sum(H(project(p,fn)) for fn in coords)-H(p)
    orient=2*tc(pv,[lambda x,i=i:x>>i&1 for i in range(6)])-tc(pk,[lambda z,i=i:((z[0]>>i)&1)+((z[1]>>i)&1) for i in range(6)])
    outs=[(B,orlaw(p,p)),(L,P)];held=0
    for j,b in [(2,.03),(3,.97)]:
        q=defaultdict(float); uk=defaultdict(lambda:defaultdict(float))
        for (both,either,_),c in cells.items():
            mass=fsum(c.values()); r={x:a/mass for x,a in c.items()}
            u=r
            for _ in range(j-1):u=orlaw(u,r)
            for x,val in u.items():
                q[x]+=val*mass;uk[both,either][v(x)]+=val*mass/pk[both,either]
        tail=fsum(pk[key]*tc(law,[lambda x,i=i:x>>i&1 for i in range(6)]) for key,law in uk.items())
        held+=b*(h(2**-j)/log(2)*orient-tail)
        outs.append((b,q))
    for b,q in outs:assert abs(sum(q.values())-1)<1e-11 and not any(y not in p and a>0 for y,a in q.items())
    if inspect:inspect(F,p,outs,held)
    def shift(g):return fsum(b*(expect({x:z for x,z in q.items() if z},g)-expect(p,g)) for b,q in outs)
    stock=shift(lambda x:t*f(x)); S=shift(lambda x:-log(pv[v(x)]))-held
    body=shift(lambda x:-log(cond(x)))+held
    res=shift(lambda x:log(cond(x)*mult[v(x)]))
    baseline=shift(lambda x:-log(mult[v(x)]))-held
    assert max(abs(body+S+stock),abs(S+stock-res-baseline))<1e-11
    return [m,e,psi,lo,peak,S,stock,res,body,S+stock]
if __name__=='__main__':
    print('k,t,m,e,psi,min survivor entropy,peak,S,stock,R,body,net,change at .390')
    for k in (4,10,11):
        ref=run(k,0)[-1]
        for t in (0,.0005,.002,.005):
            z=run(k,t);print(k,t,*['%.11f'%u for u in z],'%+.11f'%(z[-1]-ref))
            if k==11 and t==.0005:
                assert abs(z[7]-.00129409)<1e-8 and abs(z[-1]-ref-.00118979)<1e-8
    print('genuine rare cube on a fair old cube: fixed ε=1/129, all old incidences',65/129,'exact enable and fresh-bit entropy',h(1/129),h(1/258))
    for d in (128,512,1024):
        eps=1/129;b=.625;t=.2
        # d+7 old fair bits and d new fair bits in the appended branch.
        # conditional mean of exp(tf)-1 and tilted native f
        z=lambda k:max(k-b*d,0)
        u=[comb(d,k)/2**d for k in range(d+1)]
        extra=fsum(a*(exp(t*z(k))-1) for k,a in enumerate(u))
        norm=1+eps*extra
        native=eps*fsum(a*exp(t*z(k))*z(k) for k,a in enumerate(u))/norm
        B=9.55-1+2*.61*.12875/.22
        # All y have f>=0; g<=log(1+extra), all native g>=0.
        lower=B*t*eps**2*d*(.75-b)/norm**2-(B+9.55*.22+1)*(t*native+log(1+extra))
        # The untilted BASE high surprise change at the old top is negative.
        # The other visible words are singletons.
        M=d+7;top=eps+(1-eps)*2.**(-M)
        topG=2*eps-eps**2+(1-eps)**2*.75**M
        loss=B*(topG-top)*log(2**d+1)
        print('d, extra, native f, R lower, B-weighted baseline base loss',d,extra,native,lower,loss)
