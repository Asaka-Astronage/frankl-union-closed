"""Exact finite checks of the two-ball fiber and union coding arguments."""
from collections import defaultdict
from itertools import combinations, product
from math import comb
from random import Random


def join_closure(generators):
    family = set()
    for row in generators:
        family.update({row} | {row | other for other in family})
    return frozenset(family)


def union(rows):
    result = 0
    for row in rows:
        result |= row
    return result


def grouped(rows, mask):
    cells = defaultdict(set)
    for row in rows:
        cells[row & ~mask].add(row & mask)
    return cells


def test_rectangle(family, a, b, r, s, check_images=True):
    arm = [{x for x in family if (x ^ c).bit_count() <= t} for c, t in ((a, r), (b, s))]
    p, q = map(union, arm)
    w = p & q
    for center, support, radius in ((a, p, r), (b, q, s)):
        assert (support & ~center).bit_count() <= radius * (len(family).bit_length() - 1)
    assert w.bit_count() <= (a & b).bit_count() + (r+s)*(len(family).bit_length()-1)
    cells = grouped(family, w)
    left, right = [set(grouped(pop, w)) for pop in arm]
    pair_keys = {g | h for g in left for h in right}
    assert len(pair_keys) == len(left)*len(right)
    if check_images:
        for g, h in product(left, right):
            assert all(x | y in cells[g | h] for x in cells[g] for y in cells[h])
    num_a, num_b = (sum(len(cells[g]) for g in keys) for keys in (left, right))
    cap = sum(len(cells[z]) for z in pair_keys)
    assert any(len(cells[g])*len(cells[h])*cap >= num_a*num_b*len(cells[g|h])
               for g, h in product(left, right))
    floor = (a | b).bit_count() - r-s-w.bit_count()
    assert all(z.bit_count() >= floor for z in pair_keys)
    return len(pair_keys)


def test_anchor(family, a, y, radius):
    rows = [x for x in family if (x ^ a).bit_count() <= radius]
    outside = grouped(rows, y)
    assert all((g|y) in family for g in outside)
    assert all((g|y).bit_count() >= (a|y).bit_count()-radius for g in outside)
    for inside in outside.values():
        additions = {x & ~a for x in inside}
        assert len(inside) <= 2**(a&y).bit_count()*len(additions)
        for k in (2, 3, 4):
            per_row = sum(comb(k*radius, j) for j in range(radius+1))
            assert len(additions)**k <= len(family)*per_row**k


def all_small(n):
    for mask in range(1, 1 << (1 << n)):
        f = frozenset(i for i in range(1 << n) if mask >> i & 1)
        if all(x|y in f for x,y in combinations(f,2)):
            yield f


def main():
    f = join_closure([3, 12, 7, 11])
    ball = {x for x in f if (x^3).bit_count() <= 1 and x&~12 == 3}
    assert 7 in ball and 11 in ball and 7|11 not in ball and 7|11 in f
    print('truncated fiber witness', sorted(f), 'cut', sorted(ball), 'join', 7|11)
    for n in range(1,5):
        families = anchors = rectangles = 0
        for f in all_small(n):
            families += 1
            for a,y in product(f, repeat=2):
                for r in range(n+1):
                    test_anchor(f, a, y, r)
                    anchors += 1
                    if n<=3 or r in (0,1):
                        for s in (range(n+1) if n<=3 else (0,1)):
                            test_rectangle(f, a, y, r, s)
                            rectangles += 1
        print('n', n, 'labeled nonempty union-closed families', families,
              'anchors', anchors, 'rectangles', rectangles, flush=True)
    rng = Random(20261130)
    for index in range(2000):
        n = rng.randrange(5, 18)
        f = join_closure(rng.sample(range(1 << n), rng.randrange(2, 12)))
        a,y = rng.choices(sorted(f),k=2)
        r,s = rng.randrange(n+1),rng.randrange(n+1)
        test_anchor(f,a,y,r)
        test_rectangle(f,a,y,r,s)
    print('random generator lists and rectangles', 2000)


if __name__ == '__main__':
    main()
