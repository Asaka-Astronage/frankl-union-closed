"""Exact S1 and L4 tests for Wang's 36-point example and interval volumes."""
from fractions import Fraction
from itertools import product
from math import comb, prod
from families import hard_instances

sizes = (12, 12, 6, 6)

def belongs(a, b, c, d):
    # Two principal classes, their unions, and the cloned old member.
    if a == b == 12:
        return True
    if a == 12 and (d == 0 or c == d == 6):
        return True
    if b == 12 and (c == 0 or c == d == 6):
        return True
    return a == b == 0 and c == d == 6

def wang():
    N = weight = edges = 0
    incidence = [0] * len(sizes)
    for counts in product(*(range(k + 1) for k in sizes)):
        if not belongs(*counts):
            continue
        ways = prod(comb(k, v) for k, v in zip(sizes, counts))
        N += ways
        weight += ways * sum(counts)
        for block, v in enumerate(counts):
            incidence[block] += ways * v
            if v:
                parent = list(counts)
                parent[block] -= 1
                if belongs(*parent):
                    edges += ways * v
    degrees = [total // k for total, k in zip(incidence, sizes)]
    assert all(total == k * degree for total, k, degree in zip(incidence, sizes, degrees))
    assert (N, weight, edges) == (536447, 11375172, 4791936)
    assert degrees == [403326, 403326, 141279, 141279]
    assert weight + edges > 30 * N and N < 2**20
    needed = sum(sizes) + Fraction(2 * edges, N) - sum(
        k * (1 - Fraction(2 * deg, N))**2 for k, deg in zip(sizes, degrees))
    assert needed > 45
    print("Wang: members, size sum, internal edges, point degrees:", N, weight, edges, degrees)
    print("S1 holds; L4 would require 2 log2(N) > 45; in fact it is < 40.")

def intervals(family, n):
    # Count the whole interval even after observing an overlap.
    used = set()
    disjoint = True
    volume = 0
    for a in family:
        out = sum(1 << i for i in range(n) if not a & (1 << i) and (a | (1 << i)) not in family)
        volume += 1 << out.bit_count()
        extra = out
        while True:
            vertex = a | extra
            if vertex in used:
                disjoint = False
            used.add(vertex)
            if not extra:
                break
            extra = (extra - 1) & out
    return disjoint, volume

if __name__ == "__main__":
    wang()
    assert intervals({0, 3}, 2) == (False, 5)
    for name, family, n in hard_instances():
        disjoint, volume = intervals(family, n)
        print(name, "disjoint:", disjoint, "sum of interval sizes:", volume)
        if n in (8, 11):
            assert not disjoint and volume == {8: 239, 11: 2500}[n]
