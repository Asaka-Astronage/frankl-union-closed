"""Exact checks for the four-cell construction and the independent-union bound."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, product
from random import Random

from play import small_families


def closed(f):
    return all(x | y in f for x, y in combinations_with_replacement(f, 2))


def join(f, g):
    return {x | y for x in f for y in g}


def box(f, g, shift):
    return {x | y << shift for x in f for y in g}


def degrees(f, n):
    return tuple(sum(x >> i & 1 for x in f) for i in range(n))


def nested(source, n):
    top = (1 << n) - 1
    small = box(source, source, n)
    large = small | {top, top << n}
    assert len(large) == len(small) + 2
    assert not (0 in small or 0 in large)
    assert closed(large) and join(large, small) == small
    assert degrees(large, 2*n) == tuple(v + 1 for v in degrees(small, 2*n))
    return large, small


def table(large, small, n):
    corner = box(small, small, n)
    cells = [corner, box(large, small, n), box(small, large, n), corner]
    for s, t in combinations_with_replacement(range(4), 2):
        assert join(cells[s], cells[t]) <= cells[s | t]
    h = len(small)**2
    b = len(small)*len(large)
    assert [len(z) for z in cells] == [h, b, b, h]
    dz = [degrees(z, 2*n) for z in cells]
    good = [k for k in range(2*n) if all(2*d[k] == len(z) for d, z in zip(dz,cells))]
    return h, b, good


def main():
    checked = 0
    for n in (1,2,3):
        for f in small_families(n):
            if not f or 0 in f or (1 << n)-1 not in f or len(f)>6:
                continue
            u,v = nested(f,n)
            # One source of each size through 4 suffices for explicit tagged tables.
            if len(f) <= 4 and checked < 30:
                h,b,good = table(u,v,2*n)
                assert len(good) == 4*sum(2*d==len(f) for d in degrees(f,n))
                checked += 1
    u,v=nested({1,2,3},2)
    h,b,good=table(u,v,4)
    print("structural analogues (not Frankl counterexamples)",checked)
    print("source {1,2,3}: u,v,h,b,fully fair old columns",len(u),len(v),h,b,good)
    # An unconditionally available neutral two-cell pair in small dimensions.
    for k in (1,2,3):
        cube=set(range(1<<k))
        h0,b0,g=table(cube,cube,k)
        assert h0==b0 and len(g)==2*k
    print("fair equality controls",3)
    # The conjectural empty-free exactly fair source is not used in these tests.
    # Exhaustive support bound for pairs of arbitrary (even unclosed) fair inputs.
    pairs=0
    rng=Random(260120)
    for n in (1,2,3,4):
        rows=range(1<<n)
        fair=[]
        for mask in range(1,1<<(1<<n)):
            if mask.bit_count()%2: continue
            f={x for x in rows if mask>>x & 1}
            if all(2*d==len(f) for d in degrees(f,n)): fair.append(f)
        for a,b in combinations_with_replacement(fair,2):
            c=len(join(a,b))
            # phi/4 > 2/5, hence c^5 >= (|A||B|)^2.
            assert c**5 >= (len(a)*len(b))**2
            pairs+=1
    print("fair support pairs on at most four bits, exponent 2/5 of product",pairs)
    for _ in range(1000):
        n=rng.randrange(5,13)
        top=(1<<n)-1
        a=set(rng.sample(range(1<<n),rng.randint(1,25)))
        b=set(rng.sample(range(1<<n),rng.randint(1,25)))
        a.update([top^x for x in a]); b.update([top^x for x in b])
        assert len(join(a,b))**5 >= (len(a)*len(b))**2
    print("larger exactly fair unclosed controls",1000)


if __name__=='__main__':
    main()
