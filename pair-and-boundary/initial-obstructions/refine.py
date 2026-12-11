"""Restrict S1 searches to sparse, twin-free, non-dyadic sizes. Warm-start projection searches."""
import gzip
import json
import math
import random
from fractions import Fraction as Q

import hunt
from probes import projection
from split import budget


def score(f,n,key):
    N=len(f)
    if key=='sharp' and (4*N>=1<<n or not N&(N-1)):
        return None
    cols,edges=hunt.columns(sorted(f),n)
    if len(set(cols))!=n:
        return None
    d=[a.bit_count() for a in cols]
    if key=='sharp':
        return Q(sum(d)+sum(e.bit_count() for e in edges)-budget(N),N)
    return Q(max(d),N)-min(Q(max(d[j]-(edges[i]&cols[j]).bit_count() for j in range(n) if i!=j),
                               N-edges[i].bit_count()) for i in range(n))


def search(rng):
    data={}
    for n in range(6,15):
        for k in (['sharp','C6'] if n<=12 else ['sharp']):
            full=(1<<n)-1
            best=None
            passes=eligible=0
            pool=[]
            def evaluate(g,e):
                nonlocal best,passes,eligible
                f=hunt.closure(g,e)
                v=score(f,n,k)
                passes+=1
                if v is not None:
                    eligible+=1
                    if best is None or v<Q(best['margin']):
                        best=dict(margin=str(v),N=len(f),empty=e,gens=hunt.basis(f,g))
                return v
            for a in range(450):
                g=set(hunt.generators(rng,n,a%7))|{full}
                e=bool(rng.randrange(2))
                v=evaluate(g,e)
                if v is not None: pool.append((v,a,g,e))
            for _,_,g,e in sorted(pool,key=lambda x:x[:2])[:4]:
                v=score(hunt.closure(g,e),n,k)
                for step in range(90):
                    h=set(g)
                    f0=e
                    if rng.random()<0.14: f0=not e
                    elif rng.random()<0.5 and len(h)>1:
                        h.remove(rng.choice(sorted(h-{full})))
                    else:
                        h.add(rng.randint(1,full))
                    z=evaluate(h,f0)
                    if z is not None and (z<=v or rng.random()<math.exp(float(v-z)/(0.015*(1-step/90)+0.001))):
                        g,e,v=h,f0,z
            data[f'{n}:{k}']=dict(proposals=passes,eligible=eligible,best=best)
    return data


def main():
    data=search(random.Random(4403851))
    source=hunt.OUT.parent/'yang-zhang/cap-equal-s005.json.gz'
    model=json.load(gzip.open(source))
    p=Q(model['p'])
    s=1-p
    r=Q(model['middle_live'])
    a=Q(model['ambiguous'])
    two={Q(0):1-s/r,r:s/r}
    three={Q(0):p-a/2,Q(1,2):a,Q(1):s-a/2}
    for law in (two,three):
        assert sum(law.values())==1 and sum(q*w for q,w in law.items())==s
    modeltest=dict(p=str(p),middle={str(k):str(v) for k,v in two.items()},low={str(k):str(v) for k,v in three.items()},
                   C1_generator=str(2*p-1),C1_hidden_single=str(-p),weighted=str(Q(1,4)-s*s))
    # Witness every proposed integer optimum up to N=257 with a full lower cube and an upper upset.
    for N in range(1,258):
        b=N.bit_length()-1
        f=set(range(1<<b))|set(range((1<<(b+1))-(N-(1<<b)),1<<(b+1)))
        cost=sum(a.bit_count()+sum(a>>i&1==0 and a|(1<<i) in f for i in range(b+1)) for a in f)
        assert cost==budget(N)
    # Check the partial weighted P2 lemma, with each eligible maximal point as pivot.
    pivots=0
    for n in range(2,5):
        for f in hunt.exhaustive(n):
            if not f: continue
            d=[sum(a>>i&1 for a in f) for i in range(n)]
            for x in range(n):
                if d[x]!=max(d): continue
                for b in f:
                    if b>>x&1 or not 1<=b.bit_count()<=2: continue
                    assert any(4*sum(not (a&((1<<x)|(1<<y))) for a in f)+2*(d[x]-d[y])<=len(f)
                               for y in range(n) if b>>y&1)
                    pivots+=1
    out=dict(refined=data,model=modeltest,attainment_sizes=257,weighted_pivot_member_checks=pivots)
    (hunt.OUT/'refine.json').write_text(json.dumps(out,indent=1)+'\n')

if __name__=='__main__': main()
