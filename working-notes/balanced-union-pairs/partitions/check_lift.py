"""Check the finite word construction, exact score repair, and grid controls."""
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
import sys

from check_sections import mutual_pairs


def regular(rows, n):
    return len({sum(x >> i & 1 for x in rows) for i in range(n)}) == 1


def pack(word, d):
    return sum(x << (i * d) for i, x in enumerate(word))


def torus(k, depth):
    points = list(product(range(k), range(k), range(depth)))
    index = {p: i for i, p in enumerate(points)}
    shifts = [[index[((a+x) % k, (b+y) % k, (c+z) % depth)] for a,b,c in points]
              for x,y,z in points]
    return points, shifts


def punctured(arm, shifts, r):
    t = len(shifts)
    rows = set(product(arm, repeat=t))
    for translate in shifts:
        for choices in product(arm, repeat=r):
            word = [0]*t
            for j in range(1,t):
                word[translate[j]] = choices[(j-1) % r]
            rows.add(tuple(word))
    return rows


def check_unions(left, right, common, n):
    if n <= 12:
        assert {x | y for x in left for y in right} == common
        assert all(x | y in arm for arm in (left,right) for x in arm for y in arm)
        return
    # The subset zeta transform counts ordered input pairs under each output.
    # Inversion recovers all three OR convolutions, including zero coefficients.
    def transform(values, sign):
        for i in range(n):
            step = 1 << i
            for base in range(step, len(values), 2*step):
                for v in range(base,base+step):
                    values[v] += sign*values[v-step]
        return values
    down = [transform([int(x in arm) for x in range(1 << n)], 1) for arm in (left,right)]
    for i,j,target in ((0,0,left),(1,1,right),(0,1,common)):
        frequencies = transform([u*v for u,v in zip(down[i],down[j])], -1)
        assert min(frequencies) >= 0
        assert {x for x, count in enumerate(frequencies) if count} == target
        assert sum(frequencies) == (len(left),len(right))[i]*(len(left),len(right))[j]


def lift(arms, common, d, k, depth, r, b):
    points, shifts = torus(k, depth)
    t = len(points)
    assert depth < b <= t//k and t-t//k >= 2
    left, right = arms
    full = (1 << d) - 1
    m, c = len(left), len(common)
    alphabet = left | right | {0}
    p, q = [{pack(word,d) for word in punctured(arm, shifts, r)} for arm in arms]
    horizontal = [[i for i, pos in enumerate(points) if pos[0] == h] for h in range(k)]
    vertical = [[i for i, pos in enumerate(points) if pos[1] == h] for h in range(k)]
    first = horizontal[0][:b]
    transposed = [points.index((points[i][1],points[i][0],points[i][2])) for i in first]
    cores = {sum(1 << tr[i] for i in core) for tr in shifts for core in (first,transposed)}
    high = set()
    for word in product(alphabet, repeat=t):
        tops = sum(1 << i for i,x in enumerate(word) if x == full)
        if sum(x not in common for x in word) <= 2 or any(h & tops == h for h in cores):
            high.add(pack(word,d))
    parts = [[sum(full << (d*i) for i in ids) for ids in partition]
             for partition in (horizontal,vertical)]
    low = [{x for x in high if any(x != h and x | h == h for h in bands)} for bands in parts]
    assert not (low[0] & low[1]) and not ((p | q) & (low[0] | low[1]))
    assert len(low[0]) == len(low[1])
    target = high - low[0] - low[1]
    a, bb = (p | high)-low[1], (q | high)-low[0]
    assert a & bb == target and len(a) == len(bb)
    check_unions(a, bb, target, d*t)
    assert len(p) == len(q) == m**t + t*m**r
    paired_degree = sum(x & 1 for arm in arms for x in arm)
    before = len(p) - (m**(t-1) + (t-1)*m**(r-1)) * paired_degree
    for i in range(t*d):
        assert len(p) - sum(x >> i & 1 for arm in (p,q) for x in arm) == before
    after, = {len(a) - sum(x >> i & 1 for arm in (a,bb) for x in arm) for i in range(t*d)}
    assert abs(before-after) <= len(high)
    assert regular(target, t*d) and regular(a | bb,t*d)
    upper = sum(comb(t,i)*(len(alphabet)-c)**i*c**(t-i) for i in range(3))
    assert len(high) <= upper + len(cores)*len(alphabet)**(t-b)
    alternatives = []
    for arm, other, parts_here in ((a,bb,parts[0]),(bb,a,parts[1])):
        assert all(h in target for h in parts_here)
        counts = [sum((x | h) == h for x in arm-other) for h in parts_here]
        assert min(counts) >= m**(t//k-b)-1
        alternatives.extend(counts)
    full_core = {pack(word,d) for arm in arms for word in product(arm,repeat=t)}
    previous = full_core
    for h in range(1,k):
        layer = {x for x in full_core if sum(x & mask == mask for mask in parts[0]) >= h}
        def band_count(letters):
            return sum(comb(k,l)*(letters**(t//k)-1)**(k-l) for l in range(h,k+1))
        assert len(layer) == 2*band_count(m)-band_count(c)
        assert layer <= previous and layer <= target and regular(layer,d*t)
        assert all(x | y in layer for x in layer for y in layer)
        previous = layer
    assert len(a)-m**t <= t*m**r+len(high)
    return len(a),len(target),before,after,min(alternatives)


def word_census():
    # Small independent tests of the inherited one-blank step on actual
    # balanced arms. A common top in the initial alphabet is unnecessary here.
    for k,depth,r in ((2,1,2),(2,2,3)):
        _, shifts = torus(k,depth)
        rows = [{pack(w,3) for w in punctured(arm,shifts,r)} for arm in ({1,3},{4,6})]
        t = len(shifts)
        deficit, = {len(rows[0])-sum(x >> i & 1 for arm in rows for x in arm) for i in range(3*t)}
        assert len(rows[0]) == len(rows[1]) == 2**t+t*2**r and deficit == 2**r
        print('balanced one-blank', t,r,len(rows[0]),deficit)
    # On <=3 original points enumerate all empty-free, equal, regular G,I
    # inputs. The nontrivial word construction is larger than its seed.
    counts = Counter()
    for d in (2,3):
        for left,right,common in mutual_pairs(d):
            if 0 in left | right or not all(regular(f,d) for f in (left | right,common)):
                continue
            counts['regular bases'] += 1
            # At t=4 the common stratum "two exceptional slots" can reach the
            # intersection of two bands only if at most one slot is nonblank;
            # here that would already give three exceptional slots.
            lift((left,right),common,d,2,1,2,2)
            counts[f'{4*d} physical points'] += 1
    print('word census; all regular bases, relaxed balance', dict(sorted(counts.items())))
    for k,depth,r,b in [(2,2,3,3),(3,1,3,2)]:
        print('torus; k,depth,r,b / a,j,deficit before/after, pure per band',
              (k,depth,r,b),lift(({1,3},{2,3}),{3},2,k,depth,r,b))


def repair_scores():
    prior = Path(__file__).resolve().parent.parent / '../two-arm-bounds'
    sys.path.insert(0, str(prior))
    from verify_exact_balance import clone_cluster, coarse_orbits
    clusters = [clone_cluster(s) for s in range(43)]
    for n in range(2, 9):
        base = 378*n-38
        reachable = set()
        previous = base
        accepted = []
        for r in range(2, n+1):
            for orbit in coarse_orbits(n, r):
                step = 42*len(orbit)-2*len(orbit)*r//n
                assert 0 < step <= 42*n
                reachable.update(range(previous, previous+42*n+1))
                previous += step
                accepted.append(orbit)
        reachable.update(range(previous, previous+42*n+1))
        assert reachable == set(range(base, previous+42*n+1))
        # Materialize the last orbit and all its predecessors, plus a nonzero
        # residue. Uniformity and down-closure are checked on actual clone bits.
        holes = set()
        for i in range(n):
            switched = (13*i+7) % 43
            holes.update(sum(1 << (42*i+j) for j in s) for s in clusters[switched])
        for orbit in accepted:
            for u in orbit:
                holes.update(sum(1 << (42*i+j) for i in u) for j in range(42))
        degree, = {sum(x >> i & 1 for x in holes) for i in range(42*n)}
        assert len(holes)-2*degree == previous + sum((13*i+7) % 43 for i in range(n))
        for x in holes:
            mask = x
            while mask:
                bit = mask & -mask
                assert (x ^ bit) in holes or x == bit
                mask ^= bit
        print('repair', n, 'all target scores', base, previous+42*n,
              'materialized holes', len(holes), 'degree', degree)


def boundary_model(k, bits):
    sectors = [((1 << (2*bits))-1) << (2*bits*i) for i in range(k)]
    x_bits = sum(((1 << bits)-1) << (2*bits*i) for i in range(k))
    full = sum(sectors)
    def cube(mask):
        sub = mask
        while True:
            yield (full ^ mask) | sub
            if not sub:
                return
            sub = (sub-1) & mask
    left0, right0 = set(cube(x_bits)), set(cube(full ^ x_bits))
    anchor_joins = {sum(h for i, h in enumerate(sectors) if flags >> i & 1)
                    for flags in range(1, 1 << k)}
    common = anchor_joins | {h | x for h in anchor_joins for x in left0 | right0}
    left, right = left0 | common, right0 | common
    d = 1 << bits
    assert len(common) == 2*(d**k-(d-1)**k) + 2**k-3
    assert len(left) == len(right) == len(common)+(d-1)**k
    assert left & right == {x | y for x in left for y in right} == common
    assert all(x | y in arm for arm in (left, right) for x in arm for y in arm)
    excess, = {sum(x >> i & 1 for arm in (left,right) for x in arm)-len(left)
               for i in range(2*bits*k)}
    assert excess > 0
    print('unbalanced partition model', k, bits, 'a,j,excess',len(left),len(common),excess)


if __name__ == "__main__":
    word_census()
    repair_scores()
    for k in (2,3,4):
        for bits in (1,2):
            boundary_model(k, bits)
