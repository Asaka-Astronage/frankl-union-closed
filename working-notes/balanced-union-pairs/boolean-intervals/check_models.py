"""Audit two simultaneous outputs, the saved balanced list, and the grid obstruction."""
from collections import Counter
from itertools import combinations_with_replacement, product
from pathlib import Path
import sys

from check_intervals import below, interval_data, join, subsets, upper_sets


def floors(rows, size):
    # The greatest contained row is also the numeric maximum.
    return [max((x for x in rows if below(x, u)), default=-1) for u in range(1 << size)]


def depths(target, floor):
    costs = {}
    for z in target:
        for s in subsets(z):
            x = floor[z ^ s]
            if x >= 0:
                costs[x] = min(costs.get(x, 1 + z.bit_count()), s.bit_count())
    return costs


def small_meets():
    for n in range(1, 4):
        count = Counter()
        full = (1 << n) - 1
        for code in range(1 << full, 1 << (full + 1)):
            rows = {v for v in range(full + 1) if code >> v & 1}
            if any(x | y not in rows for x, y in product(rows, repeat=2)):
                continue
            floor = floors(rows, n)
            dist, lifted = interval_data(rows, n)
            for target in upper_sets(rows):
                meets = {floor[z & w] for z, w in combinations_with_replacement(target, 2)} - {-1}
                count['systems'] += 1
                count['enlarged'] += len(meets) > len(target)
                k = depths(meets, floor)
                for x in rows:
                    assert k[x] == min(dist[x, m] for m in meets if below(x, m))
                    for z, w in combinations_with_replacement(target, 2):
                        if not below(x, z & w):
                            continue
                        m = floor[z & w]
                        count['triples'] += 1
                        for s, vs in lifted[x, m]:
                            for d, v in vs:
                                if d.bit_count() < k[x]:
                                    assert v not in target and below(v, z & w)
                                    assert k[v] >= k[x] - d.bit_count()
        print('two meets', n, dict(count))


def catalog():
    old = Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'
    sys.path.insert(0, str(old))
    from check_small_shapes import column_systems, shapes
    for a in range(2, 9):
        count = Counter()
        for l, r in combinations_with_replacement(shapes(a), 2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(a, l, r):
                n = len(cols)
                arms = [{sum(1 << i for i, c in enumerate(cols) if not c[side] >> row & 1)
                         for row in range(a)} for side in (0, 1)]
                left, right = arms
                target = {x | y for x in left for y in right}
                rows = left | right | target
                assert all(len(arm) == a and all(x | y in arm for x, y in product(arm, repeat=2))
                           for arm in arms)
                assert all(sum((x >> i) & 1 for arm in arms for x in arm) == a for i in range(n))
                floor = floors(rows, n)
                k = depths(target, floor)
                meets = {floor[z & w] for z, w in combinations_with_replacement(target, 2)} - {-1}
                kk = depths(meets, floor)
                count['all'] += 1
                count['mutual'] += target == left & right
                count['one_absorbs'] += target <= left or target <= right
                count['compressed'] += len(target) < a
                for key, cost in [('one', k), ('two', kk)]:
                    d = min(max(cost[x] for x in arm) for arm in arms)
                    count[key + '_positive_cube'] += d >= 2
                    count[key + '_two_directions'] += d >= 3
                assert all(kk[x] <= k[x] for x in rows)
        print('balanced catalog', a, dict(count), flush=True)


def grid(k):
    blocks = [((1 << k) - 1) << (k * i) for i in range(4)]
    universe = join(blocks)
    bands = [blocks[0] | blocks[1], blocks[2] | blocks[3]]
    columns = [blocks[0] | blocks[2], blocks[1] | blocks[3]]
    left, right = [{universe ^ h for strip in strips for h in subsets(strip)}
                   for strips in (bands, columns)]
    target = left & right
    rows = left | right
    a, j = len(left), len(target)
    assert a == len(right) == 2 * 4**k - 1 and j == 4 * 2**k - 3
    assert {x | y for x, y in product(left, right)} == target
    assert all(x | y in arm for arm in (left, right) for x, y in product(arm, repeat=2))
    assert all(universe ^ (1 << i) in target for i in range(4 * k))
    assert all(sum((x >> i) & 1 for x in arm) == a - 2**(2*k - 1)
               for arm in (left, right) for i in range(4*k))
    physical = {z & w for z, w in combinations_with_replacement(target, 2)}
    # Intersections may use cells on opposite corners. Their internal meet has
    # no lower row in that case, as verified by the floor below.
    def internal(v):
        if v in rows:
            return v
        candidates = [x for x in rows if below(x, v)]
        return max(candidates, default=-1)
    assert {internal(v) for v in physical} - {-1} == rows
    local_depths = []
    for x in left:
        # Every singleton addition toward a shared endpoint is possible, so a
        # decoding set must exclude each such addition.
        root_depth = min((z ^ x).bit_count() for z in target if below(x, z))
        for i in range(4*k):
            assert x | (1 << i) in left
        h = universe ^ x
        band = next(b for b in bands if below(h, b))
        assert root_depth == min((h & c & band).bit_count() for c in columns)
        local_depths.append(root_depth)
    print('grid good roots per arm', k,
          [sum(d > t for d in local_depths) for t in range(k)])
    occurrences = Counter()
    for h0, h1 in product(subsets(columns[0]), subsets(columns[1])):
        x = universe ^ ((h0 | h1) & bands[0])
        y0, y1 = universe ^ h0, universe ^ h1
        assert ((x | y0) & (x | y1)) == x
        occurrences[x] += 1
    assert set(occurrences.values()) == {4**k} and len(occurrences) == 4**k
    print('grid', k, 'n', 4*k, 'a', a, 'j', j, 'degree_per_arm', a-2**(2*k-1),
          'two_meets', len(rows), 'coupled_triples', sum(occurrences.values()),
          'j^3<a^2', j**3 < a*a)


if __name__ == '__main__':
    small_meets()
    catalog()
    for size in range(1, 5):
        grid(size)
