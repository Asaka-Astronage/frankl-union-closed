"""Integer checks for the mixed-union bound, its basis proof, and the Hall coupling."""
from collections import Counter
from itertools import combinations
from math import comb
from random import Random

def members(mask, n):
    return tuple(x for x in range(1<<n) if mask>>x&1)

def standard(rows,n):
    pivots={}
    chosen=set()
    for s in sorted(range(1<<n),key=lambda s:(s.bit_count(),s)):
        v=sum(1<<i for i,x in enumerate(rows) if x&s==s)
        while v:
            i=v.bit_length()-1
            if i not in pivots:
                pivots[i]=v
                chosen.add(s)
                break
            v^=pivots[i]
    assert len(chosen)==len(rows)
    return chosen

def compressed(rows,n,order):
    out=set(rows)
    for i in order:
        bit=1<<i
        out={x^bit if x&bit and x^bit not in out else x for x in out}
    assert len(out)==len(rows)
    return out

def check_pair(a,b,n,bases=None):
    c=tuple(sorted({x|y for x in a for y in b}))
    dist=[min((x&y).bit_count() for y in b) for x in a]
    assert sum(d==0 for d in dist)<=len(c)
    for k in range(n+1):
        assert sum(d<=k for d in dist)<=sum(sum(comb(z.bit_count(),j) for j in range(k+1)) for z in c)
    if bases is not None:
        da,ma=bases[a]
        dc,mc=bases[c]
        for i,side in enumerate((da,ma)):
            surviving={s for s in side if any(not s&y for y in b)}
            assert surviving<=(dc,mc)[i]
    return int(len(c)==sum(d==0 for d in dist))

def matching(f):
    def partner(x):
        out=0
        for y in f:
            if not x&y: out|=y
        return out
    need={x:partner(x) for x in f}
    match={}
    def augment(x,seen):
        for y in f:
            if y in seen or y&need[x]!=need[x]: continue
            seen.add(y)
            if y not in match or augment(match[y],seen):
                match[y]=x
                return True
        return False
    assert all(augment(x,set()) for x in f)
    assert len(match)==len(f) and all(need[x]&y==need[x] for y,x in match.items())

if __name__=='__main__':
    for n in (1,2,3):
        f=[members(s,n) for s in range(1,1<<(1<<n))]
        bases={a:(standard(a,n),compressed(a,n,range(n))) for a in f}
        eq=sum(check_pair(a,b,n,bases) for a in f for b in f)
        print('n, ordered nonempty pairs, equality at k=0',n,len(f)**2,eq)
    rng=Random(103160)
    counts=Counter()
    for _ in range(600):
        n=rng.randrange(4,10)
        a=tuple(sorted(rng.sample(range(1<<n),rng.randint(1,13))))
        b=tuple(sorted(rng.sample(range(1<<n),rng.randint(1,13))))
        c=tuple(sorted({x|y for x in a for y in b}))
        order=list(range(n));rng.shuffle(order)
        bases={s:(standard(s,n),compressed(s,n,order)) for s in (a,c)}
        check_pair(a,b,n,bases);counts[n]+=1
    print('random arbitrary pairs by ground size',dict(sorted(counts.items())))
    for n in range(1,5):
        total=0
        for s in range(1<<(2**n-1),1<<2**n):
            f=members(s,n)
            if all(s>>(x|y)&1 for x in f for y in f):
                matching(f);total+=1
        print('full-support union-closed families, verified permutations',n,total)
