"""Reproduce the finite examples in the density and shadow proofs."""
import sys
from collections import Counter, deque
from fractions import Fraction as Q
from math import comb, prod
from pathlib import Path

sys.dont_write_bytecode = True
import families as kit


def spectrum(family, n):
    """Integer Walsh transform, including the constant term."""
    size = 1 << n
    values = [1 if x in family else -1 for x in range(size)]
    for i in range(n):
        bit = 1 << i
        for start in range(0, size, 2 * bit):
            for x in range(start, start + bit):
                y = x + bit
                values[x], values[y] = values[x] + values[y], values[x] - values[y]
    return values


def exterior_neighbors(vertices, n):
    # A bit vector keeps even the 28-coordinate Wang check within modest memory.
    seen = bytearray(((1 << n) + 7) // 8)
    bits = [1 << i for i in range(n)]
    for x in vertices:
        seen[x >> 3] |= 1 << (x & 7)
        for b in bits:
            y = x ^ b
            seen[y >> 3] |= 1 << (y & 7)
    return sum(v.bit_count() for v in seen) - len(vertices)


def shadow_matching(vertices, n):
    """Full augmenting-path search from each left vertex; return a checked matching."""
    bits = [1 << i for i in range(n)]
    left, right = {}, {}
    for start in vertices:
        queue = deque([start])
        parent = {}
        while queue:
            x = queue.popleft()
            for b in bits:
                y = x ^ b
                if y in vertices or y in parent:
                    continue
                parent[y] = x
                if y in right:
                    queue.append(right[y])
                    continue
                while True:
                    x = parent[y]
                    previous = left.get(x)
                    left[x], right[y] = y, x
                    if previous is None:
                        break
                    y = previous
                queue.clear()
                break
    assert len(set(left.values())) == len(left)
    assert all(y not in vertices and (x ^ y).bit_count() == 1 for x, y in left.items())
    return len(left)


def audit(family, n, *, independent=True):
    size = 1 << n
    m = len(family)
    bits = [1 << i for i in range(n)]
    degrees = [sum(bool(x & b) for x in family) for b in bits]
    exits = [0] * n
    crossings = [0] * n
    parents = {}
    for x in family:
        for i, b in enumerate(bits):
            y = x ^ b
            if y in family:
                continue
            crossings[i] += 1
            if not x & b:
                exits[i] += 1
                parents[y] = parents.get(y, 0) | b
    edges, shadow = sum(exits), len(parents)
    neighbors = exterior_neighbors(parents, n)
    matching = shadow_matching(parents, n) if independent else None
    # In the two huge Wang layers the normal form constructs a union-closed family.
    missing = (Counter(z for x in family for y in family
                       if (z := x | y) not in family) if independent else {})
    spoiled = len(parents.keys() & missing.keys())
    assert shadow <= size // 2 + spoiled
    assert 2*(edges-shadow) <= sum(missing.get(z, 0) for z in parents)
    if independent:
        good = set(parents) - set(missing)
        assert shadow_matching(good, n) == len(good)
    multi = sum(mask.bit_count() > 1 for mask in parents.values())
    # Count adjacent pairs of singly labelled shadow vertices with different labels.
    single = {y: mask for y, mask in parents.items() if mask.bit_count() == 1}
    mixed = sum(1 for y, label in single.items() for b in bits
                if not y & b and (y | b) in single and single[y | b] != label)
    influence = [Q(2 * c, size) for c in crossings]
    I = sum(influence)
    mean = Q(2 * m, size) - 1
    a = [Q(2 * (m - 2 * d), size) for d in degrees]
    W1 = sum(v * v for v in a)
    gap = I + W1 - 2
    tail = gap + 2 * mean * mean
    actual_gap = I + W1 - Q(4 * edges, size)
    assert actual_gap == sum(v * v - v for v in a)
    assert tail >= 0
    rare = 2 * max(degrees) < m
    if rare and any(family):
        assert actual_gap < 0

    high = sum(b for b, v in zip(bits, influence) if v > Q(1, 4))
    low_I = sum(v for b, v in zip(bits, influence) if not b & high)
    counts = Counter(x & high for x in family)
    fiber_size = 1 << (n - high.bit_count())
    err = Q(sum(min(v, fiber_size - v) for v in counts.values()), size)
    if independent:
        fw = spectrum(family, n)
        assert sum(v * v for v in fw) == size**2
        assert Q(fw[0], size) == mean
        assert [Q(fw[b], size) for b in bits] == a
        assert Q(sum(max(s.bit_count() - 2, 0) * v*v
                     for s, v in enumerate(fw)), size**2) == tail
        for b, v in zip(bits, influence):
            energy = sum(w*w for s, w in enumerate(fw) if s & b)
            assert Q(energy, size**2) == v
            affine = fw[b]**2 + sum(fw[b | c]**2 for c in bits if c != b)
            assert Q(affine, size**2)**2 <= 3*v**3
    assert low_I <= 24 * tail and err <= low_I / 2
    if I <= 2:
        assert high.bit_count() <= 7
    if 0 < abs(mean) <= Q(1, 128):
        assert gap > 0
    if not multi and not mixed:
        assert edges == shadow <= neighbors <= size - shadow
        assert matching is None or matching == shadow
    return dict(M=m, n=n, pmax=Q(max(degrees), m), e=edges, h=shadow,
                neighbors=neighbors, match=matching, spoiled=spoiled, multi=multi,
                mixed=mixed, I=I, W1=W1, T=tail, L=gap,
                R=actual_gap, J=high.bit_count(), err=err)


def print_row(label, data):
    keys = ('M', 'pmax', 'e', 'h', 'neighbors', 'match', 'spoiled', 'multi', 'mixed', 'I', 'W1', 'T',
            'L', 'R', 'J', 'err')
    print(label, *(str(data[k]) for k in keys), sep=' | ')


def union_counts(family):
    return Counter(x | y for x in family for y in family)


def submasks(mask):
    current = mask
    while True:
        yield current
        if current == 0:
            return
        current = (current - 1) & mask


def wang_layers():
    # Y1,Y2 each hold two clones of each of three old coordinates; |Xj|=8.
    Y = [((1 << 6) - 1) << k for k in (0, 6)]
    X = [((1 << 8) - 1) << k for k in (12, 20)]
    first = {sum(3 << (6*j + 2*i) for i in range(3) if a & (1 << i)
                 for j in range(2)) for a in range(1, 8)}
    second = set(first)
    # Wang (4.3) and (5.3): forced full X blocks and freely chosen coordinates.
    for active in ({0}, {1}, {0, 1}):
        fixed = sum(X[j] for j in active)
        free = sum(X[j] for j in range(2) if j not in active) | sum(Y[j] for j in active)
        for old in first | {0}:
            second.update(fixed | old | extra for extra in submasks(free & ~old))
    return first, second


def wang_gate():
    first, second = wang_layers()
    assert first <= second and (len(first), len(second)) == (7, 67853)
    for label, family in [('W1-level', first), ('W2-level', second)]:
        print_row(label, audit(family, 28, independent=False))
    weighted = [(Q(sum(bool(x & (1 << i)) for x in first), len(first)) +
                 Q(sum(bool(x & (1 << i)) for x in second), len(second))) / 2
                for i in range(28)]
    assert set(weighted[:12]) == {Q(232138, 474971)}
    assert set(weighted[12:]) == {Q(25923, 67853)}
    assert max(weighted) < Q(1, 2)
    print('Wang weighted inherited, auxiliary', weighted[0], weighted[-1])


def chase_gate(n, k, ell):
    # Two independent members can fail only when both are in the thin layer.
    M = comb(n, k) + sum(comb(n, j) for j in range(ell, n+1))
    degree = comb(n-1, k-1) + sum(comb(n-1, j-1) for j in range(ell, n+1))
    failed = comb(n, k) * sum(comb(k, j)*comb(n-k, j)
                              for j in range(1, min(k, n-k, ell-k-1) + 1))
    # Exit edges at k; downward boundary at k and ell (when ell>=k+2).
    h = comb(n, k+1)
    e = h * (k+1)
    down = k * comb(n, k) + ell * comb(n, ell)
    I = Q(2*(e+down), 1 << n)
    a = Q(2*(M-2*degree), 1 << n)
    gap = I + n*a*a - 2
    neighbors = comb(n, k) + comb(n, k+2)
    assert h <= neighbors and failed * 1000 < M*M
    print(f'CL({n},{k},{ell}): 1000*frequency floor={1000*degree//M}, '
          f'closure>999/1000, h<=neighbors={h <= neighbors}, '
          f'e>N/2={2*e > (1 << n)}, spectral gap sign={(gap > 0)-(gap < 0)}')
    return Q(degree, M)


def main():
    print('name | M | pmax | e | h | exterior neighbors | matching | spoiled | multi | mixed | I | W1 | T | L=I+W1-2 | '
          'R=I+W1-4e/N | #J | rounding error')
    for name, family, n in kit.hard_instances():
        assert kit.is_union_closed(family)
        row = audit(family, n)
        assert kit.upper_shadow_out(family, n) == row['h']
        print_row(name, row)
    worlds = list(kit.gate_worlds())
    assert len(worlds) == 21
    for name, family, n in worlds:
        print_row(name, audit(family, n))
        assert not kit.is_union_closed(family)
    near = {x for x in range(255) if (x & 3) in (0, 3)}
    data = audit(near, 8)
    assert (data['M'], data['e'], data['h']) == (127, 134, 129)
    bad = sum(v for s, v in union_counts(near).items() if s not in near)
    assert bad == 3**7 - 2**8 + 1
    print_row('diagonal-minus-top', data)
    print('diagonal-minus-top failed ordered pairs', bad)
    up = {x for x in range(256) if x & 1 and x != 1}
    print_row('dense rounding test', audit(up, 8))
    challenge = set(range(8)) | {15, 31}
    data = audit(challenge, 5)
    print_row('reverse test', data)
    r = sorted(union_counts(challenge).values())
    assert data['R'] == -Q(1, 16) and len(r) == 10
    assert 10**700 > prod(v**(6*v) for v in r)
    print('reverse test sorted union counts', r)
    wang_gate()
    # The kit uses floating point for the layer indices and its displayed frequency.
    # Use that call only as a cross-check; all counts below use the integer indices.
    supplied = kit.chase_lovett_stats(200, samples=64)
    assert (supplied['k1'], supplied['k2']) == (111, 124)
    p = chase_gate(200, 111, 124)
    assert Q(556, 1000) < p < Q(557, 1000)
    p = chase_gate(1000, 482, 619)
    assert Q(482, 1000) < p < Q(483, 1000)
    print('kit numerical cross-check at n=200', supplied['頻度'])


if __name__ == '__main__':
    main()
