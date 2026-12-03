"""Exhaust mixed-row tests, retaining the labelled orbit counts of the earlier census."""
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


def submasks(mask):
    part = mask
    while True:
        yield part
        if not part:
            break
        part = (part - 1) & mask


def union(f):
    out = 0
    for row in f:
        out |= row
    return out


def fibers(f, mask):
    result = defaultdict(list)
    for row in f:
        result[row & mask].append(row)
    return result


def inspect(f, n, weight, stats):
    full = (1 << n) - 1
    fair = [1 << i for i in range(n) if 2 * sum(bool(x & (1 << i)) for x in f) == len(f)]
    globally = len(fair) == n
    if n == 6 and not globally:
        return
    stats['families'] += weight
    if len(fair) < 2:
        return
    hmin = min(sum((x & (i | j)) == (i | j) for x in f) for i,j in combinations(fair,2))
    for i,j in combinations(fair,2):
        tags = i | j
        data = full ^ tags
        D,A,B,H = [[x & data for x in f if x & tags == t] for t in (0,i,j,tags)]
        if not A:
            continue
        h = len(H)
        assert len(D) == h and len(A) == len(B)
        M = {a | b for a in A for b in B}
        assert M <= set(H)
        active = set(D + A + B)
        readable = 0
        for b in (1 << z for z in range(n) if data & (1 << z)):
            missing = [r for r in M if not r & b]
            if missing:
                r = union(missing)
                assert r in M and all(bool(x & b) == bool(x & ~r) for x in active)
                readable |= b
            if b not in fair:
                continue
            d1 = sum(bool(x & b) for x in D)
            for U,V in ((A,B),(B,A)):
                v0 = sum(not x & b for x in V)
                overlap = sum(bool(x & b) for x in U+H)
                assert overlap - h == v0 - d1
                if h == hmin:
                    assert v0 >= d1
                if not v0:
                    for x in U:
                        if x & b:
                            assert sum(not x & ~y for y in U) + len(M) + d1 <= h
        for keep in submasks(data):
            stocks = fibers(M, keep)
            extra = [r for values in stocks.values() for r in values if r != union(values)]
            assert len(stocks) + len(extra) == len(M)
            stats['projections'] += weight
            if globally and h == hmin:
                stats['all_fair_min'] += weight
            for label,U in (('D',D),('A',A),('B',B)):
                for u,F in fibers(U,keep).items():
                    if len(F) < 2:
                        continue
                    var = union(F) ^ (full ^ union(full ^ x for x in F))
                    good = [x for x in F if sum(not x & ~y for y in U) > h - len(M)]
                    eligible = [r for r in extra if not u & ~r]
                    codes = {x: tuple(bool(x & ~r) for r in eligible) for x in F}
                    # Recover every distinguishable pattern of readable physical points.
                    assert len({(codes[x], x & readable) for x in F}) == len(set(codes.values()))
                    if globally and label == 'D' and h == hmin:
                        assert not var & ~readable
                        stats['all_fair_min_D_multifibers'] += weight
                    if globally and label != 'D':
                        assert len({codes[x] for x in good}) == len(good)
                    if var & ~readable:
                        stats['unreadable_multifibers'] += weight
                        continue
                    assert len(set(codes.values())) == len(F)
                    irreducibles = 0
                    for x in F:
                        larger = [y for y in F if x != y and not x & ~y]
                        if larger and (full ^ union(full ^ y for y in larger)) in larger:
                            irreducibles += 1
                    assert len(eligible) >= irreducibles
                    stats['readable_multifibers'] += weight
                    stats['irred_stronger_than_ceillog'] += weight * (irreducibles > (len(F)-1).bit_length())
                    stats['irred_tight'] += weight * (irreducibles == len(eligible))
            if not globally or h != hmin:
                continue
            top = union(D)
            coatoms = [z for z in D if z != top and not any(
                z != y and y != top and not z & ~y for y in D)]
            witness = []
            for z in coatoms:
                bit = (top ^ z) & -(top ^ z)
                a = z | next(x for x in A if not x & bit)
                b = z | next(x for x in B if not x & bit)
                assert a in A and b in B and (a | b) in M and bit & ~(a | b)
                witness.append((a,b))
            assert all(not top & ~(a | b) for k,(a,_) in enumerate(witness)
                       for l,(_,b) in enumerate(witness) if k != l)
            stats['crown_order_ge_two'] += weight * (len(witness) >= 2)


def main():
    for n in range(2,7):
        stats = Counter()
        for mask,weight,_ in (census(n) if n<6 else six()):
            f = rows(mask)
            if f[-1] == (1 << n)-1:
                inspect(f,n,weight,stats)
        print(n, dict(sorted(stats.items())), flush=True)


if __name__ == '__main__':
    main()
