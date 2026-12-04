"""Enumerate labelled union-closed families on up to five points exactly once."""
from functools import lru_cache

def census(n):
    size = 1 << n
    upper = [sum(1 << (x | (1 << i)) for i in range(n) if not x & (1 << i))
             for x in range(size)]
    # When adding x in descending mask order, the union with an earlier
    # member is either x or an already-decided set. Future additions cannot fix it.
    @lru_cache(None)
    def blocked(x, present_above_x):
        return sum(1 << y for y in range(x)
                   if x | y != x and not present_above_x & (1 << (x | y)))

    powers = [N ** N for N in range(size + 1)]
    ker = [min((j * (size >> j) for j in range(1, n + 1) if N <= size >> j),
               default=n * size) for N in range(size + 1)]
    total = equal = bad = bad_61 = 0
    def visit(family, choices, N, score):
        nonlocal total, equal, bad, bad_61
        if N:
            total += 1
            equal += powers[N] == (1 << score)
            bad += powers[N] > (1 << score)
            bad_61 += n * N - score > ker[N]
        while choices:
            x = choices.bit_length() - 1
            bit = 1 << x
            choices ^= bit
            new_score = score + x.bit_count() + (family & upper[x]).bit_count()
            visit(family | bit, choices & ~blocked(x, family & supersets[x]), N + 1, new_score)

    supersets = [sum(1 << y for y in range(x + 1, size) if x | y == y)
                 for x in range(size)]
    visit(0, (1 << size) - 1, 0, 0)
    return total, equal, bad, bad_61

if __name__ == "__main__":
    expected = [(3, 2), (13, 5), (121, 14), (4959, 43), (2771103, 142)]
    print("points families equal_S1 fail_S1 fail_6.1")
    for n, pair in enumerate(expected, 1):
        counts = census(n)
        print(n, *counts)
        assert counts == (*pair, 0, 0)
