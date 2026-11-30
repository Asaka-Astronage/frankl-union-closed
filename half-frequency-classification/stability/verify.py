"""Independent small-support census. Run from this directory with Python >= 3.10."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
from math import comb


def unrestricted(bits):
    """Every union-closed subfamily of an ambient cube, including the empty family."""
    q = 1 << bits
    bad = [(1 << x | 1 << y, 1 << (x | y))
           for x, y in combinations(range(q), 2) if (x | y) not in (x, y)]
    return [f for f in range(1 << q)
            if all((f & pair) != pair or f & join for pair, join in bad)]


def census(n):
    # A and B are the lower and upper sections at the last point.
    q = 1 << (n - 1)
    sections = unrestricted(n - 1)
    patterns = [sum(1 << x for x in range(q) if x >> j & 1) for j in range(n - 1)]
    rows = {s: [x for x in range(q) if s >> x & 1] for s in sections}
    stats = {s: (s.bit_count(), tuple(s & p for p in patterns),
                 tuple((s & p).bit_count() for p in patterns)) for s in sections}
    result = Counter()
    for upper in sections:
        if not upper >> (q - 1) & 1:
            continue
        compatible = sum(1 << x for x in range(q)
                         if all(upper >> (x | y) & 1 for y in rows[upper]))
        b, upper_cols, upper_degrees = stats[upper]
        for lower in sections:
            if lower & ~compatible:
                continue
            a, lower_cols, lower_degrees = stats[lower]
            # Each signature consists of two column masks on the smaller cube.
            signatures = set(zip(lower_cols, upper_cols))
            signatures.add((0, upper))
            high = max([b] + [x+y for x, y in zip(lower_degrees, upper_degrees)])
            result[len(signatures), a+b, high] += 1
    return result


def model_counts(k):
    # Two independent fair bits suffice to realize every model on <=2 points.
    result = set()
    for labels in product((-1, 0, 1), repeat=k):
        counts = [0] * (1 << k)
        for bits in range(4):
            mask = sum(1 << i for i, label in enumerate(labels)
                       if label >= 0 and bits >> label & 1)
            counts[mask] += 1
        result.add(tuple(counts))
    return result


def local_check(n, table):
    targets = {k: model_counts(k) for k in (1, 2)}
    cells = {}
    for family in unrestricted(n):
        if not family >> ((1 << n)-1) & 1:
            continue
        rows = [x for x in range(1 << n) if family >> x & 1]
        columns = {tuple(x >> i & 1 for x in rows) for i in range(n)}
        m = len(rows)
        key = len(columns), m, max(map(sum, columns))
        maxima = cells.setdefault(key, [0, 0])
        for k in (1, 2):
            for window in combinations(columns, k):
                observed = Counter(sum(bit << j for j, bit in enumerate(bits))
                                   for bits in zip(*window))
                # TV = 1 - overlap; all model probabilities have denominator 4.
                overlap = max(sum(min(4*observed[a], m*t[a]) for a in range(1 << k))
                              for t in targets[k])
                numerator = 4*m - overlap
                if k == 1:
                    assert numerator % 2 == 0
                    numerator //= 2
                else:
                    numerator *= 2
                maxima[k-1] = max(maxima[k-1], numerator)
    assert cells == table, n


def main():
    table = {n: Counter() for n in range(6)}
    local = {n: {} for n in range(5)}
    for line in Path('census.out').read_text().splitlines()[1:]:
        mode, *values = line.split()
        if mode == 'all':
            n, r, m, h, count, a, b = map(int, values)
            if n <= 4:
                local[n][r, m, h] = [a, b]
            table[n][r, m, h] = count
    assert table[0] == Counter({(0, 1, 0): 1})
    for n in range(1, 6):
        if n <= 4:
            local_check(n, local[n])
        independent = census(n)
        assert independent == table[n], n
        edge = sum(count for (r, m, h), count in independent.items()
                   if r == n and 2*h-m == 1 and (1 << r)-m > 1 and 8*m >= 5*(1 << r))
        strict = sum(count for (r, m, h), count in independent.items()
                     if r == n and 2*h-m == 1 and (1 << r)-m > 1 and 8*m > 5*(1 << r))
        assert edge == (10 if n == 3 else 0) and strict == 0
        print(f'n={n}: {sum(independent.values())} families, {len(independent)} cells agree; '
              f'5/8 test inclusive={edge}, strict={strict}')
    total = sum(comb(5, n)*sum(t.values()) for n, t in table.items())
    assert total == 2771103
    print(f'nonempty families on ambient [5] including smaller supports: {total}')


if __name__ == '__main__':
    main()
