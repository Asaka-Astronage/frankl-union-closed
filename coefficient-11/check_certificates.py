"""Exact finite checks for the rooted trace certificates. Standard library only."""

from itertools import combinations


POINTS = (1, 2, 4)
S = 7


def families():
    for mask in range(1 << 8):
        family = frozenset(t for t in range(8) if mask & (1 << t))
        if S in family and all(a | b in family for a in family for b in family):
            yield family


def imbalance(family, point):
    return sum(1 if t & point else -1 for t in family)


def colours(family):
    return set(POINTS).intersection(family) if 0 in family else set()


def absorbs(family, active):
    return all(t | j in family for t in family for j in active)


def top_type(family):
    return {3, 5, 6, 7} <= family


def defect(family):
    return 3 * sum(t.bit_count() for t in family) - 4 * len(family)


def colour_charge(h, i):
    return sum(sum(bool(t & j) for t in h) for j in POINTS if j != i) - len(h)


def check_local(types):
    assert len(types) == 90
    ordinary = {frozenset((0, i, S)) for i in POINTS}
    assert {h for h in types if defect(h) == 0} == ordinary
    assert all(defect(h) >= 0 for h in types)
    assert min(defect(h) for h in types if top_type(h)) == 4
    assert all(defect(h) >= len(tuple(combinations(colours(h), 2)))
               + int(len(colours(h)) == 3) for h in types)

    def value(h, x):
        return ((1 + 2 * x) * len(h) + 9 * imbalance(h, 1)
                + 6 * (imbalance(h, 2) + imbalance(h, 4)))

    expected = {(0, 2, 7): -6, (0, 4, 7): -6, (0, 2, 6, 7): -2,
                (0, 4, 6, 7): -2, (0, 2, 4, 6, 7): -10}
    assert {tuple(sorted(h)): value(h, 0) for h in types if value(h, 0) < 0} == expected
    assert min(value(h, 1) for h in types) == 0
    assert min(value(h, 1) for h in types if top_type(h)) == 24
    assert [value({S}, x) for x in (0, 1)] == [22, 24]
    for i in POINTS:
        assert all(colour_charge(h, i) + defect(h) >= 0 for h in types if h not in ordinary)
        assert all(colour_charge(h, i) + defect(h) >= 4 for h in types if top_type(h))
        for h in types:
            if absorbs(h, POINTS):
                assert defect(h) >= 4 and colour_charge(h, i) + defect(h) >= 4
            if absorbs(h, set(POINTS) - {i}) and i not in colours(h):
                assert defect(h) >= 1 and colour_charge(h, i) + defect(h) >= 2
            if colours(h) == set(POINTS) - {i}:
                assert defect(h) >= 1 and colour_charge(h, i) + defect(h) >= 2


# Columns are D, alpha, a_in, a_out, lambda, fixed, top, loss, constant.
CERTIFICATES = (
    (8, 1, 3, 3, 0, 10, 8, 0, 12),
    (18, 2, 3, 6, 1, 18, 24, 10, 26),
    (42, 5, 9, 15, 2, 42, 66, 20, 74),
    (24, 3, 6, 6, 1, 24, 48, 10, 42),
)


def check_quotient(types):
    for s, row in enumerate(CERTIFICATES):
        D, alpha, a_in, a_out, lam, fixed, top, loss, constant = row
        K = set(POINTS[:s])

        def value(h, present):
            inner = sum((a_in if i in K else a_out) * imbalance(h, i) for i in POINTS)
            return (alpha + lam * (2 * len(K & present) - s)) * len(h) + inner

        shells = [h for h in types if any(absorbs(h, set(POINTS) - {i})
                                           for i in (K or {0}))]
        assert min(value(h, colours(h)) for h in types) == 0
        assert min(value(h, K) for h in shells) >= D
        if s:
            for i in K:
                own = [h for h in types if absorbs(h, set(POINTS) - {i})
                       and i not in colours(h)]
                assert min(value(h, K - {i}) for h in own) == D - loss
        assert value({S}, K) == fixed
        assert min(value(h, K) for h in types if top_type(h)) == top
        assert constant == 2 * fixed + 4 * lam * s - top + s * loss
        for i in POINTS:
            if i not in K:
                allowed = [h for h in types if absorbs(h, set(POINTS) - {i})
                           and i not in colours(h)]
                assert min(value(h, K) for h in allowed) == D - (6, 12, 24, 0)[s]
            mixed = [h for h in types if colours(h) == set(POINTS) - {i}]
            costs = ((2, 2), (8, 6), (22, 18), (14, 14))
            assert min(value(h, colours(h)) for h in mixed) == costs[s][int(i not in K)]
            assert value({0, i, S}, {i}) == 0


def matrix_rank(rows):
    """Integer Gaussian elimination, for the small incidence matrices below."""
    rows = [list(row) for row in rows]
    if not rows:
        return 0
    pivot_row = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(pivot_row, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[pivot_row], rows[pivot] = rows[pivot], rows[pivot_row]
        first = rows[pivot_row]
        for i in range(pivot_row + 1, len(rows)):
            if rows[i][j]:
                u, v = first[j], rows[i][j]
                rows[i] = [u * x - v * y for x, y in zip(rows[i], first)]
        pivot_row += 1
        if pivot_row == len(rows):
            break
    return pivot_row


def audit_example(rows, degree):
    from functools import reduce
    from operator import or_

    assert S in rows and all(a | b in rows for a in rows for b in rows)
    total = reduce(or_, rows)
    exterior = total ^ S
    bits = [1 << j for j in range(total.bit_length()) if (1 << j) & exterior]
    features = [sum(subset) for size in range(1, degree + 1)
                for subset in combinations(bits, size)]
    fibres = {x & exterior: set() for x in rows}
    for x in rows:
        fibres[x & exterior].add(x & S)
    ranks = []
    for size in (2, 3):
        for L in combinations(POINTS, size):
            targets = [B for B, h in fibres.items() if set(L) <= colours(h)]
            incidence = [[int(not B & I) for I in features] for B in targets]
            rank = matrix_rank(incidence)
            principal = {reduce(or_, disjoint) for I in features
                         if (disjoint := [B for B in targets if not B & I])}
            assert rank == len(principal)
            ranks.append(rank)
    singleton_fibres = sum(h == {S} for B, h in fibres.items() if B != exterior)
    lower = 4 * len(rows) + 5 * singleton_fibres + defect(fibres[exterior]) + sum(ranks)
    assert lower <= 3 * sum(sum(bool(row & i) for row in rows) for i in POINTS)
    return ranks, lower


def check_examples():
    from collections import Counter
    from fractions import Fraction
    from itertools import product

    three_rows = {0, S, 31}
    cyclic = {0, 31} | {31 ^ (1 << i) for i in range(5)}
    cyclic |= {sum(1 << ((i + j) % 5) for j in range(3)) for i in range(5)}
    assert len(cyclic) == 12 and all(sum(bool(x & (1 << i)) for x in cyclic) == 8
                                      for i in range(5))
    example89 = {S} | {(15 ^ u) << 3 | t for u in range(16) if u.bit_count() <= 2
                       for t in range(8)}
    assert len(example89) == 89
    for d, expected in ((1, ([4] * 4, 381)), (2, ([10] * 4, 405))):
        audit_example(three_rows, d)
        audit_example(cyclic, d)
        assert audit_example(example89, d) == expected
        # Clone the external column 8 of the 89-row example.
        cloned = {row | (128 if row & 8 else 0) for row in example89}
        assert audit_example(cloned, d) == expected

    def sample_signatures(rows, weights):
        dist = Counter()
        for x, y in product(weights, repeat=2):
            bits = tuple((bool(row & x), bool(row & y)) for row in rows)
            dist[bits] += weights[x] * weights[y]
        return dist

    rows = sorted(cyclic)
    new_rows = [row | (32 if row & 8 else 0) for row in rows]
    original = {1 << j: Fraction(1, 5) for j in range(5)}
    split = dict(original)
    split[8], split[32] = Fraction(1, 15), Fraction(2, 15)
    assert sample_signatures(rows, original) == sample_signatures(new_rows, split)


if __name__ == "__main__":
    all_types = list(families())
    check_local(all_types)
    check_quotient(all_types)
    print("90 fibre types, four-point certificate, four quotient certificates: OK")
    for h in all_types:
        assert 7 * sum(t.bit_count() for t in h) >= 12 * (len(h) - int(0 in h))
        if 0 not in h and any(absorbs(h, pair) for pair in combinations(POINTS, 2)):
            assert defect(h) >= 5
    check_examples()
    print("Three rows, cyclic example, split point weights, ranks through degree 2: OK")
