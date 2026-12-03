"""Exact census of union-closed families, upper sets, and two-arm covers."""
from collections import Counter
from itertools import combinations, product
from math import comb
from operator import or_
from functools import reduce


def subsets(mask):
    part = mask
    while True:
        yield part
        if not part:
            return
        part = (part - 1) & mask


def below(x, y):
    return (x | y) == y


def join(rows):
    return reduce(or_, rows, 0)


def upper_sets(rows):
    current = {frozenset()}
    for x in rows:
        principal = frozenset(y for y in rows if below(x, y))
        current |= {ideal | principal for ideal in current}
    return current - {frozenset()}


def components(rows):
    remaining = set(rows)
    groups = []
    while remaining:
        seen = {remaining.pop()}
        frontier = seen.copy()
        while frontier:
            x = frontier.pop()
            linked = {y for y in remaining if below(x, y) or below(y, x)}
            seen.update(linked)
            frontier.update(linked)
            remaining -= linked
        groups.append(seen)
    return groups


def interval_data(rows, n):
    """Compute distances by decoding. Build cubes independently from covers."""
    distance, lifted = {}, {}
    for x in rows:
        greater = [v for v in rows if v != x and below(x, v)]
        covers = sorted(v for v in greater
                        if not any(w != v and below(w, v) for w in greater))
        for z in [x, *greater]:
            under = [v for v in rows if below(v, z)]
            local = [v for v in covers if below(v, z)]
            certs = set()
            for s in subsets(z ^ x):
                decoding = join(v for v in under if not v & s)
                hits = all(v & s for v in local)
                assert (decoding == x) == hits
                if hits:
                    certs.add(s)
            distance[x, z] = min(s.bit_count() for s in certs)
            cubes = []
            for s in certs:
                bits = [1 << i for i in range(n) if s >> i & 1]
                if any(s ^ bit in certs for bit in bits):
                    continue
                generators = {bit: next(v for v in local if v & s == bit)
                              for bit in bits}
                vertices = [(d, x | join(v for bit, v in generators.items() if bit & d))
                            for d in subsets(s)]
                assert all(v in rows and v & s == d and below(v, z) for d, v in vertices)
                cubes.append((s, vertices))
            lifted[x, z] = cubes
    return distance, lifted


def readable_counts(left, right, irreducibles):
    """Number of pure-row signatures determined by the mixed output alone."""
    fibers = {}
    for x, y in product(left, right):
        fibers.setdefault(x | y, []).append((x, y))
    sizes = []
    for index, side in enumerate((left, right)):
        readable = [q for q in irreducibles & side
                    if all(len({below(q, pair[index]) for pair in pairs}) == 1
                           for pairs in fibers.values())]
        sizes.append(len({tuple(below(q, x) for q in readable) for x in side}))
    assert sizes[0] * sizes[1] <= len(fibers)
    return sizes


def census(n):
    full = (1 << n) - 1
    counts = Counter()
    for code in range(1 << full, 1 << (full + 1)):
        rows = frozenset(x for x in range(full + 1) if code >> x & 1)
        if any(x | y not in rows for x, y in combinations(rows, 2)):
            continue
        counts['families'] += 1
        irreducibles = rows - {x | y for x, y in combinations(rows, 2)
                               if not below(x, y) and not below(y, x)}
        dist, lifted = interval_data(rows, n)
        for target in upper_sets(rows):
            counts['upper_sets'] += 1
            depth = {x: min(dist[x, z] for z in target if below(x, z)) for x in rows}
            outside = rows - target
            for t in range(n + 1):
                exceptional = sum(depth[x] <= t for x in outside)
                capacity = sum(comb(z.bit_count(), k) for z in target
                               for k in range(1, min(z.bit_count(), t) + 1))
                assert exceptional <= capacity
            for x in outside:
                for z in target:
                    if not below(x, z):
                        continue
                    counts['root_target'] += 1
                    for s, vertices in lifted[x, z]:
                        assert s.bit_count() >= depth[x]
                        for d, v in vertices:
                            assert depth[v] >= depth[x] - d.bit_count()
                            if d.bit_count() < depth[x]:
                                assert v in outside
                    if depth[x] >= 2:
                        counts['nontrivial_intervals'] += 1
            groups = components(outside)
            for flags in product((0, 1), repeat=len(groups)):
                left = set().union(*(g for g, f in zip(groups, flags) if not f))
                right = outside - left
                if len(left) != len(right) or len(left) + len(target) < 2:
                    continue
                a, b = left | target, right | target
                assert {x | y for x in a for y in b} == target
                counts['equal_mutual'] += 1
                fair = all(sum((x >> i) & 1 for arm in (a, b) for x in arm) == len(a)
                           for i in range(n))
                counts['balanced'] += fair
                counts['balanced_proper'] += bool(left) and fair
                counts['proper_equal_mutual'] += bool(left)
                if left:
                    sizes = readable_counts(left, right, irreducibles)
                    counts['both_readable'] += min(sizes) > 1
                    counts['either_readable'] += max(sizes) > 1
                for x, y in product(left, right):
                    if min(depth[x], depth[y]) < 2:
                        continue
                    z = x | y
                    t = min(depth[x], depth[y]) - 1
                    boxes = []
                    for root, side in ((x, left), (y, right)):
                        s, vertices = lifted[root, z][0]
                        bits = [1 << i for i in range(n) if s >> i & 1]
                        selected = join(bits[:t])
                        box = {v for d, v in vertices if below(d, selected)}
                        assert len(box) == 2**t and box <= side
                        boxes.append(box)
                    assert {u | v for u, v in product(*boxes)} == {z}
                    counts['pure_rectangles'] += 1
    print('n', n, ' '.join(f'{key}={counts[key]}' for key in (
        'families', 'upper_sets', 'root_target', 'nontrivial_intervals', 'equal_mutual',
        'proper_equal_mutual', 'balanced', 'balanced_proper', 'pure_rectangles', 'either_readable', 'both_readable')), flush=True)


if __name__ == '__main__':
    for size in range(1, 5):
        census(size)
