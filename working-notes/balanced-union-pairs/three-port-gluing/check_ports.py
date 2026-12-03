"""Exhaust all canonical one- and two-private-bit assemblies on the same three ports."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import prod

ODD = (1, 2, 4, 7)
EVEN = (0, 3, 5, 6)


def local_tables(full_ground=True):
    # Each bit of mask is one physical row on 4 points. No closure census is used here.
    for mask in range((1 << 15) if full_ground else 1, 1 << 16):
        family = [r for r in range(16) if mask >> r & 1]
        if all(mask >> (x | y) & 1 for x in family for y in family):
            yield tuple(((mask >> u) & 1) + 2*((mask >> (u + 8)) & 1) for u in range(8))


def is_cube(family, n):
    columns = {tuple((r >> z) & 1 for r in family) for z in range(n)}
    return len(family) == 2 ** len(columns)


def test_global():
    by_support = defaultdict(list)
    for cells in local_tables():
        by_support[tuple(i for i,v in enumerate(cells) if v)].append(cells)
    print("4-point full-ground union-closed tables", sum(map(len, by_support.values())))
    for parts in (1, 2):
        counts = Counter()
        for support, tables in by_support.items():
            for factors in product(tables, repeat=parts):
                counts['assemblies'] += 1
                c = [prod(t[u].bit_count() for t in factors) for u in range(8)]
                n = sum(c)
                ds = [sum(c[u] for u in range(8) if u >> i & 1) for i in range(3)]
                for t in factors:
                    ds.append(sum(c[u] * int(bool(t[u] & 2)) // t[u].bit_count() for u in support))
                if len(set(ds)) == 1:
                    counts['regular'] += 1
                    assert 2*ds[0] >= n
                if 2*max(ds[:3]) <= n and max(ds[3:]) <= min(ds[:3]):
                    counts['three leading ports at most half'] += 1
                    assert all(2*d == n for d in ds) or max(ds)*2 == n
                if all(2*d == n for d in ds[:3]):
                    counts['fair ports'] += 1
                    delta = c[7] - c[0]
                    assert all(c[u] - c[7-u] == delta for u in ODD)
                    if delta:
                        counts['skew'] += 1
                        for i,j in ((0,1), (0,2), (1,2)):
                            h = sum(c[u] for u in support if u >> i & u >> j & 1)
                            assert 3*h >= 2*(n//2-h)
                    if max(ds[3:])*2 <= n:
                        assert all(2*d == n for d in ds)
                        rows = [u + 8*w for u in support for w in range(1 << parts)
                                if all(t[u] >> ((w >> i) & 1) & 1 for i,t in enumerate(factors))]
                        assert len(rows) == n and is_cube(rows, 3+parts)
                        counts['all fair; block cubes'] += 1
        print('private bits', parts, dict(counts))


def rotate(table):
    return tuple(table[((u << 1) & 7) | (u >> 2)] for u in range(8))


def profile(factors, power=1):
    counts = [prod(t[u].bit_count() for t in factors)**power for u in range(8)]
    total = sum(counts)
    frequencies = [sum(Fraction(counts[u], t[u].bit_count()) for u in range(8) if t[u]&2)/total
                   for t in factors]
    assert all(2*sum(counts[u] for u in range(8) if u >> i & 1)==total for i in range(3))
    return counts, max(frequencies)


def test_certificate():
    tables = {t for t in local_tables(False) if all(t)}
    assert len(tables)==294
    summary = Counter()
    for t in tables:
        f = [int(x==3) for x in t]
        score = {1:0, 2:2, 3:1}
        e,o = [sum(score[t[u]] for u in pool) for pool in (EVEN,ODD)]
        L = sum(f[u] for u in (1,2,4))-sum(f[u] for u in (3,5,6))-2*(f[7]-f[0])
        if L>0:
            assert o>=5 and e+2*o>=16
            summary[e,o,L] += 1
        if f[0]>f[7]:
            assert e>=6 and o>=6
    print('positive certificate', sum(summary.values()), sorted(summary.items()))
    only_top=(1,1,1,1,1,1,1,3)
    examples = [
        (1, [(only_top,1), ((1,1,2,2,3,3,2,2),6), ((3,2,3,2,3,2,3,3),3)]),
        (-1, [(only_top,2), ((1,1,1,3,3,3,3,3),6), ((3,2,3,2,3,2,3,2),9)]),
    ]
    for sign, specification in examples:
        factors=[]
        for t, count in specification:
            assert t in tables
            for _ in range(count):
                factors.append(t)
                t=rotate(t)
        for r in (1,2,5,20):
            q=Fraction(2)**(sign*r)
            c, peak = profile(factors,r)
            assert all(Fraction(c[u],c[7-u])==q for u in ODD)
            assert peak == (Fraction(5*q+6,8*(q+1)) if sign>0 else Fraction(3,4))
            print('extremizer', sign, r, 'physical points', 3+r*len(factors), 'peak', peak,
                  'odd,even counts',c[7],c[0])
    old=[0,28,42,49,57,58,59,60,61,62,63,127]
    cells=[[r>>3 for r in old if r%8==u] for u in range(8)]
    assert all(len(cell)==prod(len({(r>>i)&1 for r in cell}) for i in range(4)) for cell in cells)
    print('previous seven-point example conditional boxes', [len(c) for c in cells],
          'degrees',[sum(r>>i&1 for r in old) for i in range(7)])


if __name__=='__main__':
    test_certificate()
    test_global()
