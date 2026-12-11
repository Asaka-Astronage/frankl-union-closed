"""Re-enumerate local forecasts with integer counts; enclose every nonzero class minimum.
The called panel generator is the same as in families.py. No floating-point tests decide a class."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from pathlib import Path
import json
import families
from dint import I,D,h
def imax(xs):
    return I(max(v.lo for v in xs),max(v.hi for v in xs))
@lru_cache(None)
def jp(x,y):
    if x in (0,1) or y in (0,1):return I(0)
    rates=[x,y];q=[x*y,x*(1-y),(1-x)*y,(1-x)*(1-y)]
    choices=[]
    for i in range(2):
        c=[[],[],[]]
        for b,prob in zip(product(range(2),repeat=2),q):
            ref=rates[i] if b[i]==0 else 1-rates[i]
            ct=F(1) if b[1-i] else ref
            c[0].append(F(1));c[1].append(ct/(x*y if b==(0,0) else 1-x*y));c[2].append(ct/ref)
        choices.append(c)
    candidates=[]
    for i,j in product(range(3),repeat=2):
        rr=[a*b for a,b in zip(choices[0][i],choices[1][j])]
        price=max(sum(p*u/(a*b) for p,u,a,b in zip(q,rr,choices[0][k],choices[1][l])) for k in ([1,2] if i else [0]) for l in ([1,2] if j else [0]))
        candidates.append(sum(I(p)*I(r).log() for p,r in zip(q,rr))-I(price).log())
    return imax(candidates)
@lru_cache(None)
def ent(q):return h(I(q))
def sig(Fm,prior,bit):
    sizes=Counter(v&prior for v in Fm)
    lo=Counter(v&prior for v in Fm if v&bit==0)
    law=Counter()
    for v,n in sizes.items():law[F(lo[v],n)]+=F(n,len(Fm))
    return tuple(sorted(law.items()))
def measure(law):
    m=sum(p*x for x,p in law)
    e=sum(I(p)*ent(x) for x,p in law)
    ch=sum(I(p)*(ent(F(91,100)*x)/I('.91')-ent(x)+I(x)*I('.91').log()) for x,p in law)
    if e.hi<=D('.09'):tier=0
    elif e.hi<=D('.295'):tier=1
    elif e.hi<=D('.350') and ch.lo>(I('.158')*I(m)).hi:tier=2
    else:tier=3
    assert all(not e.lo<=k<=e.hi for k in map(D,['.09','.295','.350']))
    return m,e,ch,tier
rows=defaultdict(dict)
sites=Counter();witness={}
def register(Fm,n,V,order):
    prior=V
    for i in order:
        law=sig(Fm,prior,1<<i)
        witness.setdefault(law,(list(Fm),V,list(order),i))
        sites[law]+=1
        prior|=1<<i
def score(law):
    m,e,ch,tier=measure(law)
    if tier not in (1,2) or m<F('.6112'):return
    di=2*I(m)*e-sum(I(p*v)*ent(x*y) for x,p in law for y,v in law)
    gg={x:ent(x*x).root() for x,_ in law}
    def gate(t):
        above=sum((I(p)*gg[x] for x,p in law if x>=t),I(0))
        below=sum((I(p)*gg[x] for x,p in law if x<t),I(0))
        mass=sum(p*x for x,p in law if x>=t)
        return above.sq()+(below.sq()/I(1-mass) if mass<1 else 0)
    pay=imax([gate(x) for x in [*(x for x,_ in law),2]])
    ej=sum(I(p*v)*jp(x,y) for x,p in law for y,v in law)
    omega=F('.21576' if tier==1 else '.215668')
    floor=F('.61135' if tier==1 else '.61128')
    rows[f'D/P {tier}'][law]=I(omega*max(1,(1-m)/(1-floor)))*pay-di
    assert m>=F('.61230')
    sigma=I('.12875')*(1-I('.2224'))/I('.2224')
    value=2*(I('9.55')+sigma+I('.12875'))*I(m-F('.6112'))*e+I('2.12392')*pay-(I('9.55')+sigma)*di+I('.12875')*ej
    rows[f'site {tier}'][law]=value-I('.00397453' if tier==1 else '.00480046')*pay
if __name__=='__main__':
    families.audit=register
    from contextlib import redirect_stdout
    from io import StringIO
    with redirect_stdout(StringIO()): families.main()
    for law in sites:score(law)
    print('distinct laws',len(sites),'site reads',sum(sites.values()))
    for k,v in rows.items():
        ranked=sorted(v,key=lambda l:v[l].lo)
        law=ranked[0]
        assert len(ranked)==1 or v[law].hi<v[ranked[1]].lo
        print(k,'exact minimizing law',[(str(x),str(p)) for x,p in law],v[law], 'realization',witness[law])
    possible={F(i,j) for j in range(1,65) for i in range(1,j+1) if F('.61120')<=F(i,j)<F('.61230')}
    print('possible low means',possible)
    assert possible=={F(30,49)}
    print('complement entropy floor for 30/49',I(F(34,49))*I(2).log())
