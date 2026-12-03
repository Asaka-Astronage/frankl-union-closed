"""Exact output-channel ranks on reduced balanced pairs. Python 3.10+, stdlib."""
from collections import Counter
from itertools import combinations_with_replacement
from math import gcd, log2
from pathlib import Path
import sys

PREV = Path(__file__).resolve().parent.parent / "../fiber-entropy/finite-probes"
sys.path.insert(0, str(PREV))


def degrees(arm, n):
    return tuple(sum(x >> i & 1 for x in arm) for i in range(n))


def small_pairs(m):
    from check_small_shapes import shapes, column_systems
    for l, r in combinations_with_replacement(shapes(m), 2):
        if not (l[3] <= r[2] and r[3] <= l[2]):
            continue
        for cols in column_systems(m, l, r):
            arms = [tuple(sum(1 << k for k, ideals in enumerate(cols)
                              if not (ideals[side] >> i & 1))
                          for i in range(m)) for side in (0, 1)]
            n = len(cols)
            assert all(len(set(f)) == m and {x|y for x in f for y in f} == set(f)
                       for f in arms)
            assert all(x+y == m for x, y in zip(*(degrees(f,n) for f in arms)))
            yield arms[0], arms[1], n


def rank(rows):
    pivots = {}
    for row in rows:
        work = list(row)
        for j in range(len(work)):
            if not work[j]:
                continue
            if j not in pivots:
                pivots[j] = work
                break
            other = pivots[j]
            a, b = other[j], work[j]
            d = gcd(a,b)
            a, b = a//d, b//d
            work = [a*x-b*y for x,y in zip(work,other)]
            common = gcd(*work)
            if common > 1:
                work = [x//common for x in work]
    return len(pivots)


def channel(a,b,outputs,weights=None):
    if weights is None:
        weights = (1,)*len(b)
    mat = []
    for x in a:
        hist = Counter()
        for y,w in zip(b,weights):
            hist[x|y] += w
        mat.append([hist[z] for z in outputs])
    return mat


def floors(a,outputs):
    return len({max(x for x in a if x|z == z) for z in outputs})


def side(a,b,outputs):
    mat = channel(a,b,outputs)
    r = rank(mat)
    assert r == floors(a,outputs)
    support = [[int(v>0) for v in row] for row in mat]
    rr = rank(support)
    sq = rank([[v*v for v in row] for row in mat])
    return r,rr,sq


def sweep(pairs):
    count = Counter()
    worst = None
    witness = None
    for a,b,n in pairs:
        outputs=sorted({x|y for x in a for y in b})
        m=len(a)
        v,w=side(a,b,outputs),side(b,a,outputs)
        p=[x*y for x,y in zip(v,w)]
        count['all']+=1
        count['deficient_linear_product']+=p[0]<m*m
        count['support_product_gain']+=p[1]>p[0]
        count['square_product_gain']+=p[2]>p[0]
        count['square_product_loss']+=p[2]<p[0]
        count['square_deficient_product']+=p[2]<m*m
        count['either_orientation_square_gain']+=any(g[2]>g[0] for g in (v,w))
        item=(log2(p[2])/log2(m*m),n,m,a,b,v,w,len(outputs))
        if worst is None or item<worst:
            worst=item
        if p[2]>p[0]:
            item=(n,m,a,b,v,w,len(outputs))
            if witness is None or item<witness:
                witness=item
    return dict(count),worst,witness


if __name__=='__main__':
    for m in range(2,9):
        print('small',m,*sweep(small_pairs(m)),flush=True)
    if '--catalog' in sys.argv:
        from check_balanced_catalog import witnesses
        for m in range(2,12):
            print('catalog',m,*sweep((a,b,n) for a,b,n,j in witnesses(m)),flush=True)
