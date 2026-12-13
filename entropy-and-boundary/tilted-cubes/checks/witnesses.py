"""Finite witnesses for splitting and monotone measures. Coordinates start at zero."""

from collections import Counter
from fractions import Fraction as Q
from functools import cache
from itertools import permutations


@cache
def log2_floor(n):
    # Range reduction and the atanh series through degree 39. The omitted
    # natural-log tail is at most 2 z^41 / (41 (1-z^2)), z <= 1/3.
    def bounds(x):
        z = (x-1)/(x+1)
        low = sum(2*z**i/i for i in range(1, 41, 2))
        return low, low + 2*z**41/(41*(1-z*z))

    k = n.bit_length()-1
    lower, upper = bounds(Q(n, 1 << k))
    ln2_low, ln2_high = bounds(Q(2))
    scale = 10**14
    result = k + Q(int(scale*lower/ln2_high), scale)
    assert result <= k + upper/ln2_low < result + Q(1, scale)
    return result


def profile(rows, bits, order=None):
    # Prefix entropy by multiplicities. The log error in a prefix is <2e-14,
    # hence <4e-14 in its increment. All other arithmetic is rational.
    p = {b: Q(sum((x >> b) & 1 for x in rows), len(rows)) for b in bits}
    if order is None:
        order = sorted(bits, key=lambda b: (-p[b], b))
    y = {}
    prefix = previous = 0
    for b in order:
        prefix |= 1 << b
        counts = Counter(x & prefix for x in rows)
        entropy = log2_floor(len(rows)) - sum(
            count * log2_floor(count) for count in counts.values()
        ) / len(rows)
        y[b] = entropy-previous
        previous = entropy
    return p, y


def split(rows, pivot):
    def score(family):
        p, y = profile(family, range(4))
        return sum((2*p[i]-1)*y[i] for i in p)

    assert all((a | b) in rows for a in rows for b in rows)
    pieces = [[x for x in rows if (x >> pivot) & 1 == v] for v in (0, 1)]
    gap = score(rows) - sum(len(piece)*score(piece) for piece in pieces)/len(rows)
    assert gap < Q(-5, 100)
    print(f"Linear split at {pivot}, N={len(rows)}: {float(gap):+.8f}")


def bilinear():
    lower = {2, 7, 16, 18, 23, 26, 31, 72, 74, 79, 88, 90, 95, 104, 106, 109, 111, 120, 122, 125, 127}
    upper = {122, 127}
    for A, B in [(lower, lower), (lower, upper), (upper, upper)]:
        assert all((x | y) in B for x in A for y in B)
    bits = range(7)
    for rows in (lower, sorted(lower)+sorted(upper), upper):
        order = sorted(bits, key=lambda i: (-sum((x >> i) & 1 for x in rows), i))
        p, y = profile(lower, bits, order)
        q, z = profile(upper, bits, order)
        value = sum(p[i]*z[i] - (1-q[i])*y[i] for i in bits)
        if rows is upper:
            assert value >= -Q(1, 10**11)
        else:
            assert value < Q(-35, 1000)
        print(f"Q in order {order}: {float(value):+.8f}")


def weighted(H, seeds, n):
    assert all((a | b) in H for a in H for b in H)
    W = {x | y for x in H for y in seeds}
    assert all((x | y) in W for x in H for y in W)
    p, y = profile(H, range(n))
    s = sum(p[i]*y[i] for i in p)
    cost = sum(y[i]*sum(1 for x in W if not x & (1 << i)) for i in p)/len(W)
    first = log2_floor(len(W))/2 - cost
    second = s*log2_floor(len(W))/log2_floor(len(H)) - cost
    assert max(first, second) < Q(-4, 100)
    print(f"Weighted comparison, |W|={len(W)}: {float(first):+.8f}, {float(second):+.8f}")


def cycle():
    rows = {0}
    for i in range(5):
        edge = (1 << i) | (1 << ((i+1) % 5))
        rows |= {x | edge for x in rows}
    rows = sorted(rows)
    assert len(rows) == 17
    above = [sum(1 << j for j, y in enumerate(rows) if x | y == y) for x in rows]
    upsets = {0}
    for cone in above:
        upsets |= {U | cone for U in upsets}
    upsets.remove(0)
    masks = [sum(1 << j for j, y in enumerate(rows) if y & (1 << i)) for i in range(5)]
    assert all(m.bit_count() == 10 for m in masks)
    for m in masks:
        assert min(Q((U & m).bit_count(), U.bit_count()) for U in upsets) == Q(3, 7)
    def mean(U):
        return Q(sum((U & m).bit_count() for m in masks), 5*U.bit_count())
    assert min(map(mean, upsets)) == Q(10, 17)
    print(f"C5: {len(upsets)} nonempty upsets, single point 3/7, mixed 10/17")


def fence():
    edges = [(0, 1), (2, 1), (2, 3), (4, 3)]
    rows = [x for x in range(32) if all(not x & (1 << b) or x & (1 << a)
                                         for a, b in edges)]
    upsets = {frozenset()}
    for x in rows:
        cone = {y for y in rows if x | y == y}
        upsets |= {U | cone for U in upsets}
    proper = [U for U in upsets if 0 < len(U) < len(rows)]
    orders = [p for p in permutations(range(5)) if all(p.index(a) < p.index(b)
                                                        for a, b in edges)]
    assert (len(rows), len(proper), len(orders)) == (13, 39, 16)

    def gap(U, t, order):
        # Double the weights to handle t=3/2 with integer counts.
        w = {x: (int(2*t) if x in U else 2) for x in rows}
        total = sum(w.values())
        value = -Q(2*(len(rows)-len(U)), total)
        prefix = 0
        for j in order:
            mask = 1 << j
            p = Q(sum(w[x] for x in rows if x & mask), total)
            u = Q(sum(1 for x in U if x & mask), len(U))
            old, new = Counter(), Counter()
            for x in rows:
                old[x & prefix] += w[x]
                new[x & (prefix | mask)] += w[x]
            for x in rows:
                cost = log2_floor(old[x & prefix]) - log2_floor(new[x & (prefix | mask)])
                value += (p*Q(int(x in U), len(U)) - (1-u)*Q(w[x], total))*cost
            prefix |= mask
        return value

    bad = tuple(range(5))
    assert bad not in orders
    rejected = gap({x for x in rows if x & 1}, 50, bad)
    assert rejected < Q(-8, 100)
    best = min(gap(U, t, order) for U in proper for order in orders
               for t in [1, 1.5, 2, 4, 10, 50])
    assert best > Q(18, 1000)
    print(f"Fence: invalid extension {float(rejected):+.8f}, valid minimum {float(best):+.8f}")


if __name__ == "__main__":
    split([0, 1, 6, 7, 11, 14, 15], 1)
    split([0, 1, 2, 3, 4, 5, 6, 7, 9, 11, 13, 14, 15], 3)
    weighted({0, *range(32, 64)}, [16, 17, 24, 18], 6)
    weighted({0, 1, 3} | {7 | (x << 3) for x in range(16)}, [20, 18, 16], 7)
    bilinear()
    cycle()
    fence()
