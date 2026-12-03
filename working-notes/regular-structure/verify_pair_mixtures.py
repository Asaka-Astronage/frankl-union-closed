"""Integer tests of the pair-neutral auxiliary cube and block matching for tied Boolean bits."""
from collections import Counter
from fractions import Fraction as F
from itertools import product,combinations
from math import comb,prod
from random import Random
from search_block_entropy import supports
from entropy_intervals import entropy

def disjoint_words(d,rng):
    k=rng.randint(0,d);labels=[rng.randrange(-2,k) for j in range(d)] if k else [rng.randrange(-2,0) for j in range(d)]
    used=sorted(set(x for x in labels if x>=0));return [used.index(x) if x>=0 else x for x in labels]

def cube(rows):
    k=max([-1]+rows)+1
    return [sum(1<<i for i,q in enumerate(rows) if q==-1 or (q>=0 and x>>q&1)) for x in range(1<<k)]

def coupling(A,B):
    # -2=fixed zero, -1=fixed one. Match ambiguous free blocks only.
    nA=max([-1]+A)+1;nB=max([-1]+B)+1
    U=range(nA);V=range(nB)
    def kinds(a,b,n):
        out=[]
        for j in range(n):
            nbr={y for x,y in zip(a,b) if x==j}
            out.append('special' if -2 in nbr else 'dead' if nbr=={-1} else 'ambiguous')
        return out
    ka=kinds(A,B,nA);kb=kinds(B,A,nB)
    match={};used=set()
    for a,b in zip(A,B):
        if a>=0 and b>=0 and ka[a]==kb[b]=='ambiguous' and a not in match and b not in used:
            match[a]=b;used.add(b)
    bindex={v:k for k,v in match.items()}
    for v in V:
        if v not in bindex:bindex[v]=nA+len(bindex)-len(match)
    dim=nA+nB-len(match);nums=Counter();left=Counter();right=Counter()
    ca=cube(A);cb=cube(B)
    for x in range(1<<dim):
        ai=x&((1<<nA)-1);bi=sum(1<<j for j in V if x>>bindex[j]&1)
        nums[ca[ai]|cb[bi]]+=1;left[ai]+=1;right[bi]+=1
    assert len(left)==1<<nA and len(right)==1<<nB and len(set(left.values()))==len(set(right.values()))==1
    # Direct exact entropy lower bound, in half bits.
    lower=nA+nB+ka.count('special')+kb.count('special')-ka.count('dead')-kb.count('dead')
    L=1<<dim
    assert 2**(2*dim*L)>=2**(lower*L)*prod(k**(2*k) for k in nums.values())
    return len(nums)

ct=0
for a in range(1,31):
    for e in range(1,31):
        r=a+2*e
        fs=[F(comb(a+e,q)-comb(e,q),comb(r,q)) for q in range(1,r+1)]
        assert fs[0]==fs[1] and fs[2]<fs[1] and all(x>=y for x,y in zip(fs[2:],fs[3:]))
        ct+=r-2
rng=Random(641)
for _ in range(2800):
    d=rng.randint(1,9)
    coupling(disjoint_words(d,rng),disjoint_words(d,rng))
# Directly check the quadratic log expression for random finite rational mixtures through three points.
checks=0
for d in (1,2,3):
    fs=supports(d)
    for _ in range(600):
        blocks=[rng.choice(fs)[0] for _ in range(rng.randint(1,8))]
        # Padding with singleton empty parents makes the empirical point constraints true.
        while any(sum((F(sum(x>>i&1 for x in a),len(a)) for a in blocks),F())>F(len(blocks),2) for i in range(d)):
            blocks.append((0,))
        val=prod(len({x|y for x in a for y in b}) for a in blocks for b in blocks)
        assert val>=prod(map(len,blocks))**len(blocks)
        checks+=1
print('finite equal-mass empty/full auxiliary multiway comparisons:',ct)
print('explicit exact fair-bit maximal-matching couplings, arbitrary tied partitions:',2800)
print('quadratic log-support test on small rational mixtures:',checks)
