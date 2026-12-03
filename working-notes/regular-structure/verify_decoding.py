"""Check query survival and the independent self-union budget with integer entropy products."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import prod
from random import Random

# Entropies are stored as products with rational exponents, i.e. formal log2 vectors.
def plus(a,b):
    r=a.copy()
    for k,v in b.items():
        r[k]=r.get(k,0)+v
        if not r[k]: del r[k]
    return r

def scale(a,t):
    return {k:v*t for k,v in a.items() if v*t}

def entropy(counts):
    n=sum(counts)
    h={n:Fraction(1)}
    for c in counts:
        if c: h=plus(h,{c:-Fraction(c,n)})
    h.pop(1,None)
    return h

def nonnegative(a):
    from math import lcm
    den=lcm(*(v.denominator for v in a.values()))
    return (prod(k**int(v*den) for k,v in a.items() if v>0)
            >=prod(k**int(-v*den) for k,v in a.items() if v<0))

def projection(rows,mask):
    return entropy(list(Counter(x&mask for x in rows).values()))

def check(a,b,d,order):
    mask=0
    self_budget={}
    cross={}
    for i in order:
        h=projection(a,mask)
        mask|=1<<i
        e=plus(projection(a,mask),scale(h,-1))
        self_budget=plus(self_budget,scale(e,Fraction(sum(not x&(1<<i) for x in a),len(a))))
        cross=plus(cross,scale(e,Fraction(sum(not y&(1<<i) for y in b),len(b))))
    self_h=entropy(list(Counter(x|y for x in a for y in a).values()))
    assert nonnegative(plus(self_h,scale(self_budget,-Fraction(809,500))))
    exact={}
    for y in b: exact=plus(exact,scale(projection(a,mask^y),Fraction(1,len(b))))
    assert nonnegative(plus(exact,scale(cross,-1)))

rng=Random(4421)
count=0
for d in (1,2):
    allrows=[[x for x in range(1<<d) if m&(1<<x)] for m in range(1,1<<(1<<d))]
    for a in allrows:
        for b in allrows:
            for order in permutations(range(d)):
                check(a,b,d,order)
                count+=1
print('all supports and orders through d=2:',count)
for _ in range(400):
    d=rng.randrange(1,6)
    a=[rng.randrange(1<<d) for _ in range(rng.randrange(1,9))]
    b=[rng.randrange(1<<d) for _ in range(rng.randrange(1,9))]
    check(a,b,d,rng.sample(range(d),d))
print('weighted tests with integral entropy comparisons:',400)
assert 5*300**2 < 671**2
print('3/phi-1 < 171/200 checked by integer squares')
