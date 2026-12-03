"""Integer constructions and exact uniform / weighted frequency checks."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from math import comb, isqrt
from random import Random


def mask_of(items):
    answer = 0
    for i in items:
        answer |= 1 << i
    return answer


def near_top(full):
    return {full} | {full ^ (1 << i) for i in range(full.bit_count())}


def closed_check(family, rng=None):
    if rng is None:
        pairs = combinations_with_replacement(sorted(family), 2)
    else:
        rows = sorted(family)
        pairs = (rng.choices(rows,k=2) for _ in range(100000))
    assert all((a|b) in family for a,b in pairs)


def weighted(m):
    a = (1 << m)-1
    b = a << m
    full = a|b
    left = {a} | {a ^ (1<<i) for i in range(m)}
    right = {b} | {b ^ (1<<(i+m)) for i in range(m)}
    high = {x|y for x in left for y in right}
    family = left|right|high
    assert len(family) == (m+1)*(m+3) and near_top(full)<=family
    closed_check(family)
    eps = Q(1,4*m)
    low = (left|right)-{a,b}
    weights = {x:eps/len(family) + ((1-eps)/len(low) if x in low else 0) for x in family}
    assert sum(weights.values()) == 1
    rates = {sum(weights[x] for x in family if x>>i&1) for i in range(2*m)}
    counts = {sum(x>>i&1 for x in family) for i in range(2*m)}
    assert len(counts)==len(rates)==1 and max(rates)<Q(1,2)<Q(max(counts),len(family))
    ball_mass = sum(weights[x] for x in left|right)
    assert ball_mass>Q(9,10) and min(x.bit_count() for x in family)==m-1
    return len(family),max(rates),ball_mass


def slice_parameters(k):
    t = (3*k+3)//4
    sizes = [comb(k,j) for j in range(t,k+1)]
    length = sum(sizes)
    inc = sum((j-t)*count for j,count in zip(range(t,k+1),sizes))
    n = 72 if k==19 else 2*(isqrt(length)//2)
    return t,length,inc,n


def uniform(k, materialize=False, exhaustive=False):
    t,length,inc,n = slice_parameters(k)
    m = n//2
    assert k+t+1<m and (k==19 or n*n<=length<(n+2)**2)
    assert 2*inc<=length  # conditional average excess at most 1/2
    total = 2*length+n+2
    # Bottom rows have size m-1+excess. The extra rows are the cross
    # union, n coatoms, and the universe.
    high_sum = n-2*(t+1) + n*(n-1)+n
    size_sum = 2*((m-1)*length + inc) + high_sum
    assert size_sum<=m*total and total<=n**3
    in_core = (t*length+inc)//k
    assert k*in_core==t*length+inc
    core_hits = length+in_core+n+1
    guard_hits = n  # only the coatoms and the universe, except own coatom
    assert 2*guard_hits < total < 2*core_hits
    if materialize:
        a,b = (1 << m)-1, ((1 << m)-1)<<m
        guards = (1 << (t+1))-1
        ab = a & ~guards
        bb = b & ~(guards<<m)
        core = tuple(range(t+1,t+1+k))
        patterns = [mask_of(s) for j in range(t,k+1) for s in combinations(core,j)]
        left = {ab|(s<<m) for s in patterns}
        right = {bb|s for s in patterns}
        cross = ab|bb
        family = left|right|{cross}|near_top(a|b)
        assert len(family)==total and sum(x.bit_count() for x in family)==size_sum
        assert min(x.bit_count() for x in family)==m-1
        assert sum(x>>core[0]&1 for x in family)==core_hits
        assert sum(x&1 for x in family)==guard_hits
        a0,b0=min(left),min(right)
        assert all((x^a0).bit_count()<=k for x in left)
        assert all((x^b0).bit_count()<=k for x in right)
        assert {x|b0 for x in left}=={cross} and {y|a0 for y in right}=={cross}
        closed_check(family,None if exhaustive else Random(20261130+k))
    return n,total,Q(2*length,total),Q(size_sum,total)-m,Q(core_hits,total)


def main():
    for m in (3,4,5,8,12):
        print('weighted m, support, point rate, ball mass',m,*weighted(m))
    for k in range(19,201):
        if slice_parameters(k)[3]//2 < k+slice_parameters(k)[0]+1:
            continue
        result = uniform(k,materialize=k in (19,20),exhaustive=k==19)
        if k in (19,20,24,36,48,64):
            print('uniform k, n, M, ball mass, mean-minus-half, max rate',k,*result,flush=True)
    print('uniform symbolic counts checked through k=200; k=19 all joins, k=20 100000 random joins')


if __name__ == '__main__':
    main()
