"""Seeded generator-space search. Python integers serve as full cube bit vectors."""
import hashlib
import itertools
import json
import math
import random
from collections import Counter
from pathlib import Path
from functools import cache
from structural import bound, rows

SEED=7217030
rng=random.Random(SEED)
@cache
def lower(n):
    masks=[]
    for i in range(n):
        d=1<<i
        m=(1<<d)-1
        q=2*d
        while q<1<<n:
            m|=m<<q
            q*=2
        masks.append(m)
    return masks

def closure(n,gs,empty=True):
    f=1
    for g in sorted(set(gs),key=lambda x:(x.bit_count(),x)):
        im=f
        for i in bits(g):
            s=1<<i
            lo=im&lower(n)[i]
            im=(im^lo)|(lo<<s)
        f|=im
    return f if empty else f^1

def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b

def score(n,f):
    N=f.bit_count()
    e=0
    for i,m in enumerate(lower(n)):
        lo=f&m
        e+=lo.bit_count()-((lo<<(1<<i))&f).bit_count()
    return N,n*N-e

def uniform(n,k):
    return sum(1<<i for i in rng.sample(range(n),k))

def span(n,gs):
    x=0
    for g in gs:x|=g
    return x==(1<<n)-1

def projective(p):
    pts=[v for v in itertools.product(range(p),repeat=3) if next((a for a in v if a),0)==1]
    return [sum(1<<i for i,v in enumerate(pts) if sum(a*b for a,b in zip(v,line))%p==0) for line in pts]

def steiner(n):
    if n in (7,15):
        return sorted({(1<<(a-1))|(1<<(b-1))|(1<<((a^b)-1)) for a in range(1,n+1) for b in range(a+1,n+1)})
    if n==13: bases=[(0,1,4),(0,2,7)]
    elif n==19:bases=[(0,1,6),(0,2,10),(0,3,7)]
    elif n==9:
        return sorted({sum(1<<(((a+t*u)%3)*3+(b+t*v)%3) for t in range(3)) for a,b in itertools.product(range(3),repeat=2) for u,v in [(0,1),(1,0),(1,1),(1,2)]})
    else:return []
    return [sum(1<<((t+a)%n) for a in base) for base in bases for t in range(n)]

def rotate(n,g):
    return [((g<<i)|(g>>(n-i)))&((1<<n)-1) for i in range(n)]

stats={}
named=[]
eq78={}
def record(n,gs,f,kind,window=None,empty=True):
    N,C=score(n,f)
    j=n-N.bit_length()-1
    gap=C-bound(N)
    key=f'{n}/{j}/{kind}'
    d=stats.setdefault(key,dict(trials=0,violations=0,plain_bad=0,equal=0,full_support=0,interior=0,min_gap=None,min_positive=None))
    d['trials']+=1
    d['violations']+=gap<0
    # B dominates the ordinary S1 bound; use exact integer arithmetic if needed.
    d['plain_bad']+=gap<0 and (1<<C)<N**N
    d['equal']+=gap==0
    d['full_support']+=span(n,gs)
    d['interior']+=bool(N&(N-1))
    if gap>0 and (d['min_positive'] is None or gap<d['min_positive']):d['min_positive']=gap
    if d['min_gap'] is None or gap<d['min_gap']:
        d.update(min_gap=gap,best=dict(generators=sorted(gs),empty=empty,N=N,C=C))
    if gap==0 and n<=8 and span(n,gs):eq78.setdefault((n,f),[n,hex(f)])
    if kind.startswith('design'):named.append([kind,n,N,j,C,gap])
    return gap

def run(n):
    full=(1<<n)-1
    for k in range(1,min(6,n)):
        for t in range(10):
            g=[full^uniform(n,k) for _ in range(rng.randint(n//2,2*n))]
            for h,name in [(g,'co-uniform'),([full^x for x in g],'uniform')]:
                for empty in (True,False):record(n,h,closure(n,h,empty),name,empty=empty)
    for t in range(36):
        g=rotate(n,uniform(n,rng.randint(2,n-1)))
        if t%3==0:g+=rotate(n,uniform(n,rng.randint(2,n-1)))
        record(n,g,closure(n,g),'cyclic')
    for label,gs in [('STS',steiner(n)),('PG',projective({7:2,13:3}[n]) if n in (7,13) else [])]:
        if not gs:continue
        if label=='STS':
            pairs=Counter(p for g in gs for p in itertools.combinations(bits(g),2))
            assert len(pairs)==n*(n-1)//2 and set(pairs.values())=={1}
        for co in (0,1):
            g=[full^s if co else s for s in gs]
            record(n,g,closure(n,g),f'design-{label}-{co}')
    for j in (1,2,3):
        lo=1<<(n-j-2)
        d=n-j-2
        # Disjoint unary/pair generators and OR-decorated columns keep full support.
        groups=[1<<i for i in range(d)]
        for i in range(d,n):groups[(i-d)%d]|=1<<i
        base=set(groups)
        # Alternate product and non-product starts. Search only scores in the requested window.
        for rep in range(4):
            g=base.copy()
            if rep%2:
                g.update(uniform(n,2) for _ in range(2))
                if not lo<=closure(n,g).bit_count()<2*lo:g=base.copy()
            f=closure(n,g)
            cur=record(n,g,f,'anneal',j)
            steps=420 if n<=12 else 180 if n<=16 else 65
            for t in range(steps):
                h=g.copy()
                op=rng.randrange(5)
                if op in (0,1,2) and h:
                    a=rng.choice(sorted(h))
                    h.remove(a)
                    if op:h.add(a^(1<<rng.randrange(n)))
                else:
                    h.add(uniform(n,rng.choice([1,2,2,3,rng.randint(2,n)])))
                h.discard(0)
                if h==g or not span(n,h):continue
                q=closure(n,h)
                if not lo<=q.bit_count()<2*lo:continue
                gap=record(n,h,q,'anneal',j)
                temp=max(0.3,(1-t/steps)*lo*(0.13 if rep<2 else 0.035))
                if gap<=cur or rng.random()<math.exp((cur-gap)/temp):
                    g,f,cur=h,q,gap
        # Partial triangle products: add mixed generators and remove unary factors.
        for t in range(45):
            g=[3,5,6]+[1<<i for i in range(3,n)]
            for _ in range(j+1):
                a,b=rng.sample(range(len(g)),2)
                g[a]|=g[b]
                g.pop(b)
            if t%3: g+= [uniform(n,rng.randint(2,4)) for _ in range(t%4)]
            record(n,g,closure(n,g),'triangle')
    print('finished',n,flush=True)

if __name__=='__main__':
    for n in range(7,21):
        run(n)
        Path('sparse.json').write_text(json.dumps(dict(seed=SEED,stats=stats,designs=named,equality_78=list(eq78.values())),separators=(',',':'))+'\n')
