"""Exact finite checks for the four mixed unions, with labelled rows as bitmasks."""
from collections import Counter
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
OLD = HERE.parent
sys.path.insert(0, str(OLD / "partitions"))
sys.path.insert(0, str(OLD / "../fiber-entropy/finite-probes"))
from check_sections import mutual_pairs
from check_small_shapes import column_systems, shapes
from check_f1 import six, rows


def matching_size(edges):
    """Maximum matching between two labelled copies; loops in the original are valid."""
    graph = {}
    for x, y in edges:
        graph.setdefault(x, set()).add(y)
    partner = {}

    def augment(x, visited):
        for y in graph[x]:
            if y in visited:
                continue
            visited.add(y)
            if y not in partner or augment(partner[y], visited):
                partner[y] = x
                return True
        return False

    return sum(augment(x, set()) for x in graph)


@cache
def edges(family, radius=0):
    return tuple((x, y) for x in family for y in family if (x & y).bit_count() <= radius)


@cache
def match(family, radius=0):
    return matching_size(edges(family, radius))


def audit(a, b, counts, weight=1, mixed=None):
    a, b = tuple(sorted(a)), tuple(sorted(b))
    j = len({x | y for x in a for y in b}) if mixed is None else mixed
    counts['pairs'] += weight
    if match(a) and match(b):
        counts['both active'] += weight
    for left, right in ((a, b), (b, a)):
        e = edges(right)
        if not e or not edges(left):
            continue
        codes = {x: {(x | y, x | v) for y, v in e} for x in left}
        assert all(u & w == x for x, pairs in codes.items() for u, w in pairs)
        assert sum(map(len, codes.values())) <= j*j
        for x, t in edges(left):
            # Decode all oriented right edges, including edges sharing vertices.
            assert all(((x | y) & (t | y), (x | v) & (t | v)) == (y, v) for y, v in e)
            assert len(codes[x])*len(codes[t]) >= len(e)
        assert match(left)**2*len(e) <= j**4
        counts['edge rectangles'] += weight*len(edges(left))*len(e)


def cube_families(n):
    return [tuple(x for x in range(1 << n) if mask >> x & 1)
            for mask in range(1, 1 << (1 << n))]


def archive():
    counts = Counter()
    for size in range(2, 9):
        for l, r in combinations_with_replacement(shapes(size), 2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(size, l, r):
                a, b = [tuple(sum(1 << k for k, col in enumerate(cols)
                                  if not (col[side] >> i & 1)) for i in range(size))
                        for side in (0, 1)]
                assert all(sum((x >> k) & 1 for x in a+b) == size for k in range(len(cols)))
                audit(a, b, counts)
    print('balanced catalogue', dict(counts), flush=True)


def physical():
    counts = Counter()
    for mask, weight, degree in six():
        f = rows(mask)
        if len(f) != 2*degree or any(sum(x >> i & 1 for x in f) != degree for i in range(6)):
            continue
        counts['families'] += weight
        for i, k in combinations(range(6), 2):
            u, v = 1 << i, 1 << k
            a = [x ^ u for x in f if x & (u | v) == u]
            b = [x ^ v for x in f if x & (u | v) == v]
            h = sum(x & (u | v) == (u | v) for x in f)
            assert len(a) == len(b) == degree-h
            if not a:
                counts['twin tags'] += weight
                continue
            j = len({x | y for x in a for y in b})
            assert j <= h
            audit(a, b, counts, weight, j)
    print('6-point physical, labelled multiplicities', dict(counts), flush=True)


if __name__ == '__main__':
    for n in range(1, 4):
        counts = Counter()
        families = cube_families(n)
        for a, b in product(families, repeat=2):
            audit(a, b, counts)
        print('all arbitrary ordered nonempty families', n, dict(counts), flush=True)
    for n in range(1, 5):
        counts = Counter()
        for a, b, common in mutual_pairs(n):
            assert {x | y for x in a for y in b} == common
            audit(a-common, b-common, counts, mixed=len(common))
        print('equal absorbing, pure inputs', n, dict(counts), flush=True)
    archive()
    physical()
