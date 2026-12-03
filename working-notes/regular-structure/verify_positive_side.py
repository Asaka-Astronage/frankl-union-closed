"""Exact finite tests of upward type shifts, two positive-rank arms and full integer repair."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial,prod
from random import Random


def downset(half,target):
    occupied={0};degree=0
    ones=(1<<half)-1
    for k in range(1,half+1):
        stop=False
        for parts in combinations(range(half),k):
            x=sum(1<<j for j in parts)
            if x in occupied:continue
            orb={((x<<j)|(x>>(half-j)))&ones for j in range(half)}
            inc=len(orb)*k//half
            if degree+inc>target:
                stop=True
                break
            occupied.update(orb);degree+=inc
        if stop or degree==target:break
    rem=target-degree
    assert 0<=rem<half and all(1<<i in occupied for i in range(half))
    holes=set(occupied)|{x<<half for x in occupied}
    for d in range(rem):
        for i in range(half):holes.add((1<<i)|(1<<(half+(i+d)%half)))
    assert set(sum((x>>i)&1 for x in holes) for i in range(2*half))=={target}
    assert all((x^(1<<i)) in holes for x in holes for i in range(2*half) if x>>i&1)
    return holes


def build(k,s,t,tag):
    u=[x for x in range(1<<k) if x.bit_count()>=s]
    v=[x for x in range(1<<k) if x.bit_count()>=t]
    assert s+t>k and s<=t
    lt=((1<<tag)-1)<<(2*k);rt=lt<<tag
    pure={lt|x|(y<<k) for x,y in product(u,v)}|{rt|y|(x<<k) for x,y in product(u,v)}
    cross={lt|rt|x|(y<<k) for x,y in product(v,repeat=2)}
    base=pure|cross
    n0=2*tag+2*k;R=6;n=n0*R;full=(1<<n)-1
    rep=lambda x:sum(x<<(j*n0) for j in range(R))
    family={rep(x) for x in base}
    fstar=sum(x>>(2*k)&1 for x in base)
    count_add=0
    for off in (0,k):
        f=sum(x>>off&1 for x in base);a=f-fstar+1
        places=[off+i+j*n0 for j in range(R) for i in range(k)]
        for x in downset(R*k//2,a)-{0}:
            hole=sum(1<<site for j,site in enumerate(places) if x>>j&1)
            assert full^hole not in family
            family.add(full^hole)
            count_add+=1
    left=[j*n0+i for j in range(R) for i in range(2*k,2*k+tag)]
    right=[i+tag for i in left]
    for pos in left+right:
        family.add(full^(1<<pos));count_add+=1
    assert len(family)==len(base)+count_add and n%3==0 and len(left)>=n//3
    selected=left[:n//3]+right[:n//3]
    other=sorted(set(range(n))-set(selected))
    triples=[(1<<i)|(1<<j)|(1<<v) for i,j,v in zip(left,right,other)]
    assert all(x&b for b in triples for x in family)
    assert all((full^(1<<i)) in family for i in range(n))
    degrees={sum(x>>i&1 for x in family) for i in range(n)}
    assert degrees=={fstar+count_add-1}
    assert all(2*x.bit_count()>n for x in family)
    assert 2*degrees.pop()-len(family)==len(cross)+count_add-2
    if k==4:
        for x,y in product(family,repeat=2):assert x|y in family
        checks=len(family)**2
    else:
        rng=Random(81566);table=list(family);checks=120000
        for _ in range(checks):assert rng.choice(table)|rng.choice(table) in family
    print("actual finite arms, ground and rows, closure checks, all triples and degrees:",k,n,len(family),checks)
    return family, triples


if __name__ == '__main__':
    types=0
    for b in (12,18,24,30,42):
        h=[b//6-1,b//3,b//2+1]
        base=F(factorial(b),prod(factorial(j) for j in h))
        for k0 in range(h[0]+1):
            for k2 in range(h[2],b-k0+1):
                k=[k0,b-k0-k2,k2]
                mult=F(factorial(b),prod(factorial(j) for j in k))
                ratio=prod(F(a)**(a-z) for a,z in zip(h,k))
                assert mult/base<=ratio<=1
                assert k2>=h[2] and b-k0>=b-h[0]
                types+=1
    print("chain-type factorial ratios for an upward perturbation:",types)
    build(4,2,3,10)
    build(5,3,4,12)
    build(6,3,5,14)
