"""Search Lambda_2 without prescribed trace, counting certified shortcuts."""
from itertools import combinations_with_replacement
from random import Random
import numpy as np


def closure(gens):
    rows = set()
    for g in gens:
        rows.update([g] + [x | g for x in rows])
    return sorted(rows)


def full_support(rows, n):
    cols = [sum(1 << k for k, x in enumerate(rows) if x >> j & 1) for j in range(n)]
    return 0 not in cols and len(set(cols)) == n


def blocks(rows, gens, n):
    columns = [sum(1 << k for k, g in enumerate(gens) if g >> i & 1) for i in range(n)]
    counts = {}
    for x in rows:
        under = sum(1 << k for k, g in enumerate(gens) if (g | x) == x)
        group = {}
        for i, column in enumerate(columns):
            if x >> i & 1:
                key = column & under
                group[key] = group.get(key, 0) | (1 << i)
        for b in group.values():
            counts[b] = counts.get(b, 0) + 1
    return counts


def best_pair(rows, gens, n):
    frequencies = [sum(x >> i & 1 for x in rows) for i in range(n)]
    top = max(frequencies)
    full = (1 << n) - 1
    for i, count in enumerate(frequencies):
        if count != top:
            continue
        bit = 1 << i
        # Differing by exactly the target point in one direction isolates it.
        for x in rows:
            if x & bit:
                for y in rows:
                    if x & ~y == bit:
                        return top/len(rows), (x, y), 'witness'
    local = blocks(rows, gens, n)
    cache = {}
    def contribution(b):
        if b not in cache:
            v = np.array([(b >> i) & 1 for i in range(n)])
            cache[b] = np.outer(v, v) / b.bit_count()
        return cache[b]
    best = -1.
    for y, z in combinations_with_replacement(rows, 2):
        pieces = (y & z, y & ~z, z & ~y, full & ~(y | z))
        matrix = np.zeros((n, n))
        for b, count in local.items():
            for piece in pieces:
                part = b & piece
                if part:
                    matrix += count * contribution(part)
        spec = np.linalg.eigvalsh(matrix)[-1] / len(rows)
        if spec > best:
            best, probes = spec, (y, z)
        if abs(best - top / len(rows)) < 1e-13:
            break
    return best, probes, 'matrix'


def run(check=None):
    rng = Random(20512)
    for n in range(10, 15):
        cache = {}
        counts = [0, 0]
        best = None
        for restart in range(4):
            while True:
                gens = [rng.randrange(1 << n) for _ in range(7)]
                rows = closure(gens)
                if len(rows) <= 55 and full_support(rows, n):
                    break
            current = 2
            for step in range(51):
                g = gens.copy()
                if step:
                    op = rng.randrange(3)
                    if op == 0 and len(g) > 2:
                        g.pop(rng.randrange(len(g)))
                    elif op == 1:
                        g.append(rng.randrange(1 << n))
                    else:
                        g[rng.randrange(len(g))] ^= 1 << rng.randrange(n)
                rows = closure(g)
                if len(rows) > 55 or not full_support(rows, n):
                    continue
                key = tuple(rows)
                if key not in cache:
                    val, probes, kind = best_pair(rows, g, n)
                    if check:
                        check(rows, n, val, probes)
                    cache[key] = val, kind
                val, kind = cache[key]
                counts[kind == 'matrix'] += 1
                if best is None or val < best[0]:
                    best = val, len(rows), sorted(g)
                if val <= current or rng.random() < .06:
                    current, gens = val, g
        print(n, 'proposals', sum(counts), 'distinct', len(cache),
              'matrix proposals', counts[1], 'best', best)


if __name__ == '__main__':
    run()
