"""Integer necessary conditions for the quotient. No LP solver is needed."""

from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, lcm
from sys import argv

from check_certificates import CERTIFICATES


INDICES = (0, 1, 2)
# A quotient class whose missing colour is outside the chosen K.
UNMARKED_LOSS = (6, 12, 24, 0)
# A nonshell mixed target missing a class of colour j, for j in/out of K.
MIXED_COST = ((2, 2), (8, 6), (22, 18), (14, 14))


def subsets(indices):
    return [frozenset(subset) for k in range(len(indices) + 1)
            for subset in combinations(indices, k)]


@lru_cache(maxsize=4096)
def cheapest_patterns(free, sizes, count):
    """Return numerator and denominator of the minimum total observation cost."""
    denom = lcm(*sizes)
    bins = {}
    for overlaps in product(*(range(size + 1) for size in sizes)):
        cost = sum(t * (denom // size) for size, t in zip(sizes, overlaps))
        ways = 1 << free
        for size, t in zip(sizes, overlaps):
            ways *= comb(size, t)
        bins[cost] = bins.get(cost, 0) + ways
    remaining = count
    total = 0
    for cost, ways in sorted(bins.items()):
        used = min(remaining, ways)
        total += used * cost
        remaining -= used
        if remaining == 0:
            break
    assert remaining == 0
    return total, denom


def possible_states(n, M, q, missing, use_rank=True):
    active_all = q - sum(missing)
    budget = M // 2 - 5 * n + 6
    if active_all < 0 or q + 3 * active_all > budget:
        return
    cases = []
    for K in subsets([i for i in INDICES if missing[i]]):
        s = len(K)
        D, alpha, _, _, lam, fixed, _, _, constant = CERTIFICATES[s]
        outside = sum(missing[j] for j in INDICES if j not in K)
        slack = alpha * M - fixed * n + constant + UNMARKED_LOSS[s] * outside - D * q
        if slack < 0:
            return
        cases.append((K, s, lam, slack))
    multiple = {j for j in INDICES if missing[j] >= 2}
    for targets in subsets(sorted(multiple)):
        if q + 3 * active_all + len(targets) > budget:
            continue
        ordinary = [max(0, n - 2 - budget + 2 * missing[i] + 4 * active_all
                        + 2 * int(i in targets)) for i in INDICES]
        ranks = range(int(active_all > 0), active_all + 1) if use_rank else [active_all]
        for rank in ranks:
            lost_bits = active_all - rank
            if q + 3 * active_all + lost_bits + len(targets) > budget:
                continue
            if any(ordinary[i] > 2 ** (q - missing[i] - lost_bits) for i in INDICES):
                continue
            for K, s, lam, slack in cases:
                mixed = sum(MIXED_COST[s][0 if j in K else 1] for j in targets)
                full = (0, 6, 30, 24)[s] * rank if use_rank else 0
                residual = slack - mixed - full
                avoid = sum(min(ordinary[i] for i in INDICES if i != j)
                            for j in K & (multiple - targets))
                if residual < 3 * lam * avoid:
                    break
                scale = lcm(*(missing[j] for j in K))
                weight = 0
                for i in INDICES:
                    sizes = tuple(sorted(missing[j] for j in K if j != i))
                    free = q - missing[i] - sum(sizes) - lost_bits
                    num, den = cheapest_patterns(free, sizes, ordinary[i])
                    weight += num * (scale // den)
                if residual * scale < 6 * lam * weight:
                    break
            else:
                yield targets, rank


def possible(n, M, q, missing):
    return next(possible_states(n, M, q, missing), None) is not None


def first_survivor(n):
    # Larger M relaxes every cut used here. The underlying M must be even.
    M = 2 * (11 * n // 2)
    max_q = min((n - 3) // 2, (3 * n + 14) // 8)
    for q in range(12, max_q + 1):
        for missing in combinations_with_replacement(range(q + 1), 3):
            if possible(n, M, q, missing):
                return M, q, missing
    return None


if __name__ == "__main__":
    start, end = (map(int, argv[1:]) if len(argv) == 3 else (27, 51))
    for n in range(start, end + 1):
        print(n, first_survivor(n))
