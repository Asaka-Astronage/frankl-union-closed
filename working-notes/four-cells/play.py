"""Four marked cells and finite gluings, using integer counts throughout."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def marked_cells(family, i, j):
    return [[x for x in family if ((x >> i & 1), (x >> j & 1)) == bits]
            for bits in product(range(2), repeat=2)]


def small_families(n):
    # When a missing row is skipped all future supersets have larger indices.
    def visit(x, used, forced):
        if x == 1 << n:
            yield tuple(used)
            return
        if x not in forced:
            yield from visit(x + 1, used, forced)
        yield from visit(x + 1, used + [x], forced | {x | y for y in used})
    return visit(0, [], set())


def counts(h, b, edges, s, t):
    v = max(max(edge) for edge in edges) + 1
    z = [0, 0]
    agree = [0] * len(edges)
    for spins in product(range(2), repeat=v):
        eq = [spins[i] == spins[j] for i, j in edges]
        weight = h ** sum(eq) * b ** (len(edges) - sum(eq))
        z[spins[s] == spins[t]] += weight
        for i, match in enumerate(eq):
            if match:
                agree[i] += weight
    total = sum(z)
    return Fraction(z[1], total), [Fraction(x, total) for x in agree]


def main():
    tally, examples = Counter(), {}
    for n in range(2, 5):
        for family in small_families(n):
            if len(family) < 4 or len(family) % 2:
                continue
            m = len(family) // 2
            for i, j in combinations(range(n), 2):
                cells = marked_cells(family, i, j)
                h, b, c, d = map(len, cells)
                if h != d or b != c or h == 0 or h >= b:
                    continue
                scores = []
                for k in set(range(n)) - {i, j}:
                    deg = [sum(x >> k & 1 for x in cell) for cell in cells]
                    scores.append((deg[0] + deg[3] - h, deg[1] + deg[2] - b))
                key = (n, m, h, tuple(sorted(scores)))
                tally[key] += 1
                examples.setdefault(key, family)
    for key in sorted(tally):
        print("section", key, "count", tally[key], "first", examples[key])
    print("power h=1 b=2")
    for power in range(1, 9):
        print(power, Fraction(1, 1 + 2**power), 1 + 2**power)
    graphs = {
        "edge": ([(0, 1)], 0, 1),
        "path2": ([(0, 1), (1, 2)], 0, 2),
        "path3": ([(0, 1), (1, 2), (2, 3)], 0, 3),
        "triangle": ([(0, 1), (1, 2), (2, 0)], 0, 1),
        "square": ([(0, 1), (1, 2), (2, 3), (3, 0)], 0, 1),
        "parallel3": ([(0, 1)] * 3, 0, 1),
        "diamond": ([(0, 1), (1, 2), (0, 3), (3, 2), (0, 2)], 0, 2)
    }
    for name, (edges, s, t) in graphs.items():
        pair, fractions = counts(1, 2, edges, s, t)
        print(name, "terminals", pair, "edge agreement", *fractions)


if __name__ == "__main__":
    main()
