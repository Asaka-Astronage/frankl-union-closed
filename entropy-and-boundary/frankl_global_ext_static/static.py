"""Rational small-law tests, Decimal margins and static adversary parameters."""
from collections import Counter, defaultdict
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from itertools import product

getcontext().prec = 64

def dec(x):
    x=F(x)
    return D(x.numerator)/D(x.denominator)

def H(p):
    return -sum(dec(x)*dec(x).ln() for x in p if x)

def h(x):
    return H([x,1-x])

def test(name, f, mass):
    p={x:F(w)/sum(mass) for x,w in zip(f,mass)}
    assert all(x|y in p for x in p for y in p)
    n=max(f).bit_length()
    def score(mask):
        groups=defaultdict(list)
        for x in f: groups[x&mask].append(x)
        out=Counter()
        for sub in groups.values():
            weight=sum(p[x] for x in sub)
            for x,y in product(sub,repeat=2):
                out[x|y]+=p[x]*p[y]/weight
        return H(out.values())-H(p.values())
    raw,mask=max((score(m),m) for m in range(1<<n))
    pm=max(sum(w for x,w in p.items() if x>>i&1) for i in range(n))
    print(name,'pmax',pm,'iid',score(0),'best hard mask',mask,raw)
    return raw

def main():
    edges=[(1<<i)|(1<<((i+1)%5)) for i in range(5)]
    f={0}
    for x in edges: f.update([y|x for y in f])
    for name,f in [('cycle',sorted(f)),('M3',[0,3,5,6,7])]:
        for b in [F(2,3),F(3,5),F(1,2)]:
            assert test(name+str(b),f,[b**x.bit_count() for x in f])>0
    test('cyclic non-size tilt',list(range(32)),
         [F(3,5)**x.bit_count()*(1+F(sum(x&e==e for e in edges),5)) for x in range(32)])
    # A raw independent loss on the strict .4 cap. For any finite sufficiently
    # large SNR each bit moves strictly towards one half with no overshoot.
    test('Bernoulli product',list(range(8)),[39**x.bit_count()*61**(3-x.bit_count()) for x in range(8)])
    s=F(6112,10000)
    theta=(F(1,2)-s*s)/(s-s*s)-F(14,1000)
    for m in [F(2,3),F(4,5)]:
        for k in (3,4):
            loss=dec((1-theta)*(m*m-m**k))*D(2).ln()
            print('m,k',m,k,'gate shortfall per exterior bit',loss)
    # Twin orientation: only the split count contributes and O=(d-1) log(2)/2.
    # At public cut of size l>=1 the output is copied on every twin.
    n=3; t=F(53,100); A=h(F(1,8))/D(2).ln()
    # Average O_i over cut-first order. First site has O_i=0, all others O_i=log(2)/2.
    from math import comb
    value=D(0)
    for l in range(1,n+1):
        value+=dec(comb(n,l)*t**l*(1-t)**(n-l)*(n-l))*(A-1)*D(2).ln()/2
    print('half-cap twins mixed-price exact expression',value)
    assert D('-.174')<value<D('-.173')
if __name__=='__main__':main()
