"""Exact quotient-mask and neutral-pair certificates on the stated finite ranges."""

from fractions import Fraction
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, prod

from check_certificates import POINTS, S, absorbs, colours, families, imbalance
from finite_sieve import possible_states

TYPES = tuple(families())
# Mass, three internal and four group imbalances, number of proper full
# masks, and three numbers of mixed masks. The last four entries are <= 0.
LARGE_WEIGHTS = (
    (21, 69, 39, 39, 1, 0, 3, 3, -264, 0, -90, -90),
    (7, 24, 18, 18, 0, 1, 1, 1, -112, 0, -28, -28),
    (7, 39, 24, 18, 0, 1, 1, 1, 0, 0, 0, 0),
    (18, 81, 81, 54, 0, 3, 3, 2, 0, 0, 0, 0),
    (31, 90, 90, 51, 1, 3, 3, 4, -376, 0, 0, -112),
    (31, 99, 81, 51, 1, 0, 3, 4, -376, 0, -106, -126),
    (7, 24, 21, 15, 0, 1, 1, 1, -112, 0, -26, -30),
)

SMALL_WEIGHTS = (
    (4, 261, 208, 208, 19, -400, 51, 51, -400, 0, 0, 0),
    (7, 18, 18, 18, 1, 2, 2, 2, -64, 0, 0, 0),
    (15, 1500, 1500, 1032, 203, -1500, -1500, 438, -1500, 0, 0, 0),
)
WEIGHTS = LARGE_WEIGHTS + SMALL_WEIGHTS


def dot(x, y):
    assert len(x) == len(y)
    return sum(a * b for a, b in zip(x, y))


@lru_cache(maxsize=128)
def orbit_minima(q, missing):
    sizes = (q - sum(missing), *missing)
    lower = [0] * len(WEIGHTS)
    for b in product(*(range(m + 1) for m in sizes)):
        omitted = {i for i, t, m in zip(POINTS, b[1:], missing) if t < m}
        if not any(b):
            choices = ({S},)
        elif b == sizes:
            choices = (set(range(8)),)
        else:
            choices = [h for h in TYPES if not colours(h) & omitted]
            if sum(b) == q - 1:
                choices = [h for h in choices if absorbs(h, set(POINTS) - omitted)]
            else:
                choices.append(frozenset())
        vectors = []
        for h in choices:
            u = colours(h)
            mixed = tuple(int(u == set(POINTS) - {i} and t + 2 <= m)
                          for i, t, m in zip(POINTS, b[1:], missing))
            vectors.append((len(h), *(imbalance(h, i) for i in POINTS),
                            *(len(h) * (2 * t - m) for t, m in zip(b, sizes)),
                            int(len(h) == 8 and b != sizes), *mixed))
        c = prod(comb(m, t) for m, t in zip(sizes, b))
        for j, w in enumerate(WEIGHTS):
            lower[j] += c * min(dot(v, w) for v in vectors)
    return lower


def weight_gaps(n, q, missing, J, rank):
    M = 2 * (11 * n // 2)
    k = n - 3
    sizes = (q - sum(missing), *missing)
    target = (M - k, -k, -k, -k, *((2 - k) * m for m in sizes), rank,
              *(int(i in J) for i in range(3)))
    return [v - dot(w, target) for v, w in zip(orbit_minima(q, missing), WEIGHTS)]


def independence_caps():
    # A bit in the 64-bit word is one six-vertex subset that stays independent.
    all_masks = (1 << 64) - 1
    words = [all_masks]
    for i, j in combinations(range(6), 2):
        edge = (1 << i) | (1 << j)
        legal = sum(1 << t for t in range(64) if (t & edge) != edge)
        words += [word & legal for word in words]
    caps = [0] * 16
    for g, word in enumerate(words):
        caps[g.bit_count()] = max(caps[g.bit_count()], word.bit_count())
    return caps


def pair_costs(n, q, missing, J, rank, caps):
    assert rank == q - sum(missing) == 6 and all(missing)
    M = 2 * (11 * n // 2)
    b = M // 2 - 5 * n + 6
    assert b - q - 18 - len(J) < 4
    ordinary = [n - 2 - b + 24 + 2 * m + 2 * int(i in J) for i, m in enumerate(missing)]
    residual = 3 * M - 24 * n + 42 - 24 * q - 24 * rank - 14 * len(J)
    marginal = [Fraction(6, max(m for j, m in enumerate(missing) if j != i))
                for i in range(3)]
    costs = []
    for edges in product(range(16), repeat=3):
        if sum(edges) == 15:
            costs.append(sum(unit * max(0, g - caps[e])
                             for unit, g, e in zip(marginal, ordinary, edges)))
    best = min(costs)
    return residual, best


if __name__ == "__main__":
    assert all(w[0] > 0 and max(w[8:]) <= 0 for w in WEIGHTS)
    caps = independence_caps()
    for n in range(15, 40):
        M = 2 * (11 * n // 2)
        checked = 0
        for q in range(2, min((n - 3) // 2, (3 * n + 14) // 8) + 1):
            for missing in combinations_with_replacement(range(q + 1), 3):
                for J, rank in possible_states(n, M, q, missing):
                    # The effective neutral bits and other missing groups must
                    # encode at least n-2 distinct bases in each colour.
                    if n - 2 > 2 ** (rank + sum(missing) - max(missing)):
                        continue
                    assert max(weight_gaps(n, q, missing, J, rank)) > 0
                    checked += 1
        print(n, checked, "small-range orbit exclusions")
    for n in (52, 53):
        M = 2 * (11 * n // 2)
        count = 0
        survivors = []
        for q in range(12, min((n - 3) // 2, (3 * n + 14) // 8) + 1):
            for missing in combinations_with_replacement(range(q + 1), 3):
                for J, rank in possible_states(n, M, q, missing):
                    if max(weight_gaps(n, q, missing, J, rank)[:len(LARGE_WEIGHTS)]) > 0:
                        count += 1
                    else:
                        survivors.append((q, missing, J, rank))
        print(n, count, "orbit exclusions,", len(survivors), "remaining")
        for state in survivors:
            budget, required = pair_costs(n, *state, caps)
            assert required > budget
            print(n, state, budget, required)

    # The listed relaxations leave this integer profile at the next n.
    profile = (12, (1, 1, 4), frozenset({2}), 6)
    q, missing, J, rank = profile
    assert (J, rank) in set(possible_states(54, 594, q, missing))
    assert max(weight_gaps(54, *profile)) == -44
    assert pair_costs(54, *profile, caps) == (82, Fraction(111, 2))
    print("54: selected profile passes the listed cuts")
