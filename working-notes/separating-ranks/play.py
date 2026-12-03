"""Initial finite counts, with no random or numerical optimization."""
from collections import Counter
from itertools import combinations
from math import prod
from fractions import Fraction

def families(n):
    universe = (1 << n) - 1
    for code in range(1 << (1 << n)):
        if not code >> universe:
            continue
        f = [z for z in range(universe + 1) if code >> z & 1]
        if all(code >> (x | y) & 1 for x in f for y in f):
            yield f

def ranks(n):
    best, best_i, count = {}, {}, 0
    for f in families(n):
        cols = {tuple(z >> i & 1 for z in f) for i in range(n)}
        ds = sorted([sum(z >> i & 1 for z in f) for i in range(n)], reverse=True)
        for k in range(2,n+1):
            ratio=Fraction(ds[k-1],len(f))
            if len(cols)==n:
                count += (k==2)
                best[k]=min(ratio,best.get(k,1))
            if all(x&y for x in f for y in f):
                best_i[k]=min(ratio,best_i.get(k,1))
    print('ranks n, #separating, minima separated, intersecting',n,count,best,best_i)

def chains(a,w):
    mask=(1 << (a-1))-1
    left = [(1<<i)-1 for i in range(a)]
    right = [mask^x for x in left]
    js={x|y for x in left for y in right}
    out=Counter(left[i]&right[(i-d)%a] for i in range(a) for d in range(1,w+1))
    pairs=a*w
    good=pairs-w*(w+1)//2
    assert sum(t==1 and z!=0 for z,t in out.items())==good
    assert len(js)==1+a*(a-1)//2
    assert all(sum((x>>j)&1 for x in left+right)==a for j in range(a-1))
    print('chain a,w,joins, distinct nonzero witnesses/total',a,w,len(js),Fraction(good,pairs), 'entropy>4/3 log a',pairs**(3*pairs)>a**(4*pairs)*prod(t**(3*t) for t in out.values()))

def trim(a):
    L=[(1<<i)-1 for i in range(a)]
    R=[((1<<(a-1))-1)^x for x in L]
    for k in (a//2,3*a//4,a):
        sizes=[len({x&y for x in s for y in t}) for s in combinations(L,k) for t in combinations(R,k)]
        print('chain a, rows kept on each side, min/max meet',a,k,min(sizes),max(sizes))

if __name__=='__main__':
    for n in (2,3,4):ranks(n)
    for a,w in ((8,2),(16,4),(64,8),(128,16),(256,32)):chains(a,w)
    trim(8)
