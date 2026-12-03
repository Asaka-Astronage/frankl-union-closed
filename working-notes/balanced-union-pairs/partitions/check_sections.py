"""Enumerate labelled mutually absorbing pairs and verify projected cell bounds."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache
from math import prod
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "boolean-intervals"))
from check_intervals import components, upper_sets


def mutual_pairs(n):
    full = (1 << n) - 1
    for flags in range(1 << full, 1 << (full + 1)):
        rows = {x for x in range(full + 1) if flags >> x & 1}
        if any(x | y not in rows for x, y in combinations(rows, 2)):
            continue
        for common in upper_sets(rows):
            pieces = components(rows - common)
            for select in product((False, True), repeat=len(pieces)):
                left = set().union(*(p for p, keep in zip(pieces, select) if keep))
                right = rows - common - left
                if len(left) != len(right) or len(left) + len(common) < 2:
                    continue
                yield left | common, right | common, set(common)


def entropy_numerator(rows, selected):
    # Entropy of a uniform row restricted to selected is
    # log2(len(rows)) - log2(this integer)/len(rows).
    counts = Counter(x & selected for x in rows)
    return prod(v**v for v in counts.values())


def audit_three_blocks(rows, anchors, j):
    full = anchors[0] | anchors[1] | anchors[2]
    m = len(rows)
    singles = prod(entropy_numerator(rows, h) for h in anchors)
    pairs = prod(entropy_numerator(rows, full ^ h) for h in anchors)
    # m*DTC = log2(m**m / pairs), DTC=sum H(ij)-2H(123).
    # m*TC = log2(m**(2*m) / singles); TC <= 2*DTC.
    assert pairs <= m**m
    assert pairs**2 <= singles
    assert singles <= m**(2*m)
    assert m**(3*m) <= j**(3*m)*pairs


def disjoint_matching(family):
    rows = sorted(family)

    @lru_cache(None)
    def best(mask):
        if not mask:
            return ()
        bit = mask & -mask
        i = bit.bit_length()-1
        rest = mask ^ bit
        result = best(rest)
        for j in range(i+1,len(rows)):
            if rest >> j & 1 and not rows[i] & rows[j]:
                candidate = ((rows[i],rows[j]),) + best(rest ^ (1 << j))
                if len(candidate) > len(result):
                    result = candidate
        return result

    return best((1 << len(rows))-1)


def verify(left, right, common, n, totals, all_traces):
    rows = left | right
    assert {x | y for x in left for y in right} == common == left & right
    a = len(left)
    balanced = all(sum(bool(x & (1 << i)) for arm in (left, right) for x in arm) == a
                   for i in range(n))
    totals['pairs'] += 1
    totals['balanced'] += balanced
    for family, opponent in ((left,right),(right,left)):
        for y, z in combinations(opponent-common, 2):
            if y & z:
                continue
            assert all(((x | y) & (x | z)) == x for x in family)
            totals['pure disjoint pairs, both sides'] += 1
        # For each fixed mask, chain-rule weights form a feasible fractional
        # transversal after scaling by log(|family|/|common|) when positive.
        if len(common) < a:
            pre = [entropy_numerator(family,(1 << i)-1) for i in range(n+1)]
            for y in opponent:
                numerator = prod(pre[i] for i in range(n) if y >> i & 1)
                denominator = prod(pre[i+1] for i in range(n) if y >> i & 1)
                assert numerator*len(common)**a >= denominator*a**a
                totals['cover rows'] += 1
    full = (1 << n) - 1
    match_left, match_right = [disjoint_matching(side-common) for side in (left,right)]
    if match_left and match_right:
        seen = set()
        for xs,ys in product(match_left,match_right):
            orientations = [(x,y) for x in xs for y in ys if 4*(full ^ (x|y)).bit_count() >= n]
            x,y = min(orientations)
            xx, = (v for v in xs if v != x)
            yy, = (v for v in ys if v != y)
            code = (x|y, xx|y, x|yy)
            assert (code[0]&code[1],code[0]&code[2]) == (y,x) and code not in seen
            seen.add(code)
        tail = sum(4*(full ^ z).bit_count() >= n for z in common)
        assert len(seen) <= tail*len(common)**2
        totals['systems with pure matchings on both sides'] += 1
        totals['decoded pairs of matching edges'] += len(seen)
    masks = range(full + 1) if all_traces else [0, *(1 << i for i in range(n))]
    for k in range(2, n + 1):
        # Every disjoint nonempty list has at most n entries. Enumerate by points
        # for the small census, by row pairs/triples in the larger diagnostic.
        for anchors in combinations(sorted(common - {0}), k):
            union = 0
            for h in anchors:
                if union & h:
                    break
                union |= h
            else:
                totals[f'disjoint{k}'] += 1
                totals[f'partition{k}'] += union == full
                totals[f'balanced{k}'] += balanced
                if k == 3 and union == full:
                    for family in (left,right,rows):
                        audit_three_blocks(family,anchors,len(common))
                        totals['entropy triples'] += 1
                for x in rows:
                    assert ((x | anchors[0]) & (x | anchors[1])) == x
                for s in masks:
                    g = Counter(x & s for x in rows)
                    j = Counter(x & s for x in common)
                    for pattern, count in g.items():
                        images = [{x | h for x in rows if x & s == pattern} for h in anchors]
                        bound = prod(j[pattern | (h & s)] for h in anchors)
                        assert all(v <= common for v in images)
                        assert count**(k - 1) <= prod(map(len, images)) <= bound
                        totals['cells'] += 1
                    if balanced and s.bit_count() == 1:
                        assert g[0] == a - j[0] and g[s] == a - j[s]
                        if union & s:
                            assert (a - j[0])**(k-1) <= j[s] * j[0]**(k-1)


def catalog():
    sys.path.insert(0, str(ROOT / "../fiber-entropy/finite-probes"))
    from check_small_shapes import column_systems, shapes
    totals = Counter()
    for a in range(2, 9):
        for l, r in combinations_with_replacement(shapes(a), 2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(a, l, r):
                arms = [{sum(1 << j for j, c in enumerate(cols) if not (c[side] >> i & 1))
                         for i in range(a)} for side in (0, 1)]
                left, right = arms
                common = {x | y for x in left for y in right}
                totals['representations'] += 1
                if common == left & right:
                    verify(left, right, common, len(cols), totals, True)
    print("saved <=7 points, 2..8 rows", dict(sorted(totals.items())))


if __name__ == "__main__":
    for size in range(1, 5):
        totals = Counter()
        for left, right, common in mutual_pairs(size):
            verify(left, right, common, size, totals, True)
        print("full labelled", size, dict(sorted(totals.items())), flush=True)
    catalog()
