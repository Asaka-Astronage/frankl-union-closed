"""Exact checks for attack lemmas, split certificates, compressions and saved extremizers."""
from collections import Counter
from fractions import Fraction
from functools import reduce
from itertools import combinations
from operator import or_
from pathlib import Path
from math import comb,log2
import json,random
from audit_graph import B,close,cost
from hunt_pairs import score
rng=random.Random(714033)
def phi(g):
    if not g or 0 in g:return 0
    return B(len(g)+1)-B(len(g))-sum(x.bit_count()==1 for x in g)
def subparts(f,coords):
    t=sum(1<<i for i in coords)
    return {s:{x&~t for x in f if x&t==s} for s in range(t+1) if not s&~t}
def split(f,n,r,carry):
    best=None
    for ids in combinations(range(n),r):
        parts=subparts(f,ids)
        total=0
        for tag,g in parts.items():
            fixed=reduce(int.__and__,g) if g and carry else 0
            h={x^fixed for x in g}
            total+=len(g)*(tag.bit_count()+fixed.bit_count())+B(len(g))+(phi(h) if carry else 0)
            for i in ids:
                if tag>>i&1:total+=len(g&parts[tag^(1<<i)])
        value=total-B(len(f))
        if best is None or value>best:best=value
    return best
def entropy(weights):
    total=sum(weights)
    return sum(-v/total*log2(v/total) for v in weights if v)
def experiments():
    s1=json.loads(Path('sparse.json').read_text())
    p2=json.loads(Path('pairs.json').read_text())
    for dim,record in s1.items():
        n=int(dim)
        for w in record['minima'].values():
            f=close(w['generators'])
            heads={x|1<<i for x in f for i in range(n) if (x|1<<i) not in f}
            assert (len(f),len(heads),cost(f,n)-B(len(f)))==(w['N'],w['e'],w['slack'])
    for dim,record in p2.items():
        w=record['best'];f=close(w['generators']);n=int(dim)
        best=max(len(f)-4*sum((x&(1<<i|1<<j))==0 for x in f)-2*abs(sum((x>>i&1)-(x>>j&1) for x in f)) for i,j in combinations(range(n),2))
        assert len(f)==w['N'] and best==w['S']
    out={'split':{},'projection_counts':0,'p2_private_cases':0}
    for name,gens in [('triangle',[3,5,6]),('three_triangles',[3,5,6,24,40,48,192,320,384]),('rank3_sparse',s1['9']['minima']['nonprivate']['generators']),
                      ('bridged_triangles',[3,5,6,24,40,48,192,320,384,73])]:
        f=close(gens);n=max(gens).bit_length()
        out['split'][name]=dict(gens=gens,N=len(f),slack=cost(f,n)-B(len(f)),
              plain=[split(f,n,r,False) for r in (1,2)],carry=[split(f,n,r,True) for r in (1,2)])
    for rep in range(6000):
        n=rng.randrange(3,8);u=1<<n
        base=close(rng.sample(range(1,u),rng.randint(1,min(9,u-1))))
        D=rng.randrange(1,u)
        k={x&~D for x in base}
        h={x|D for x in k}
        a,b,c=len(base),len(k),len(base & h)
        f=base|{u|x for x in h}
        d=D.bit_count()
        assert a<=(1<<(d-1))*(b+c)
        assert cost(f,n+1)==cost(base,n)+cost(k,n)+(d+1)*b+c
        assert B(a+b)<=B(a)+B(b)+(d+1)*b+c
        out['projection_counts']+=1
        if 'compression' not in out or 'closure_loss' not in out:
            for i,j in combinations(range(n),2):
                p,q=1<<i,1<<j
                shifted={x^p^q if x&q and not x&p and x^p^q not in base else x for x in base}
                bad=next(((a,b) for a in sorted(shifted) for b in sorted(shifted) if (a|b) not in shifted),None)
                if bad and 'closure_loss' not in out:
                    out['closure_loss']=dict(n=n,f=sorted(base),i=i,j=j,shift=sorted(shifted),bad=bad)
                if not bad and cost(shifted,n)>cost(base,n) and 'compression' not in out:
                    out['compression']=dict(n=n,f=sorted(base),i=i,j=j,shift=sorted(shifted),C=[cost(base,n),cost(shifted,n)])
        if 'entropy_gain' not in out:
            for i in range(n):
                if reduce(int.__and__,base-{0}) or not any(x>>i&1 for x in base):continue
                weights={x:(1 if x>>i&1 else 3) for x in base}
                counts=Counter()
                for x,wx in weights.items():
                    for y,wy in weights.items():counts[x|y]+=wx*wy
                h1=entropy(weights.values());h2=entropy(counts.values())
                if h2>h1+.00001:
                    out['entropy_gain']=dict(n=n,f=sorted(base),pivot=i,input=h1,union=h2,output_counts=dict(counts));break
        if rep<1800:
            m=rng.randint(2,7);v=rng.randint(1,5)
            gs=[(1<<i)|(rng.getrandbits(v)<<m) for i in range(m)]
            special=rng.randint(1,(1<<v)-1)<<m
            gs.append(special);sup=reduce(or_,gs)
            if reduce(int.__and__,gs)==0 and sup==(1<<(m+v))-1:
                assert score(close(gs),m+v)[0]>=0
                out['p2_private_cases']+=1
    return out
if __name__=='__main__':print(json.dumps(experiments(),indent=1))
