"""Exact certificate for the nested-code construction, testing the two sampling laws."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def span(generators):
    words={0}
    for g in generators:
        words |= {w^g for w in words}
    return words


def check(t,code,row_weight):
    # Symbol 0,1 has row_weight rows of its own. The erasure symbol 2 has one row.
    uniform=Counter()
    mixture=Counter()
    support={}
    for pattern in product(range(3),repeat=t):
        mask=sum(1<<j for j,s in enumerate(pattern) if s!=2)
        value=sum(1<<j for j,s in enumerate(pattern) if s==1)
        count=sum(w&mask==value for w in code)
        if count:
            weight=row_weight**mask.bit_count()
            uniform[pattern]=weight
            mixture[pattern]=count*weight
            support[pattern]=min(w for w in code if w&mask==value)
    total=sum(uniform.values())
    mass=sum(mixture.values())
    assert mass==len(code)*(1+row_weight)**t
    condition=Fraction(total,mass)
    return uniform,mixture,condition


def marginals(distribution,cols):
    d=Counter()
    for word,weight in distribution.items():
        d[tuple(word[j] for j in cols)]+=weight
    size=sum(d.values())
    return {p:Fraction(x,size) for p,x in d.items()}


def main():
    assert 8**40 < (2**24)*7**35
    assert 128**1280 < (2**128)*127**1270
    assert 65**32 < 2*64**32
    print('integer entropy and exponential-tail certificates passed')
    t=7
    legs=[sum(1<<j for j in range(t) if (j+1)>>i&1) for i in range(3)]
    k2=span(legs)
    k1=span(legs+[127])
    assert min(w.bit_count() for w in k1 if w)==3
    assert all(len({tuple(w>>j&1 for j in cols) for w in k2})==4
               for cols in combinations(range(t),2))
    # Actual merged rows versus uniform-in-codeword mixtures. The codeword chosen as
    # representative gives one equiprobable source pair per actual row.
    small=check(t,k2,63); large=check(t,k1,63)
    assert set(small[0]) <= set(large[0])
    print('7-position nested code exact cardinalities',sum(small[0].values()),sum(large[0].values()))
    print('representative probabilities',small[2],large[2])
    for s in (0,1,2):
        maximum=Fraction(1)
        for cols in combinations(range(t),s):
            u1,v1=marginals(small[0],cols),marginals(large[0],cols)
            u2,v2=marginals(small[1],cols),marginals(large[1],cols)
            assert u2==v2 and set(u1)==set(v1)==set(u2)
            for pat in u1:
                maximum=max(maximum,u1[pat]/v1[pat],v1[pat]/u1[pat])
            e=Fraction(2)**(-3+s)*Fraction(65,64)**(t-s)
            assert e<1 and maximum <= (1-e)**-2
        print('observed positions, largest true likelihood ratio',s,maximum)
    # Concrete mixed supports in the three-symbol ordered alphabet of nonempty 2-point subsets.
    us=check(4,span([3,12]),1)[0]
    enc={0:1,1:2,2:3}
    actual={tuple(enc[x] for x in w) for w in us}
    assert all(tuple(a|b for a,b in zip(x,y)) in actual for x in actual for y in actual)
    print('actual union-closed product rows in 4-position test',len(actual))


if __name__=='__main__':
    main()
