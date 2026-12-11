"""Count isomorphism classes in the dense-core/twin construction by Burnside."""
from collections import Counter
from functools import cache
from itertools import permutations
from math import comb,factorial
from pathlib import Path
import json

def cycle_type(p):
    seen=set()
    cycles=[]
    for x in range(len(p)):
        if x not in seen:
            k=0
            while x not in seen:
                seen.add(x);x=p[x];k+=1
            cycles.append(k)
    return tuple(sorted(cycles))

@cache
def fixed_downsets(typ):
    v=sum(typ)
    perm=[]
    for size in typ:
        i=len(perm)
        perm.extend([*range(i+1,i+size),i])
    act=[sum(1<<perm[i] for i in range(v) if x>>i&1) for x in range(1<<v)]
    orbits=[]
    remaining=set(range(1<<v))
    while remaining:
        x=min(remaining)
        orbit=[]
        while x in remaining:
            remaining.remove(x);orbit.append(x);x=act[x]
        orbits.append(orbit)
    neighbors=[]
    for a in orbits:
        x=a[0]
        neighbors.append(sum(1<<j for j,b in enumerate(orbits)
                             if any(x&y in (x,y) for y in b)))
    @cache
    def independent(mask):
        if not mask:return 1
        verts=[i for i in range(len(orbits)) if mask>>i&1]
        p=max(verts,key=lambda i:(neighbors[i]&mask).bit_count())
        if (neighbors[p]&mask).bit_count()==1:return 1<<len(verts)
        return independent(mask^(1<<p))+independent(mask&~neighbors[p])
    return independent((1<<len(orbits))-1)-1 # exclude the empty downset

@cache
def multisets(s,v):
    if v<0:return 0
    if s==1:
        # Stephen--Yusun, R(v), including both constant Boolean functions.
        return [2,3,5,10,30,210,16353,490013148][v]-1
    types=Counter(cycle_type(p) for p in permutations(range(v)))
    total=0
    for typ,mult in types.items():
        perm=[]
        for size in typ:
            i=len(perm);perm.extend([*range(i+1,i+size),i])
        power=list(range(v))
        cycles=[0]*(s+1)
        poly=[1]+[0]*s
        for k in range(1,s+1):
            power=[perm[i] for i in power]
            c=fixed_downsets(cycle_type(power))-sum(d*cycles[d] for d in range(1,k) if k%d==0)
            assert c%k==0
            cycles[k]=c//k
            old=poly[:]
            if cycles[k]:
                for t in range(1,s//k+1):
                    h=comb(cycles[k]+t-1,t)
                    for u in range(s-k*t+1):poly[u+k*t]+=old[u]*h
        total+=mult*poly[s]
    assert total%factorial(v)==0
    return total//factorial(v)

def count(n):
    total=Counter()
    for s in range(n+1):
        for v in range(n-s+1):
            if s==0:
                count=int(v==0)
            elif v==0 and s in (1,2):
                continue # absent coordinate or the twin pair already counted by a free bit
            else:count=multisets(s,v)-multisets(s,v-1)
            for f in range(n-s-v+1):
                for p in range(f+1):
                    for h in range(1+int(s==1)):
                        if s+v+f+p+h!=n:continue
                        # A single duplication of a coordinate of a full cube yields density 1/2.
                        dense=(p+h==0 or s==0 and p+h==1)
                        total['dense' if dense else 'sparse']+=count
    return dict(total,total=sum(total.values()))
if __name__=='__main__':
    out={n:count(n) for n in range(9)}
    for n in range(1,9):
        assert out[n]['dense']==sum(multisets(s,n-s) for s in range(1,n+1))
    print(out)
    assert [out[n]['total'] for n in range(2,7)]==[3,9,30,135,1660]
    Path('equality_orbits.json').write_text(json.dumps(out,indent=2)+'\n')
