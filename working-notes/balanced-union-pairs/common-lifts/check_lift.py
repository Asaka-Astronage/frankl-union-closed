"""Integer packet counts, followed by explicit four-cell union and degree checks."""
from collections import Counter
from itertools import combinations, product
from operator import or_
from functools import reduce


def join_closed(family):
    return all(x | y in family for x in family for y in family)


def upper_alphabet(alphabet, b):
    return sorted(alphabet, key=lambda x: (x.bit_count(), x))[-(1 << b):]


def schedule(alphabet, b, C, F, t, full_marker):
    """For each cohort and slot, None means one uniform variable letter."""
    d = len(alphabet)
    e = 1 << b
    top = reduce(or_, alphabet)
    allowed = upper_alphabet(alphabet, b)
    assert join_closed(set(allowed))
    count = C - 2 * full_marker
    words = [[] for _ in range(count)]
    for col in range(t):
        moving = {(col * F + j) % count for j in range(F)}
        fixed = []
        for v in alphabet:
            copies = C // d - (F // e if v in allowed else 0) - 2 * (full_marker and v == top)
            assert copies >= 0
            fixed.extend([v] * copies)
        it = iter(fixed)
        for i in range(count):
            words[i].append(None if i in moving else next(it))
        assert next(it, None) is None
        observed = Counter()
        for row in words:
            v = row[-1]
            if v is None:
                observed.update(allowed)
            else:
                observed[v] += e
        assert all(observed[v] == e * (C // d - 2 * (full_marker and v == top))
                   for v in alphabet)
    assert min(row.count(None) for row in words) >= t * F // count
    return words, allowed


def finite_alphabets(n):
    top = (1 << n) - 1
    for mask in range(1 << top):
        family = {v for v in range(top) if mask >> v & 1} | {top}
        if len(family) >= 2 and join_closed(family):
            yield family


def packet_census():
    for n in range(1, 4):
        alphabets = list(finite_alphabets(n))
        by_key = {}
        for f in alphabets:
            degree = tuple(sum(x >> i & 1 for x in f) for i in range(n))
            by_key.setdefault((len(f), degree), []).append(f)
        count = maps = 0
        cache = set()
        for (d, degree), left in by_key.items():
            right = by_key.get((d, tuple(d - v for v in degree)), [])
            count += len(left) * len(right)
            for f in left if right else ():
                for b in range(1, d.bit_length()):
                    F = 1 << b
                    C = 3 * d
                    t = C
                    for flag in (False, True):
                        schedule(sorted(f), b, C, F, t, flag)
                        maps += 1
                cache.add(tuple(sorted(f)))
        print('data points', n, 'closed top-containing alphabets', len(alphabets),
              'balanced ordered pairs', count, 'participating alphabets', len(cache),
              'integer schedules', maps)


def submasks(mask):
    s = mask
    while True:
        yield s
        if not s:
            return
        s = (s - 1) & mask


def cylinder(m, layout, allowed, s, width, t, marker):
    out = set()
    for letters in product(allowed, repeat=s):
        index = 0
        v = marker << (width * t)
        for j, fixed in enumerate(layout):
            if fixed is None:
                fixed = letters[index % s]
                index += 1
            v |= fixed << (j * width)
        assert index >= s and len(layout) == t
        out.add(v)
    assert len(out) == len(allowed) ** s and out <= m and join_closed(out)
    return out


def marked_arm(sections, width, t, C, F, b, s):
    marker_top = max(sections)
    support = set()
    cohorts = []
    for marker, alphabet in sections.items():
        rows = {(marker << (width * t)) | sum(v << (j * width) for j, v in enumerate(w))
                for w in product(alphabet, repeat=t)}
        support |= rows
        layouts, allowed = schedule(alphabet, b, C, F, t, marker == marker_top)
        cohorts.extend(cylinder(rows, layout, allowed, s, width, t, marker) for layout in layouts)
    assert join_closed(support)
    return support, cohorts


def window_masks(positions, bits):
    groups = [0] * bits
    for j, i in enumerate(positions):
        groups[j % bits] |= 1 << i
    return {reduce(or_, (g for i, g in enumerate(groups) if w >> i & 1), 0)
            for w in range(1 << bits)}


def four_cells(name, left_sections, right_sections, width, t, C, F, b, s, check_all=False):
    (A, L), (B, R) = [marked_arm(sec, width, t, C, F, b, s) for sec in (left_sections, right_sections)]
    G = len(L)
    assert G == len(R) and len(A) == len(B)
    e = reduce(or_, A | B)
    n = e.bit_length()
    J = {u | v for u in A for v in B}
    N = 1 << (b * s)
    k = b * s + 1
    assert min(G, k - 1) > 0
    left_bits, right_bits = range(n, n + G), range(n + G, n + 2 * G)
    P, Q = ((1 << G) - 1) << n, ((1 << G) - 1) << (n + G)
    wp = window_masks(left_bits, k // 2)
    wq = window_masks(right_bits, k - k // 2)
    assert len(wp) * len(wq) == 2 * N
    Hp = {P} | {P ^ (1 << i) for i in left_bits}
    Hq = {Q} | {Q ^ (1 << i) for i in right_bits}
    D = {e | p | q for p in wp for q in wq}
    H = {z | p | q for z in J for p in Hp for q in Hq}
    cores = []
    extras = []
    for U, group, bits, base, names, window in (
            (A, L, left_bits, P, Hp, wq), (B, R, right_bits, Q, Hq, wp)):
        main = {u | base for u in U}
        for i, support in zip(bits, group):
            main.update(u | (base ^ (1 << i)) for u in support)
        assert len(main) == len(U) + G * N
        cores.append(main)
        extras.append({e | z | w for z in names for w in window} - main)
    coreL, coreR = cores
    tagL, tagR = 1 << (n + 2 * G), 2 << (n + 2 * G)
    baseline = D | {r | tagL for r in coreL} | {r | tagR for r in coreR}
    assert {len(baseline) - 2 * sum(r >> i & 1 for r in baseline)
            for i in range(n + 2 * G + 2)} == {len(D)}
    f = baseline | {r | tagL | tagR for r in H}
    f |= {r | tagL for r in extras[0]} | {r | tagR for r in extras[1]}
    if check_all:
        assert join_closed(f)
    else:
        # Check each cell pair via all distinct observed and all possible hidden
        # joins; main/cohort within one arm was checked via cylinder and support.
        for U in (A, B, J):
            assert all(z | u in J for z in J for u in U)
        for base, holes, other in ((P, Hp, wq), (Q, Hq, wp)):
            assert all(x | w in holes for x in holes for w in (wp if base == P else wq))
            assert join_closed(other)
        assert join_closed(wp) and join_closed(wq)
    for U, core, ext in zip((A, B), cores, extras):
        assert {r & e for r in core | ext} == U
    for arms, base, bits, opposite in ((L, P, left_bits, Q), (R, Q, right_bits, P)):
        for group, i in zip(arms, bits):
            outputs = {((u | (base ^ (1 << i))) | (e | opposite),
                        (u | base) | (e | opposite)) for u in group}
            assert len(outputs) == 1 and set(next(iter(outputs))) <= H
    # Count old common-zero rows, which survive all high-row additions.
    as_list = list(f)
    nphys = n + 2 * G + 2
    holes = [int.from_bytes(bytes(0 if row >> i & 1 else 1 for row in as_list), 'little')
             for i in range(nphys)]
    common = {(i, j): (holes[i] & holes[j]).bit_count() for i, j in combinations(range(nphys), 2)}
    tags = (nphys - 2, nphys - 1)
    assert common[tags] == len(D)
    least_other = min(z for pair, z in common.items() if pair != tags)
    if len(A) > len(D) * len(left_sections) * len(next(iter(left_sections.values())))**2:
        assert least_other > len(D)
    low = max(sum(2 * (u & ((1 << (width*t))-1)).bit_count() < width*t for u in group)
              for group in L+R)
    assert low * G >= 2*N
    print(name, 'old common zeros: tags / least other', common[tags], least_other,
          'largest number of low traces in a cohort', low)
    errors = [len(f) - 2 * sum(r >> i & 1 for r in f) - len(D) for i in range(n + 2 * G + 2)]
    assert max(map(abs, errors)) <= len(H) + sum(map(len, extras))
    print(name, 'S,j,G,N,D,H,top extras,total,baseline deficit,error range',
          len(A), len(J), G, N, len(D), len(H), tuple(map(len, extras)), len(f), len(D),
          (min(errors), max(errors)), 'all row pairs' if check_all else 'factor checks')
    return f


if __name__ == '__main__':
    packet_census()
    for t in (3, 4, 6):
        four_cells('unmarked binary t=' + str(t), {0: [0, 1]}, {0: [0, 1]}, 1,
                   t, 6, 2, 1, t // 3, check_all=t < 6)
    # Two physical marker bits, with three prefix/suffix stages.
    four_cells('reverse markers', {m: [0, 1] for m in (0, 1, 3)},
               {m: [0, 1] for m in (0, 2, 3)}, 1, 3, 6, 2, 1, 1)
    # Different packet alphabets but complementary marginal profiles.
    four_cells('opposite 3-letter chains', {0: [0, 1, 3]}, {0: [0, 2, 3]},
               2, 5, 9, 2, 1, 1)

    four_cells('changing alphabet by marker', {0: [0, 1, 7], 1: [0, 1, 7]},
               {0: [0, 2, 7], 1: [4, 6, 7]}, 3, 3, 12, 4, 1, 1)
