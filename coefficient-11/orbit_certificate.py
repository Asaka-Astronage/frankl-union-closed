"""Verify the final quotient-mask certificates using only integer arithmetic."""
from itertools import combinations_with_replacement, product
from math import comb, prod

from check_certificates import POINTS, S, absorbs, colours, families, imbalance, top_type
from finite_sieve import possible

# First mass, then three root imbalances, then three external group imbalances.
# All five profiles still needing this check have no all-colours class.
WEIGHTS = {
    (1, 5, 6): (7, 39, 24, 18, 1, 1, 1),
    (2, 4, 6): (60, 321, 237, 156, 10, 10, 9),
    (2, 5, 5): (8, 36, 24, 24, 1, 1, 1),
    (3, 4, 5): (8, 33, 27, 24, 1, 1, 1),
    (2, 5, 6): (9, 39, 27, 24, 1, 1, 1),
}


def dot(xs, ys):
    assert len(xs) == len(ys)
    return sum(x * y for x, y in zip(xs, ys))


def gap(n, M, missing, w, types):
    k = n - 3
    target = (M - k, -k, -k, -k, *((2 - k) * m for m in missing))
    lower = 0
    for b in product(*(range(m + 1) for m in missing)):
        omitted = {i for i, t, m in zip(POINTS, b, missing) if t < m}
        if not any(b):
            allowed = [frozenset({S})]
        elif b == missing:
            allowed = [h for h in types if top_type(h)]
        else:
            allowed = [h for h in types if not colours(h) & omitted]
            if sum(b) == sum(missing) - 1:
                allowed = [h for h in allowed if absorbs(h, set(POINTS) - omitted)]
            else:
                allowed.append(frozenset())
        cost = []
        for h in allowed:
            v = (len(h), *(imbalance(h, i) for i in POINTS),
                 *(len(h) * (2 * t - m) for t, m in zip(b, missing)))
            cost.append(dot(w, v))
        lower += prod(comb(m, t) for m, t in zip(missing, b)) * min(cost)
    assert w[0] > 0
    return lower - dot(w, target)


if __name__ == "__main__":
    types = list(families())
    for n in range(27, 52):
        M = 2 * (11 * n // 2)
        records = []
        for q in range(12, min((n - 3) // 2, (3 * n + 14) // 8) + 1):
            for missing in combinations_with_replacement(range(q + 1), 3):
                if not possible(n, M, q, missing):
                    continue
                assert sum(missing) == q and missing in WEIGHTS
                margin = gap(n, M, missing, WEIGHTS[missing], types)
                assert margin > 0, (n, q, missing, margin)
                records.append((q, missing, margin))
        print(n, records)
