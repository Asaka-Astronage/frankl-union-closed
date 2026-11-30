"""An independent finite check. Only small examples are materialized."""
from collections import Counter
from itertools import combinations, product
from fractions import Fraction
from math import fsum, log


def closure(g):
    f = set()
    for x in sorted(set(g)):
        if x not in f:
            f |= {x} | {x | y for y in f}
    return f

def encode(h, tag, L):
    # L+1 points per chain, followed by all tag bits.
    word = tag << ((L+1)*len(h))
    for j,v in enumerate(h):
        word |= ((1<<v)-1) << ((L+1)*j)
    return word

def primary(t, L, s):
    rods = []
    for i in range(t):
        f=set()
        for x in range(1,L+1):
            h = [x if i==j else L+1 if 0<(j-i)%t<=t//2 else 0 for j in range(t)]
            group = ((1<<s)-1) << (s*i)
            for tag in range(1<<(t*s)):
                if tag & group == group:
                    f.add(encode(h,tag,L))
        rods.append(f)
    return rods

def ratio(counts,m,k):
    return k-fsum(v*log(v) for v in counts.values())/(m**k*log(m))

for t,L,s in [(3,1,1),(3,2,1),(3,3,2),(5,2,1)]:
    rods=primary(t,L,s)
    main=set.union(*rods)
    f=closure(main)
    m=len(f)
    assert len(main)==t*L*2**((t-1)*s)
    assert len(f-main) <= (2**t-1-t)*L*2**((t-2)*s)
    high=max(sum(v>>j&1 for v in f) for j in range(max(f).bit_length()))
    p=Fraction(high,m)
    extra=Fraction(len(f-main),m)
    assert p<=(1-extra)*Fraction(t+1,2*t)+extra
    if t==3:
        assert m==3*L*(2**(2*s)+2**s)+1
        assert p==(2+extra)/3
    for i,j in combinations(range(t),2):
        winner=i if (j-i)%t<=t//2 else j
        mask=((1<<(L+1))-1) << (winner*(L+1))
        assert all((x|y)&mask==(x if winner==i else y)&mask for x,y in product(rods[i],rods[j]))
    cnt2=Counter(x|y for x in f for y in f)
    assert set(cnt2) == f and sum(cnt2.values()) == m**2
    r2 = ratio(cnt2, m, 2)
    assert r2+1e-14>=(1-float(extra))**2*(log(L)-log(2)/t)/log(m)
    print(f't={t} L={L} s={s} m={m} p={p} r2={r2:.10f}')
