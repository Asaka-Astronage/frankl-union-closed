"""All labelled small supports, using orbit weights from the earlier UC census."""
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import combinations
from math import lcm
from pathlib import Path
import sys

sys.dont_write_bytecode = True
WORK = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(WORK / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


def block_cube(family):
    if not family or 0 not in family:
        return False
    top = max(family)
    columns = {tuple(bool(row & (1 << i)) for row in family)
               for i in range(top.bit_length()) if top & (1 << i)}
    return len(family) == 1 << len(columns)


def degree(family, bit):
    return sum(bool(row & bit) for row in family)


def fair(family, bits):
    return all(2 * degree(family, bit) == len(family) for bit in bits)


@cache
def slope_and_sizes(table):
    sizes = tuple(len(cell) for cell in table)
    d, a, b, h = sizes
    if min(sizes) == 0:
        return None, sizes
    top = max(max(cell) for cell in table)
    slope = None
    for i in range(top.bit_length()):
        ds = [degree(cell, 1 << i) for cell in table]
        off = ds[1]*b + ds[2]*a - a*b
        diag = d*h - ds[0]*h - ds[3]*d
        if not diag:
            if off:
                return 'inconsistent', sizes
        else:
            implied = Fraction(off*d*h, diag*a*b)
            if slope is not None and implied != slope:
                return 'inconsistent', sizes
            slope = implied
    return ('all' if slope is None else slope), sizes


def tag_test(family, i, j, n, counts, signature, weight):
    x, y = 1 << i, 1 << j
    rest = [1 << k for k in range(n) if k not in (i,j)]
    table = [[] for _ in range(4)]
    diagonal = []
    for row in family:
        tag = int(bool(row & x)) + 2*int(bool(row & y))
        table[tag].append(sum(1 << k for k, bit in enumerate(rest) if row & bit))
        if tag in (0,3):
            diagonal.append(row)
    slope, sizes = slope_and_sizes(tuple(tuple(cell) for cell in table))
    d, a, b, h = sizes
    if min(sizes) == 0:
        return
    counts['full tag support'] += weight
    if slope == 'all' or isinstance(slope, Fraction) and slope > 0:
        counts['locally fair at positive slope'] += weight
        if n <= 5:
            assert h >= d
            if h == d:
                assert block_cube(family)
                counts['positive slope equal diagonal, cube'] += weight
    if slope == 'all' or isinstance(slope, Fraction) and 0 < slope < 1:
        counts['locally fair for some slope below 1'] += weight
        counts['11 smaller than 00'] += weight * (h < d)
        counts['equal diagonal sizes'] += weight * (h == d)
        counts['equal diagonal and middle product larger'] += weight * (h == d and a*b > d*h)
        if d*h < a*b:
            counts['of these with diagonal product smaller'] += weight
            signature[(slope, (d,min(a,b),max(a,b),h))] += weight
    if a != b or d != h:
        return
    counts['both tags fair, distinct'] += weight
    actual = Fraction(h,a)
    fair_everywhere = fair(family, rest)
    assert fair_everywhere == (slope == 'all' or slope == actual)
    for k, bit in enumerate(rest):
        da, db = degree(table[1],1<<k), degree(table[2],1<<k)
        if fair_everywhere:
            off = Fraction(da+db,a)-1
            diag = 1-Fraction(degree(diagonal,bit),h)
            assert off == actual*diag
            if off:
                den = lcm(Fraction(da,a).denominator, Fraction(db,b).denominator)
                assert den*h >= a
        third_sum = sum((1 if row & bit else -1) * (1 if bool(row & x)==bool(row & y) else -1)
                        for row in family)
        assert third_sum == 2*(2*degree(diagonal,bit)-len(diagonal))-(2*degree(family,bit)-len(family))
    if fair_everywhere:
        counts['all fair pairs'] += weight
        diagfair = fair(diagonal, rest)
        assert diagfair == (slope == 'all')
        if diagfair:
            counts['fair diagonal'] += weight
            if block_cube(diagonal):
                assert block_cube(family) and a == h
                counts['cube lifts'] += weight


def run(n):
    counts, signatures = Counter(), Counter()
    top = (1 << n)-1
    source = six() if n == 6 else census(n)
    for mask, weight, _ in source:
        if not mask >> top:
            continue
        f = tuple(rows(mask))
        if n == 6 and not fair(f,[1 << i for i in range(n)]):
            continue
        counts['families'] += weight
        for i,j in combinations(range(n),2):
            tag_test(f,i,j,n,counts,signatures,weight)
    print(n,dict(counts),flush=True)
    print('distinct negative signatures', len(signatures), 'least d11/d00', min((Fraction(v[3],v[0]) for _,v in signatures), default=None), flush=True)


if __name__ == '__main__':
    for n in range(2,7):
        run(n)
