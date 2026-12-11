"""Exact trace and avoidance checks for FL3-1. Run from the output directory."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import log2
import json


def subsets_of_size(n, k):
    return [sum(1 << i for i in indices) for indices in combinations(range(n), k)]


def tagged_family(r, k, allowed_missing):
    """Every tagged block must contain all but at most allowed_missing points."""
    states = []
    for i in range(r):
        local = []
        for bits in range(1 << k):
            word = bits << (r + k * i)
            local.append(word)
            if k - bits.bit_count() <= allowed_missing:
                local.append(word | (1 << i))
        states.append(local)
    tags = (1 << r) - 1
    return {sum(xs) for xs in product(*states) if any(x & tags for x in xs)} | {0}


def inspect_tagged(r, k, allowed_missing):
    rows = sorted(tagged_family(r, k, allowed_missing))
    n = r * (k + 1)
    tags = (1 << r) - 1
    rowset = set(rows)
    if len(rows) <= 100:
        assert all((a | b) in rowset for a in rows for b in rows)
    # Pack membership down columns to evaluate every transversal without scanning rows.
    absent = [int(''.join('1' if not a & (1 << i) else '0' for a in reversed(rows)), 2)
              for i in range(n)]
    def count_avoiding(mask):
        survivors = (1 << len(rows)) - 1
        for i in range(n):
            if mask & (1 << i):
                survivors &= absent[i]
        return survivors.bit_count()
    pairs = {p: count_avoiding(p) for p in subsets_of_size(n, 2)}
    assert all(count_avoiding(p) > 1 for p in subsets_of_size(n, r - 1))
    trans = [p for p in subsets_of_size(n, r) if count_avoiding(p) == 1]
    assert tags in trans
    if allowed_missing:
        assert trans == [tags]
    minimum = min(pairs.values())
    return dict(r=r, k=k, allowed_missing=allowed_missing, N=len(rows),
                trace_counts=sorted(Counter(a & tags for a in rows).items()),
                number_of_minimum_transversals=len(trans),
                tag_pair_avoid=sorted({v for p, v in pairs.items() if p & tags == p}),
                minimum_avoid=minimum,
                one_best_pair=[i for i in range(n) if next(p for p,v in pairs.items()
                                                           if v == minimum) & (1 << i)],
                mixed_pair_avoid=sorted({v for p, v in pairs.items() if (p & tags).bit_count() == 1}))


def enumerate_ground(n):
    """Enumerate every labelled union-closed family with full support once per convention."""
    top = (1 << n) - 1
    pair_masks = subsets_of_size(n, 2)
    def avoidance_mask(points):
        return sum(1 << row for row in range(1, top + 1) if not row & points)
    pairs = [avoidance_mask(p) for p in pair_masks]
    triples = [avoidance_mask(p) for p in subsets_of_size(n, 3)]
    quadruples = [avoidance_mask(p) for p in subsets_of_size(n, 4)]
    score = {}
    seen = 0
    def tally(f):
        nonlocal seen
        seen += 1
        if any(not (f & a) for a in pairs):
            return
        tau = 3 if any(not (f & a) for a in triples) else 4
        if tau == 4 and not any(not (f & a) for a in quadruples):
            return
        u = min((f & a).bit_count() for a in pairs)
        size = f.bit_count()
        for e in (0, 1):
            key = f'tau{tau}_empty{e}'
            entry = score.setdefault(key, dict(count=0, failures=0, max_num=0, max_den=1,
                                               maximizers=0, witness_nonempty_rows=[]))
            numerator, denominator = u + e, size + e
            entry['count'] += 1
            entry['failures'] += int(4 * numerator > denominator)
            cmp = numerator * entry['max_den'] - denominator * entry['max_num']
            if cmp > 0:
                q = Fraction(numerator, denominator)
                entry.update(max_num=q.numerator, max_den=q.denominator, maximizers=0,
                             witness_nonempty_rows=[a for a in range(1,top+1) if f & (1 << a)])
            if cmp >= 0:
                entry['maximizers'] += 1

    # Unions with earlier rows must already be present. When a union is
    # absent, the include branch would violate closure and can be skipped.
    conflicts = {}
    for a in range(1, top):
        conflicts[a] = [(1 << b, 1 << (a | b)) for b in range(a + 1, top)
                        if (a | b) != b]
    def visit(a, f):
        if not a:
            tally(f)
            return
        visit(a - 1, f)
        if all(not (b & f) or c & f for b, c in conflicts[a]):
            visit(a - 1, f | (1 << a))
    visit(top - 1, 1 << top)
    return dict(nonempty_row_systems=seen, strata=score)


def from_holes(palettes, n):
    """Intersect holes to union rows, and realize every union of singleton traces."""
    top = (1 << n) - 1
    hidden = top ^ 7
    rows = {0}
    for i, palette in enumerate(palettes):
        singletons = [(1 << i) | (hidden ^ mask) for mask in palette]
        old_rows = tuple(rows)
        rows.update(a | b for a in old_rows for b in singletons)
    return rows


def hole_audit(n, palettes):
    rows = from_holes(palettes,n)
    assert all(a | b in rows for a in rows for b in rows)
    results = []
    for empty in (False, True):
        family = rows if empty else rows - {0}
        counts = [sum(a & 7 == s for a in family) for s in range(8)]
        pairs = {p: sum(not (a & p) for a in family) for p in subsets_of_size(n,2)}
        assert min(pairs.values()) > int(empty)
        results.append(dict(empty=empty, N=len(family), trace_counts=counts,
                            best_avoid=min(pairs.values()),
                            best_masks=[p for p,u in pairs.items() if u==min(pairs.values())],
                            upper=sum(counts[s] for s in (3,5,6,7)),
                            tag_fail=all(4*pairs[p]>len(family) for p in (3,5,6))))
    return results


def hole_examples():
    x, xx, y, yy, z = [1 << i for i in range(3,8)]
    def powerset(mask):
        return [sub for sub in range(mask+1) if sub & mask == sub]
    small = hole_audit(8,[powerset(x|xx|z),powerset(y|yy|z),
                          [u|v for u in (0,x,xx) for v in (0,y,yy)]])
    cyclic = {}
    for k in range(1,5):
        blocks = [[1 << (3+i*k+j) for j in range(k)] for i in range(3)]
        palettes = [[sub | opt for sub in powerset(sum(blocks[i]))
                     for opt in [0]+blocks[(i+1)%3]] for i in range(3)]
        cyclic[k] = hole_audit(3+3*k,palettes)
    return dict(small=small,cyclic=cyclic)


def box_check():
    # Check all one-coordinate states; 0 absent, 1 free, 2 mandatory.
    exceptional = []
    for state in product(range(3), repeat=3):
        free = state.count(1)
        surviving = sum(2 not in (i,j) and 1 in (i,j) for i,j in combinations(state, 2))
        if surviving < free:
            exceptional.append(state)
            assert state.count(2) >= 2 or sorted(state) == [1,1,2]
    return exceptional


def small_member_rates():
    rates = {}
    for k in (1, 2, 3):
        top = (1 << k) - 1
        minimum = Fraction(1)
        for mask in range(1 << top):
            rows = {r for r in range(top) if mask & (1 << r)} | {top}
            if all((a | b) in rows for a in rows for b in rows):
                average = Fraction(sum(a.bit_count() for a in rows), k * len(rows))
                minimum = min(minimum, average)
        rates[k] = str(minimum)
    assert list(rates.values()) == ['1/2', '1/2', '4/9']
    return rates


def entropy_data():
    def h(p):
        return -p * log2(p) - (1-p) * log2(1-p)
    out = {}
    for k in (2, 3):
        lo, hi = 0., .5
        for _ in range(60):
            mid = (lo + hi) / 2
            if (1-mid)**k > mid:
                lo = mid
            else:
                hi = mid
        out[str(k)] = dict(crossover=(lo+hi)/2, change_at_p04=h(1-.6**k)-h(.4))
    for c in (Fraction(770181,2000000), Fraction(3888,10000)):
        out[str(c)] = str((1-c)**2)
    assert 109 * (-out['2']['change_at_p04']) > 3
    assert 110 * (-out['3']['change_at_p04']) > 3
    return out


if __name__ == '__main__':
    output = dict(exhaustive={n: enumerate_ground(n) for n in (3, 4, 5)},
                  tagged=[inspect_tagged(*args) for args in ((3,1,0),(3,2,0),(3,5,1),(4,1,0),(4,2,0))],
                  holes=hole_examples(), small_member_rates=small_member_rates(), box_deficit_states=box_check(), entropy=entropy_data())
    print(json.dumps(output, indent=2))
