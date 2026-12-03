"""Small exhaustive incidence checks and integer binomial rate certificates."""
from itertools import combinations, permutations
from collections import Counter
from math import comb
from fractions import Fraction as Q


def four_cell_frames(rows, h, switch):
    # Fixed composition on each arm. Independent permutations of the lists,
    # sampling distinct indices without replacement within an arm.
    d = h // 2
    main = rows - h
    assert 2*d == h and 0 < switch < main // 2
    x, y = d + main - switch, d + switch
    def miss(a, k):
        return Q(comb(a,k), comb(rows,k))
    def survivor(k,l):
        return miss(x,k)*miss(y,l)+miss(y,k)*miss(x,l)-2*miss(d,k)*miss(d,l)
    pure = Q(main,rows)
    off = survivor(1,1)
    assert all(survivor(k,0) < pure for k in range(2,rows+1))
    assert max(survivor(k,l) for k in range(1,rows+1)
               for l in range(1,rows+1)) == off
    print(f'four-cell list={rows}, rare={h}/{rows}, switched={switch}: '
          f'one arm={pure}, two indices={survivor(2,0)}, cross maximum={off}')


def actual_cell_schedules():
    # This six-row family realizes every cell-union size in the four-letter
    # table. Only its two marked points are fair.
    cells = [{0}, {5,13}, {10,14}, {15}]
    assert all({x | y for x in cells[u] for y in cells[v]} == cells[u | v]
               for u in range(4) for v in range(4))
    def tables(letters):
        schedules = set(permutations(letters))
        columns = []
        for mask in range(64):
            hist = Counter()
            for order in schedules:
                signature = 0
                for i,letter in enumerate(order):
                    if mask & 1 << i:
                        signature |= letter
                hist[signature] += 1
            columns.append(hist)
        return columns, len(schedules)
    left,n = tables((0,1,1,1,2,3))
    right,k = tables((0,2,2,2,1,3))
    assert n == k == 120
    def large_count(a,b):
        return sum(u*v for x,u in a.items() for y,v in b.items() if x | y in (1,2))
    same = max(large_count(a,right[0]) for m,a in enumerate(left) if m.bit_count()>=2)
    mixed = max(large_count(a,b) for a in left[1:] for b in right[1:])
    assert same < (2*n*k)//3 and Q(mixed,n*k) == Q(7,18)
    print(f'actual six-row polarized cells: all 16 products exact, {n*k} schedule frames, '
          f'3969 nonempty mixed subsets, maximum={mixed}/{n*k}')


def critical_pair_bounds(m):
    # Use only the rational certified lower bound Gamma >= 11/4.
    upper = (m+1)//2
    for h in range(1,upper+1):
        b = m-h
        if h >= b or b**(11*(b-h)) <= h**(11*(b-h)) * m**(4*m):
            first = h
            break
    for h in range(1,upper+1):
        b = m-h
        if h >= b or b**(11*b*b-4*m*b) <= h**(11*b*b+4*m*h):
            second = h
            break
    assert second >= first
    print(f'm={m}, necessary joint counts at Gamma >= 11/4: binomial={first}, four cells={second}')


def lattice_and_small_rows(rows, width):
    if 0 not in rows or any(2 * sum((x >> i) & 1 for x in rows) != len(rows)
                            for i in range(width)):
        return 0, 0
    columns = [tuple((x >> i) & 1 for x in sorted(rows)) for i in range(width)]
    reps = [columns.index(c) for c in dict.fromkeys(columns)]
    F = {sum(((x >> i) & 1) << j for j, i in enumerate(reps)) for x in rows}
    n = len(reps)
    top = (1 << n) - 1
    assert len(F) == len(rows) and all((top ^ (1 << i)) in F for i in range(n))
    checked = covered = 0
    for i, j in combinations(range(n), 2):
        tags = (1 << i) | (1 << j)
        zero = {x for x in F if not x & tags}
        both = {x for x in F if x & tags == tags}
        meet = 0
        for x in zero:
            meet |= x
        assert meet in F and {x for x in F if not (x & ~meet)} == zero
        assert len(zero) == len(both)
        checked += 1
        small = {x for x in zero if x.bit_count() in (1, 2)}
        cleared = 0
        for x in small:
            assert all((y & ~x) in F for y in F)
            cleared |= x
        if cleared == meet:
            outside = {x & ~cleared for x in F}
            assert F == {x | y for x in outside for y in zero}
            assert 4 * len(both) == len(F)
            covered += 1
    return checked, covered


def shell_switch(s, prime):
    # On each affine line place a rectangular array, then interchange its
    # rows and columns. The global lower skeleton is counted symbolically.
    r = s + 1
    length = r * (r + 1)
    points = length * prime
    assert prime >= length and all(prime % a for a in range(2, int(prime**.5)+1))
    degrees = [0] * points
    for k in range(length):
        for v in range(prime):
            line = [a * prime + (v + k * a) % prime for a in range(length)]
            for i in line:
                degrees[i] += 1
            a = [frozenset(line[t*(r+1):(t+1)*(r+1)]) for t in range(r)]
            b = [frozenset(line[t::r+1]) for t in range(r+1)]
            base = {x - {i} for x in a for i in x}
            assert not base.intersection(b) and len(base) == length
            assert all(sum(i in h for h in a) == sum(i in h for h in b) == 1
                       for i in line)
            assert all(sum(i in h for h in base) == r for i in line)
            assert len(b) == len(a)+1
    assert min(degrees) == max(degrees) == length
    first = sum(comb(points,j) for j in range(1,s+1)) + points*(length+r)
    misses = sum(comb(points-1,j-1) for j in range(1,s+1)) + length*(r+1)
    if s == 2:
        # One full 156-point clone group, including all mandatory pairs.
        base = {frozenset(c) for j in (1,2) for c in combinations(range(points),j)}
        for k in range(length):
            for v in range(prime):
                line = [a*prime+(v+k*a)%prime for a in range(length)]
                for t in range(r):
                    a = frozenset(line[t*(r+1):(t+1)*(r+1)])
                    base.add(a)
                    base.update(a-{i} for i in a)
        assert len(base) == first
        assert all(h-{i} in base for h in base if len(h)>1 for i in h)
        freq = [0]*points
        for h in base:
            for i in h:
                freq[i] += 1
        assert min(freq) == max(freq) == misses
    print(f'shell s={s}: clone group={points}, base holes={first}, '
          f'degree={misses}, consecutive score offsets=0..{points}')


def minimum_surgery(n):
    # A regular small model with a two-row Boolean lower interval and with
    # its minimum distinct from the global empty row.
    top = (1 << n)-1
    holes = {sum(1<<i for i in q) for s in range(3) for q in combinations(range(n),s)}
    holes.update(sum(1<<((j+i)%n) for i in range(3)) for j in range(n))
    F = {top ^ a for a in holes}
    tags = 5
    Z = sorted((x for x in F if not x & tags),key=int.bit_count)
    assert len(Z)==2 and Z[0] & Z[1] == Z[0]
    f = sum(x&1 for x in F)
    assert all(sum((x>>j)&1 for x in F)==f for j in range(n))
    def clone(x):
        return sum(3 << (2*j) for j in range(n) if x >> j & 1)
    old = {clone(x) for x in F if x!=Z[0]} | {0}
    full = clone(top)
    added = {full^(1<<k) for k in range(2*n) if not clone(Z[0]) >> k & 1}
    new = old | added
    assert len(new)==len(F)+len(added) and all(x | y in new for x in new for y in new)
    assert all(sum((x >> k)&1 for x in new)==f+len(added)-1 for k in range(2*n))
    assert {x for x in new if not x & 17} == {0,clone(Z[1])}
    print(f'minimum replacement n={n}: M={len(F)}, f={f}, added={len(added)}, '
          f'repaired M={len(new)}, f={f+len(added)-1}, 00 chain preserved')


def pair_joins(rows, width):
    M = len(rows)
    if M % 2:
        return 0
    fair = [i for i in range(width) if 2 * sum(x >> i & 1 for x in rows) == M]
    m = M // 2
    if m < 2:
        return 0
    rare = set()
    for i, j in combinations(fair, 2):
        counts = [sum(((x >> i & 1) + 2 * (x >> j & 1) == k) for x in rows)
                  for k in range(4)]
        assert counts[0] == counts[3] and counts[1] == counts[2]
        s = counts[3]
        assert s >= 1
        if 3 * s < m:
            rare.add((i, j))
        A = [x for x in rows if not (x >> i & 1) and x >> j & 1]
        B = [x for x in rows if x >> i & 1 and not (x >> j & 1)]
        target = [x for x in rows if (x >> i & 1) and (x >> j & 1)]
        assert len(A) == len(B) == m - s
        assert all(x | y in target for x in A for y in B)
    assert all(not {(i,j),(i,k),(j,k)} <= rare for i,j,k in combinations(fair,3))
    assert 4 * len(rare) <= len(fair)**2
    return len(rare)


def small_families(d):
    # Start with just two designated fair points. Filtering by the complete
    # pair-count table is far cheaper than checking joins of every subfamily.
    universe = range(1 << d)
    cells = [[x for x in universe if x & 3 == tag] for tag in range(4)]
    counts = [0, 0, 0]
    lattice = covered = 0
    negative = Counter()
    for core in range(1,len(cells[0])+1):
        for arm in range(len(cells[1])+1):
            if core+arm<2:
                continue
            options = [list(combinations(cell, size))
                       for cell,size in zip(cells,(core,arm,arm,core))]
            for a in options[0]:
                for b in options[1]:
                    for c in options[2]:
                        for e in options[3]:
                            rows = set(a+b+c+e)
                            if any(x | y not in rows for x in rows for y in rows):
                                continue
                            counts[0] += 1
                            if core<arm:
                                negative[core+arm,core] += 1
                            if all(2*sum(x>>i&1 for x in rows) == len(rows) for i in range(d)):
                                counts[1] += 1
                            counts[2] += pair_joins(rows, d)
                            n_lattice, n_covered = lattice_and_small_rows(rows, d)
                            lattice += n_lattice
                            covered += n_covered
    print(f'd={d}: union-closed with designated fair pair / all fair / rare fair-pair incidences',*counts)
    print(f'  distinct coatom pairs / lower supports covered by 1- or 2-rows: {lattice} / {covered}')
    print(f'  negative designated pairs by (m,h): {dict(sorted(negative.items()))}')


def binomial_kl(m, c, blocks):
    # Tail threshold = 1-c/m. Both row counts and the KL multiplier are
    # integers after clearing the denominator m, including its logarithm.
    assert 0 < 2*c < m and blocks % m == 0
    threshold = (m-c) * blocks // m
    tail = sum(comb(blocks,j)*c**j*(m-c)**(blocks-j) for j in range(threshold,blocks+1))
    factor = (m-c)**((m-2*c)*blocks)
    assert tail**m * factor <= (m**blocks)**m * c**((m-2*c)*blocks)
    # First binomial term matches the Chernoff exponent to one polynomial.
    assert ((blocks+1)*tail)**m * factor >= (m**blocks)**m * c**((m-2*c)*blocks)
    print(f'm={m} c={c} blocks={blocks}: growing cone rows={tail}, directed exponent bracket verified')


def polarized_arms(d):
    # Both tagged points are fair. The remaining points are deliberately
    # unconstrained to obtain a negative-correlation example for unit checks.
    group = (1 << d)-1
    old = group | group << d
    rows = {0, 3 | old << 2}
    for s in range(group+1):
        rows.add(1 | (group | (s << d)) << 2)
        rows.add(2 | ((group << d) | s) << 2)
    assert all(x|y in rows for x in rows for y in rows)
    rare = pair_joins(rows, 2*d+2)
    assert rare == int(d >= 2)
    print(f'orientation blocks={d} rows={len(rows)} joint rows=1 rare edges={rare}')


def polarized_lattice(u):
    # All coatoms, an actual Boolean 00 fibre and exactly fair marked points.
    # The two arms have high frequency on their other data coordinates.
    d = (2*u).bit_length()
    free = 2*u-3*d
    assert free >= 0
    data = (1 << (2*u))-1
    side = (1 << u)-1
    holes = [0]+[1 << j for j in range(2*u)]
    pair_holes = ((1 << i) | (1 << j) for i,j in combinations(range(2*u),2))
    while len(holes) < (1 << d):
        holes.append(next(pair_holes))
    zero = set(range(1 << d))
    both = {data ^ a for a in holes}
    cells = [zero, {side | (t << u) for t in range(1 << u)},
             {(side << u) | t for t in range(1 << u)}, both]
    if u <= 8:
        assert all(all(x | y in cells[i | j] for x in a for y in b)
                   for i,a in enumerate(cells) for j,b in enumerate(cells))
    assert all(data ^ (1 << j) in both for j in range(2*u))
    assert data in cells[1] and data in cells[2]
    old = 2*((1 << u)+(1 << d))
    occurrences = [sum((x >> j) & 1 for cell in cells for x in cell)
                   for j in range(2*u)]
    assert 2*min(occurrences)>old
    h = (1 << d)*(1 << free)
    m = ((1 << u)+(1 << d))*(1 << free)
    assert Q(h**3,m*m) == (1+Q(1 << d,1 << u))**-2
    print(f'all-coatom polarized lattice u={u}, 00 axes={free+d}, globally fair '
          f'00 axes={free}, m={m}, h={h}, h^3/m^2={Q(h**3,m*m)}, '
          f'other frequencies={Q(min(occurrences),old)}..{Q(max(occurrences),old)}')


def many_fair_tags(u,t):
    # Two disjoint t-point tag groups. Every tag misses exactly one high
    # row, and the disjoint untagged Boolean fibre restores exact fairness.
    assert t >= 2
    nbase = 2*(t+u)
    d = nbase.bit_length()
    free = 2*u-3*d
    assert 0 <= free and d <= 2*u
    z = 1 << d
    b = 1 << u
    high = z+2
    assert high >= nbase+1 and 1+2*u <= high-2*t <= 1 << (2*u)
    assert 2*(b+high-1) == 2*b+high+z
    m = (b+z+1)*(1 << free)
    h = z*(1 << free)
    assert Q(h**3,m*m)==Q(b,b+z+1)**2
    if u <= 9:
        top = (1 << nbase)-1
        g = ((1 << t)-1) << (2*u)
        j = g << t
        left = {(1 << u)-1 | a << u | g for a in range(b)}
        right = {((1 << u)-1) << u | a | j for a in range(b)}
        holes = {1 << x for x in range(2*u,nbase)}
        for k in range(2*u+1):
            for c in combinations(range(2*u),k):
                if len(holes)==high:
                    break
                holes.add(sum(1<<x for x in c))
            if len(holes)==high:
                break
        F = set(range(z)) | left | right | {top ^ x for x in holes}
        assert len(F)==2*(b+z+1) and all(x | y in F for x in F for y in F)
        assert all(top^(1<<i) in F for i in range(nbase))
        tags=(1 << (2*u))|(1 << (2*u+t))
        assert {x for x in F if not x & tags}==set(range(z))
        assert sum((x&tags)==tags for x in F)==z
        assert all(2*sum(x>>i&1 for x in F) == len(F) for i in range(2*u,nbase))
    print(f'many fair tags u={u} t={t}: fair tags and free bits={2*t+free}/{nbase+free}, '
          f'00 globally free axes={free}/{free+d}, m={m}, h={h}, h^3/m^2={Q(h**3,m*m)}')


def lift_local_pair(A,B,d):
    # Symmetrize both arms first so that their intersections with C agree.
    P={x | (y<<d) for x in A for y in B}
    S={y | (x<<d) for x in A for y in B}
    C={x|y for x in P for y in S}
    cells=[set(C),P|C,S|C,set(C)]
    if 0 not in C:
        cells[0].remove(min(C,key=int.bit_count))
        cells[0].add(0)
    F={t | (x<<2) for t,cell in enumerate(cells) for x in cell}
    half=len(C)+len(P|C)
    assert len(F)==2*half and all(x|y in F for x in F for y in F)
    assert len(cells[0])==len(cells[3])==len(C)
    assert all(2*sum((x>>j)&1 for x in F)==len(F) for j in (0,1))
    assert len(P)<=half<=len(P)+2*len(C)
    print(f'local pair lift: arm={len(P)}, mixed={len(C)}, actual half={half}, '
          f'joint={len(cells[3])}, empty={0 in F}')


def complementary_diagonals(d):
    ground = (1<<d)-1
    fams = []
    for mask in range(1,1<<(ground+1)):
        F = {x for x in range(ground+1) if mask >> x & 1}
        if all(x | y in F for x in F for y in F):
            fams.append((F,[sum((x>>i)&1 for x in F) for i in range(d)]))
    outcomes = Counter()
    for D,_ in fams:
        C = {ground ^ x for x in D}
        if any(x | y not in C for x in D for y in C):
            continue
        assert all(x & ~y in D for x in D for y in D)
        for A,a in fams:
            for B,b in fams:
                if len(A)!=len(B) or any(x+y!=len(A) for x,y in zip(a,b)):
                    continue
                cells=[D,A,B,C]
                if any(x|y not in cells[i|j] for i,U in enumerate(cells)
                       for j,V in enumerate(cells) for x in U for y in V):
                    continue
                assert len(A)==len(D) and len(D).bit_count()==1
                assert {ground ^ x for x in A} == B
                F={s | (x<<2) for s,cell in enumerate(cells) for x in cell}
                full=(ground<<2)|3
                assert {full ^ x for x in F} == F
                outcomes[len(A),len(D)] += 1
    print(f'complementary diagonal quadruples on {d} data bits: '
          f'{sum(outcomes.values())} accepted, (off,diag)={sorted(outcomes)}')


if __name__ == '__main__':
    for d in (2,3,4):
        small_families(d)
    for d in (1,2,3,4):
        polarized_arms(d)
    for u in (7,8,10,13):
        polarized_lattice(u)
    for u,t in ((8,2),(9,6),(14,196),(32,1024),(64,4096)):
        many_fair_tags(u,t)
    for A,B,d in [({1,5},{2,6},3),({1,3},{2,3},2),({1,3,5,7},{6,7},3)]:
        lift_local_pair(A,B,d)
    for d in (1,2,3):
        complementary_diagonals(d)
    for args in [(3,1,12),(5,1,20),(7,2,28),(13,3,39),(17,1,51)]:
        binomial_kl(*args)
    for s, prime in [(1,7),(2,13),(3,23),(4,31)]:
        shell_switch(s, prime)
    for n in (6,7,9):
        minimum_surgery(n)
    for args in [(12,4,1),(20,2,1),(24,10,1),(36,12,2)]:
        four_cell_frames(*args)
    actual_cell_schedules()
    for m in (8,16,32,64,128):
        critical_pair_bounds(m)
