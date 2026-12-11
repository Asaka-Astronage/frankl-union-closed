"""Enclose the actual copied-trace optimized gate and the S4 convex roof at eligible sites."""
from finite_exact import *
from scalar_checks import theta
import contextlib,io,sys
def gate_at(law,mode):
    def diag(x):
        if mode=='upper':return min(x,max(x*x,F(1,2)))
        if mode=='independent':return x*x
        t=mode
        return x*x+(F(1,2)-t*t)*min(x/t,(1-x)/(1-t))**2
    gs={x:h(I(diag(x))).root() for x,_ in law}
    def threshold(v):
        upper=sum((I(p)*gs[x] for x,p in law if x>=v),I(0))
        lower=sum((I(p)*gs[x] for x,p in law if x<v),I(0))
        mass=sum(p*x for x,p in law if x>=v)
        return upper.sq()+(lower.sq()/I(1-mass) if mass<1 else 0)
    return imax([threshold(x) for x,_ in law]+[threshold(2)])
@lru_cache(None)
def gates(law):
    upper=gate_at(law,'upper')
    ts={F(1,2),*(x for x,_ in law if x>=F(1,2) and x*x<=F(1,2))}
    lower=imax([gate_at(law,t) for t in ts]+[gate_at(law,'independent')])
    exact=all(x in (0,F(1,2),1) for x,_ in law)
    return I(lower.lo,upper.hi),exact
@lru_cache(None)
def endpoint_bound(x,y):
    if x in (0,1) or y in (0,1):return I(0),True
    hx,hy,hu=ent(x),ent(y),ent(x*y)
    psi=I(min(hx.lo,hu.lo),min(hx.hi,hu.hi))+I(min(hy.lo,hu.lo),min(hy.hi,hu.hi))-I(y)*hx-I(x)*hy
    if x==y==F(1,2):return psi,True
    if x*y>=F(1,2) and sum(I(z).root() for z in (x*(1-y),(1-x)*y,(1-x)*(1-y))).hi<=1:return psi,True
    return I(jp(x,y).lo,psi.hi),False
prices=defaultdict(list)
def test(Fm,n,V,order):
    prior=V
    for i in order:
        bit=1<<i;law=sig(Fm,prior,bit);m,e,ch,tier=measure(law)
        if m>=F('.61120') and tier in (1,2):
            low=m<F('.61230')
            pg=I(0);ge=True
            for mask in families.masks(V):
                prob=I(1)
                for v in range(n):
                    if V>>v&1:prob*=theta if mask>>v&1 else 1-theta
                for trace in {v&mask for v in Fm}:
                    sub=[v for v in Fm if v&mask==trace]
                    g,exact=gates(sig(sub,prior,bit))
                    pg+=prob*I(F(len(sub),len(Fm)))*g;ge &= exact
            di=2*I(m)*e-sum(I(p*r)*ent(x*y) for x,p in law for y,r in law)
            j=I(0);je=True
            for x,p in law:
                for y,r in law:
                    v,exact=endpoint_bound(x,y);j+=I(p*r)*v;je &=exact
            sigma=I('.12875')*(1-I('.2224'))/I('.2224')
            omega=F('.21576' if tier==1 else '.215668')
            slope=F('.00397453' if tier==1 else '.00480046')
            surplus=2*(I('9.55')+sigma+I('.12875'))*I(m-F('.6112'))*e+(I('2.12392')-I(slope))*pg-(I('9.55')+sigma)*di+I('.12875')*j
            key=(list(Fm),V,list(order),i)
            if low:
                stocks=[]
                for ep,c,d in [(F('.020'),F('.9342'),8),(F('.005'),F('.935'),8),(F('.034'),F('.933'),3),(F('.055'),F('.9328'),1)]:
                    z=c**3
                    bb=sum((1-(1-2*z)**(2*j))/(2*j*(2*j-1)) for j in range(1,d+1))/z
                    dd=sum(F(2,2*j-1) for j in range(1,d+1))
                    mid=sum(p*x for x,p in law if ep<x<=F('.925'))
                    eta=2*mid*sum(p*(1-x) for x,p in law if x<=ep)
                    xi=2*mid*sum(p*x for x,p in law if x<=ep)
                    stocks.append(max(F(0),(bb*eta**3/(1-m*m)**2-dd*xi)/8))
                stock=stocks[0] if tier==1 else max(stocks)
                surplus+=I(slope)*pg+I('.97')*I(stock)-I('.0000040593' if tier==1 else '.000012375161')
                omega*=max(1,(1-m)/(1-F('.61135' if tier==1 else '.61128')))
            prices['gate '+str(tier)].append((I(omega)*pg-di,ge,key))
            prices['site '+str(tier)].append((surplus,ge and je,key))
        prior|=bit
families.audit=test
with contextlib.redirect_stdout(io.StringIO()):families.main()
if sys.argv[1:]==['--marked']:
    prices.clear()
    pool=sorted(range(32),key=lambda x:(x.bit_count(),x))
    for d in (4,10,11):
        fam=sorted(set(pool[-(31-d):])|{32+i for i in pool[-(d-1):]}|{95}|{96+i for i in pool[-18:]})
        test(fam,7,63,[6])
for name,rows in sorted(prices.items()):
    best=min(t.hi for t,_,_ in rows)
    left=[(v,ex,k) for v,ex,k in rows if v.lo<=best]
    print(name,len(rows),'certified interval',min(t.lo for t,_,_ in rows),best,'possible winners',len(left))
    assert all(ex for _,ex,_ in left) and best-min(v.lo for v,_,_ in rows)<D("1e-36")
    for v,ex,k in left:print('exact formula',ex,v,k)
