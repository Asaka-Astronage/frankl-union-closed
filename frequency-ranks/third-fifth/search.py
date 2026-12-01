"""Deterministic local search, allowing both generators to be added and rows to be deleted."""
import json
from fractions import Fraction
from itertools import combinations
from random import Random

def inspect(rows,n):
    assert len(rows)==len(set(rows))
    assert all((x|y) in rows for x in rows for y in rows)
    columns=[frozenset(x for x in rows if x>>j&1) for j in range(n)]
    assert all(columns) and len(set(columns))==n
    return sorted(map(len,columns),reverse=True)

def seeds(n,k):
    h=k-1; b=n-h; H=(1<<h)-1
    for t in range(1,b+1):
        for cut in sorted({1,max(t-1,1),t}):
            for extra in range(3):
                layers=[s for s in range(1,1<<t) if s.bit_count()>=cut]
                rows=set(range(H+1))|{H|(s<<h) for s in layers}
                for i in range(b-t):
                    rows.add((1<<(h+t+i+1))-1)
                if extra:
                    for i in range(t):
                        if (1<<i) in layers:
                            # The arm may omit one dedicated head. Optionally two arms share it.
                            rows.add((H^(1<<((i//extra)%h)))|(1<<(h+i)))
                    for x in tuple(rows):rows |= {x|y for y in rows}
                yield frozenset(rows)
    # Lift every nonempty trace of a cube, with an additional top chain in the head.
    yield frozenset((1<<i)-1 for i in range(n+1))

def score(rows,n,k):
    cols=[0]*n
    # Bit signatures test separation without needing a bit for every member in the power set.
    for i,x in enumerate(rows):
        while x:
            bit=x&-x;cols[bit.bit_length()-1]|=1<<i;x-=bit
    if 0 in cols or len(set(cols))<n:return None
    return Fraction(sorted((x.bit_count() for x in cols),reverse=True)[k-1],len(rows))

def search(n,k,rng):
    full=(1<<n)-1
    starts=set(seeds(n,k))
    starts=[(s,v) for s in sorted(starts,key=lambda r:tuple(sorted(r))) if (v:=score(s,n,k)) is not None]
    best,val=min(starts,key=lambda x:x[1])
    for step in range(2200):
        if step%55==0:
            if step%165==0:rows,cur=best,val
            else:rows,cur=rng.choice(starts)
        if rng.randrange(2):
            x=rng.randrange(1<<n)
            cand=rows|{x}|{y|x for y in rows}
        else:
            removable=sorted(rows-{0,full})
            if not removable:continue
            x=rng.choice(removable)
            proper=[y for y in rows if y!=x and (y|x)==x]
            union=0
            for y in proper:union|=y
            if union==x:continue
            cand=rows-{x}
        v=score(cand,n,k)
        if v is not None and (v<=cur or rng.randrange(22)==0):
            rows,cur=cand,v
            if v<val:best,val=rows,cur
    deg=inspect(best,n)
    return dict(n=n,k=k,d=deg[k-1],M=len(best),f=str(val),degrees=deg,rows=sorted(best))

if __name__=='__main__':
    data=[search(n,k,Random(20261202+37*n+k)) for n in range(5,10) for k in (3,5)]
    for v in data: print(v['n'],v['k'],v['f'],v['degrees'])
    with open('witnesses.json','w') as f:json.dump(data,f,indent=2)
