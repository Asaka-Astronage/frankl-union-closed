"""Exact tests of projection mass and three additional full fibres on small supports."""
from itertools import combinations, product
from collections import Counter
from random import Random

def closure(f):
    out=set()
    for x in f:
        out.update([x | y for y in out]+[x])
    return out

def all_covered(rows, d):
    return all(sum((x>>i)&1 for x in rows)*2==len(rows) for i in range(d))

def check(f,d):
    m=len(f)
    for i,j in combinations(range(d),2):
        labels=[((x>>i)&1)+2*((x>>j)&1) for x in f]
        c=Counter(labels)
        assert c[0]==c[3]
        # 619/1000 > 1/phi, so verify a slightly stronger finite bound.
        assert (4*c[3])**1000>=m**619
    for i,j,k in combinations(range(d),3):
        b=(1<<i)|(1<<j)|(1<<k)
        if any(not x&b for x in f):continue
        v=sum((x|y)&b==b for x in f for y in f)
        assert 3*v>=m*m
        full=sum((x&b)==b for x in f)
        for marker in (i,j,k):
            assert sum((x&b)==(1<<marker) for x in f)==full+sum((x&b)==(b^(1<<marker)) for x in f)
        count=sum((x&b)==b for x in f)
        assert (8*count)**1000>=m**428 # 3 phi/2 - 2 < .428
    for q in range(1,d+1):
        # For dyadic t choose phi >= 8/5; power comparison for formula (3).
        l=0
        while 2*8**l<=q*5**l or 2**(2**l)<=q:l+=1
        t=2**l
        power=(2**t-q)*5**l
        num=2*8**l-q*5**l
        for b in map(lambda c:sum(1<<i for i in c),combinations(range(d),q)):
            u=sum(x&b==b for x in f)
            assert u**power*2**(2**t*5**l)>=m**num

total=0
for d in range(1,5):
    for bits in range(1,1<<(1<<d)):
        f=[x for x in range(1<<d) if bits>>x&1]
        if not all_covered(f,d) or set(f)!=closure(f):continue
        check(f,d);total+=1
print('All exactly balanced nonempty union-closed supports up to four coordinates, allowing the empty row:',total)

# Independent non-uniform four-tuples, unions taken with replacement.
rng=Random(417)
paircols=list(combinations(range(4),2))
cases=0
for d in range(3,11):
    for _ in range(60):
        rows=[0]*4
        for i in range(d):
            for v in rng.choice(paircols):rows[v]|=1<<i
        for trio in combinations(range(d),3):
            b=sum(1<<i for i in trio)
            if all(x&b for x in rows):
                v=sum(((x|y)&b)==b for x in rows for y in rows)
                assert 3*v>=16
                cases+=1
print('Transversal triple events for balanced weighted four-row laws:',cases)
