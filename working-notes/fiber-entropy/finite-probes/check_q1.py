#!/usr/bin/env python3
"""Restricted zeta ranks on exact fair families and balanced pairs."""
from collections import defaultdict, Counter
from functools import cache
from itertools import combinations
from math import log
from check_f1 import census, copies, rows, six


def degrees(f, n):
    return tuple(sum((x >> i) & 1 for x in f) for i in range(n))


def binary_rank(columns):
    pivots = {}
    for v in columns:
        while v:
            k = v.bit_length() - 1
            if k not in pivots:
                pivots[k] = v
                break
            v ^= pivots[k]
    return len(pivots)


def covers(a):
    differences = {}
    for x in a:
        upper = [z for z in a if z != x and (x | z) == z]
        differences[x] = [z ^ x for z in upper
                          if not any(w != z and (w | z) == z for w in upper)]
    return differences


def side(a, b, j, n):
    by_row = covers(a)
    identifiable = {x for x, increments in by_row.items()
                    if any(all(d & ~y for d in increments) for y in b)}
    assert all((y | max(b)) == max(b) for y in b)
    frequencies = degrees(b, n)
    certified = set()
    for x, increments in by_row.items():
        active = [d for d in increments if (d | max(b)) == max(b)]
        costs = [min(frequencies[i] for i in range(n) if d >> i & 1) for d in active]
        if not costs or sum(costs) < len(b) + len(costs) - 1:
            certified.add(x)
    assert certified <= identifiable
    floors = set()
    for z in j:
        below = [x for x in a if x | z == z]
        # Union-closure makes the last (numeric maximum) the largest under inclusion.
        assert below and all(x | max(below) == max(below) for x in below)
        floors.add(max(below))
    assert floors == identifiable
    if n <= 6:
        zeta = [sum(1 << i for i, x in enumerate(a) if x | s == s)
                for s in range(1 << n) if any(y | s == s for y in b)]
        assert binary_rank(zeta) == len(identifiable)
    fixed = max(len({x | y for x in a}) for y in b)
    disjoint = sum(any(not (x & y) for y in b) for x in a)
    assert max(fixed, disjoint) <= len(identifiable) <= len(j)
    return fixed, disjoint, len(identifiable)


def metrics(a, b, n):
    j = {x | y for x in a for y in b}
    i = {x & y for x in a for y in b}
    both = list(zip(side(a, b, j, n), side(b, a, j, n)))
    fixed, disjoint, rank = map(max, both)
    ad = (len(a) * len(b) + len(i) - 1) // len(i)
    assert ad <= len(j)
    return fixed, disjoint, ad, rank, len(j)


class PairCounts:
    def __init__(self):
        self.counts = Counter()
        self.worst = (float("inf"),)
        self.gain = (-999,)
        self.gain_control = (-999,)

    def add(self, a, b, n, weight, values):
        fixed, disjoint, ad, rank, j = values
        m = len(a)
        controls = max(fixed, disjoint, ad)
        assert m == len(b) and m >= 1
        labels = {"all": True, "rank>fixed": rank > fixed,
                  "rank>fixed,disjoint": rank > max(fixed, disjoint),
                  "rank>all_controls": rank > controls, "rank=a": rank == m,
                  "rank<a": rank < m, "J=rank": j == rank,
                  "rank^3<=a^2": rank**3 <= m*m,
                  "all_controls^3<=a^2<rank^3": controls**3 <= m*m < rank**3}
        for label, yes in labels.items():
            self.counts[label] += weight * yes
        if m > 1:
            exponent = log(rank) / log(m)
            self.worst = min(self.worst, (exponent, m, a, b, values))
        self.gain = max(self.gain, (rank - fixed, a, b, values))
        self.gain_control = max(self.gain_control, (rank - controls, a, b, values))

    def show(self, label):
        print(label, dict(self.counts), flush=True)
        print("  worst exponent; a-size,A,B,(fixed,disjoint,AD,rank,J)", self.worst)
        print("  largest raw gain over anchor", self.gain)
        print("  largest gain over all controls", self.gain_control)


def balanced(n, recs):
    """Group first by sorted degrees of orbit reps, then realize labelled B."""
    by_key = defaultdict(list)
    for mask, weight, _ in recs:
        a = tuple(rows(mask))
        deg = degrees(a, n)
        if len(a) >= 2 and max(deg) < len(a):
            assert min(deg) > 0  # full support in this archive
            by_key[len(a), tuple(sorted(deg))].append((mask, weight, deg))

    @cache
    def matching_images(key):
        indexed = defaultdict(list)
        for mask, weight, _ in by_key.get(key, ()):
            images = copies(mask, n)
            assert len(images) == weight
            for image in images:
                b = tuple(rows(image))
                indexed[degrees(b, n)].append(b)
        return indexed

    summaries = PairCounts()
    for (m, signature), candidates in list(by_key.items()):
        needed = (m, tuple(m - v for v in reversed(signature)))
        if needed not in by_key:
            continue
        for mask, weight, deg in candidates:
            a = tuple(rows(mask))
            for b in matching_images(needed).get(tuple(m - v for v in deg), []):
                result = metrics(a, b, n)
                summaries.add(a, b, n, weight, result)
    summaries.show((n, "balanced nonconstant coordinates, labelled ordered pairs"))


def fair(n, recs):
    summaries = PairCounts()
    fam_count = tags = twins = equal_cells = small_overlap = 0
    for mask, weight, degree in recs:
        f = rows(mask)
        if len(f) != 2 * degree or min(degrees(f, n)) != degree:
            continue
        fam_count += weight
        for i, j in combinations(range(n), 2):
            tags += weight
            xy = (1 << i) | (1 << j)
            a = tuple(x ^ (1 << i) for x in f if (x & xy) == 1 << i)
            b = tuple(x ^ (1 << j) for x in f if (x & xy) == 1 << j)
            h = sum((x & xy) == xy for x in f)
            assert len(a) == len(b) == degree - h
            if not a:
                twins += weight
                continue
            equal_cells += weight * (h == len(a))
            small_overlap += weight * (h < len(a))
            values = metrics(a, b, n)
            assert values[-1] <= h
            summaries.add(a, b, n, weight, values)
    assert twins + summaries.counts['all'] == tags
    print("fair n,families,all designated unordered pairs,twins,h=a>0,h<a",
          n, fam_count, tags, twins, equal_cells, small_overlap)
    summaries.show((n, "true fair, non-twin designated pairs"))


def explicit():
    # Old 12-coordinate balanced pair in PROOF_pair_tests.md, both sides have 11 rows.
    a = (14, 93, 43, 39, 95, 47, 479, 4031, 127, 511, 4095)
    b = (2048, 1792, 3072, 2752, 1968, 3840, 3776, 4016, 4032, 4080, 4095)
    for arm in (a,b):
        assert {x | y for x in arm for y in arm} == set(arm)
    assert all(p + q == len(a) for p,q in zip(degrees(a,12),degrees(b,12)))
    print("12 points historical balanced pair", metrics(a,b,12))

    seed_a = (1,3,5,6,7,31,63)
    seed_b = (24,32,40,48,56,62,63)
    loss_a = (3,4,5,6,7,27,31)
    loss_b = (0,8,16,24,27,28,31)
    for name, left, right, n, swap in (
        ("strict gain", seed_a, seed_b, 6, False),
        ("rank loss", loss_a, loss_b, 5, True),
    ):
        l2, r2 = (right,left) if swap else (left,right)
        aa = tuple(x | y << n for x in left for y in l2)
        bb = tuple(x | y << n for x in right for y in r2)
        result = metrics(aa,bb,2*n)
        assert all(p + q == len(aa) for p,q in zip(degrees(aa,2*n),degrees(bb,2*n)))
        print(name, "base, direct product check", metrics(left,right,n), result)



if __name__ == "__main__":
    for n in range(1, 6):
        recs = list(census(n))
        fair(n, recs)
        balanced(n, recs)
    fair(6, six())
    explicit()
