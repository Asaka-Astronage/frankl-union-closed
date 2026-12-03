"""Test both integer corrections without assuming the existence of a strict counterexample."""
from pathlib import Path
import sys
from math import comb

previous = Path(__file__).resolve().parent.parent / '../two-arm-bounds'
sys.path.insert(0, str(previous))
from verify_exact_balance import clone_cluster, coarse_orbits


def balanced_holes(s, degree):
    """Use two half blocks of length s, followed by cross matchings."""
    assert 1 <= degree <= 2 ** (s - 1) and s >= 2
    holes = {1 << i for i in range(2 * s)}
    left = degree - 1
    stop = False
    for k in range(2, s + 1):
        for orbit in coarse_orbits(s, k):
            increase = k * len(orbit) // s
            if increase > left:
                stop = True
                break
            for edge in orbit:
                mask = sum(1 << i for i in edge)
                holes.update((mask, mask << s))
            left -= increase
        if stop:
            break
    assert 0 <= left < s
    for j in range(left):
        for i in range(s):
            holes.add((1 << i) | (1 << (s + (i + j) % s)))
    return holes


def verify_down(holes, n):
    assert all(0 < h < (1 << n) - 1 for h in holes)
    for h in holes:
        for j in range(n):
            v = h & ~(1 << j)
            assert v == h or v == 0 or v in holes


def unequal_degrees():
    for s in range(2, 10):
        for degree in range(1, 2 ** (s - 1) + 1):
            holes = balanced_holes(s, degree)
            verify_down(holes, 2 * s)
            assert {sum((h >> i) & 1 for h in holes) for i in range(2 * s)} == {degree}
        print('half size', s, 'all target degrees 1..', 2 ** (s - 1))
    # Exercise tag/visible representatives on an explicit closed family.
    from check_lift import four_cells
    old = four_cells('repair input', {0: [0, 1]}, {0: [0, 1]}, 1, 3, 6, 2, 1, 1)
    n = max(old).bit_length()
    deg = [sum(r >> i & 1 for r in old) for i in range(n)]
    target = [1 + v - min(deg) for v in deg]
    s = max(2, 1 + (max(target) - 1).bit_length())
    group = (1 << (2 * s)) - 1
    full = (1 << (2 * s * n)) - 1
    cloned = {sum(group << (2 * s * i) for i in range(n) if r >> i & 1) for r in old}
    extra = {full ^ (h << (2 * s * i)) for i, d in enumerate(target) for h in balanced_holes(s, d)}
    assert not cloned & extra
    assert all(any((r >> (2 * s * i)) & group != group for i in range(n)) for r in extra)
    a, b = [1 << (2 * s * i) for i in (n - 2, n - 1)]
    visible = sum(1 << (2 * s * i) for i in range(3))
    assert all((r & (a | b)) and (r & (a | b) == a | b or r & visible == visible) for r in extra)
    whole = cloned | extra
    all_degrees = {sum(r >> i & 1 for r in whole) for i in range(n * 2 * s)}
    assert len(all_degrees) == 1
    print('physical first repair: old,new,physical points,common degree,signed deficit',
          len(old), len(whole), n * 2 * s, min(all_degrees), len(whole) - 2 * min(all_degrees))


def final_scores():
    # Explicit switch holes and all orbit increments for small layer sizes.
    for x in range(43):
        holes = clone_cluster(x)
        assert len(holes) == 378 + x
    for n in range(6, 19):
        score = 378 * n - 38
        lower = score
        holes = 378 * n
        degree = 19
        max_step = 0
        for k in range(2, max(2, n // 4) + 1):
            for o in coarse_orbits(n, k):
                inc = 42 * len(o) - 2 * k * len(o) // n
                assert 0 < inc <= 42 * n + 1
                # Every residual in [0,42n] is an explicit choice of switches.
                max_step = max(max_step, inc)
                score += inc
                holes += 42 * len(o)
                degree += k * len(o) // n
                assert score == holes - 2 * degree
        print('second repair layer', n, 'gapless integer scores', lower, score + 42*n,
              'largest orbit increment', max_step)
    n = 7
    target = 3333
    base = 378*n - 38
    layer_holes = []
    for orbit in coarse_orbits(n, 2):
        inc = 42 * len(orbit) - 4 * len(orbit) // n
        if base + inc > target:
            break
        base += inc
        for t in range(42):
            layer_holes.extend(sum(1 << (42*i+t) for i in edge) for edge in orbit)
    remainder = target - base
    assert 0 <= remainder <= 42*n
    masks = set(layer_holes)
    for i in range(n):
        selection = min(42, remainder)
        remainder -= selection
        masks.update(sum(1 << (42*i+j) for j in hole) for hole in clone_cluster(selection))
    degree_set = {sum(h >> i & 1 for h in masks) for i in range(42*n)}
    assert len(degree_set) == 1 and len(masks) - 2*min(degree_set) == target
    tags = 1 | (1 << 43)
    visible = sum(1 << (42*i+2) for i in range(2,n))
    assert not any(h & tags == tags or (h & tags and h & visible) for h in masks)
    print('explicit final correction: rows,degree,target', len(masks), min(degree_set), target,
          'new 00 and new non-top pure traces: 0')
    # A large layer count checked by binomial coefficients without enumerating
    # holes. This is where allowing nonconstant hole size matters.
    n = 256
    score = 378*n - 38 + sum((42 * comb(n, k) - 2 * comb(n-1, k-1))
                              for k in range(2, n // 4 + 1))
    assert score > 2**100
    print('layer=256, final coarse score bit length', score.bit_length())


if __name__ == '__main__':
    unequal_degrees()
    final_scores()
