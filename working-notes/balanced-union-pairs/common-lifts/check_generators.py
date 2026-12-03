"""Corank-two indispensable rows, and independent checks of the final graph repair."""
from collections import Counter
from itertools import combinations
from math import cos, pi
from pathlib import Path
from random import Random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


def irreducibles(f):
    by_two = set(f) - {x | y for x in f for y in f if x & ~y and y & ~x}
    for x in f:
        if not x:
            continue
        merged = 0
        for other in f:
            if other != x and other & ~x == 0:
                merged |= other
        assert (x in by_two) == (merged != x)
    return by_two


def census_test():
    for n in range(2,7):
        full = (1 << n) - 1
        counts = Counter()
        pairs = [((1 << i) | (1 << j)) for i,j in combinations(range(n),2)]
        for mask, weight, _ in (census(n) if n < 6 else six()):
            f = rows(mask)
            if f[-1] != full:
                continue
            degrees = [sum(r >> i & 1 for r in f) for i in range(n)]
            fair = all(2*d == len(f) for d in degrees)
            if n == 6 and not fair:
                continue
            ind = irreducibles(f)
            two = {r for r in ind if r and (full ^ r).bit_count() == 2}
            for pq in pairs:
                z = full ^ pq
                if z not in f or not z:
                    continue
                private = [i for i in range(n) if z >> i & 1 and
                           sum((r >> i & 1) and not (r & pq) for r in f) == 1]
                assert bool(private) == (z in two)
                counts['two_hole_rows'] += weight
                counts['indispensable_two_hole_rows'] += weight * bool(private)
            counts['families'] += weight
            if not fair:
                continue
            overlaps = {p: sum((r & p) == p for r in f) for p in pairs}
            lo = min(overlaps.values())
            if 2*lo == len(f):  # no nontwin pair
                continue
            for p in pairs:
                if overlaps[p] == lo:
                    common = {r for r in f if r & p == p}
                    a = p & -p
                    m = {x | y for x in f if x & p == a for y in f if y & p == p ^ a}
                    assert (m == common) == (not (ind & common))
                    counts['fair_min_pairs'] += weight
                    counts['positive_min_pairs'] += weight * bool(two & common)
        print('census', n, dict(sorted(counts.items())), flush=True)


def graph_check():
    # Two clones per old point. All possible cross-group simple graphs, and
    # the largest possible old family, which supplies every possible old subrow.
    for n in (2,3):
        q = 2*n
        full = (1 << q) - 1
        edge = [(1 << i) | (1 << j) for i,j in combinations(range(q),2) if i%n != j%n]
        old = {r | (r << n) for r in range(1 << n)}
        base = old | {full ^ (1 << i) for i in range(q)}
        tested = 0
        for g in range(1 << len(edge)):
            added = {full ^ e for i,e in enumerate(edge) if g >> i & 1}
            f = base | added
            assert all(x | y in f for x in f for y in f)
            assert added <= irreducibles(f)
            for x in added:
                hole = full ^ x
                endpoint = (hole & -hole).bit_length() - 1
                clone = 1 << ((endpoint+n) % q)
                assert [r for r in f if not r & hole and r & clone] == [x]
            tested += len(added)
        print('old points', n, 'physical', q, 'graphs', 1 << len(edge),
              'required generator incidences', tested)


def cyclic_check():
    # Take the same integer score on each drawing. Inspect actual eigenvalues
    # with the cyclic character formula. Floating point only for these spectra.
    n, L = 67, 42
    v = n*L
    target = v*24 + 17
    b, residual = divmod(target - (9*v-38), v-4)
    assert 0 <= residual <= v and L > 2*b
    rng = Random(21)
    candidates = [s for s in range(1, v//2) if s % n]
    values = []
    for _ in range(24):
        steps = rng.sample(candidates,b)
        assert len({s%v for s in steps+[-s for s in steps]}) == 2*b
        adjacency = set(steps+[(v-s) for s in steps])
        if not values:
            edge = {(min(x,(x+s)%v),max(x,(x+s)%v)) for x in range(v) for s in steps}
            deg = Counter(x for e in edge for x in e)
            assert len(edge) == b*v and set(deg.values()) == {2*b}
            assert all(x%n != y%n for x,y in edge)
            tags = [0, next(y for y in range(1,v,n) if y not in adjacency)]
            visible = [next(z for z in range(i,v,n)
                            if all((z-y)%v not in adjacency for y in tags)) for i in range(2,n)]
            assert not any(x in tags and y in tags+visible or y in tags and x in tags+visible
                           for x,y in edge)
        values.append(max(abs(sum(cos(2*pi*k*s/v) for s in steps)/b)
                          for k in range(1,v//2+1)))
    assert 9*v-38 + b*(v-4) + residual == target
    print('cyclic repair: vertices,degree,edge count,score,residual',
          v, 2*b, v*b, target, residual, 'sample spectra range',
          round(min(values),6), round(max(values),6))
    assert max(values) < 1


def explicit_repair():
    from check_repair import clone_cluster
    n, L = 4, 42
    v = n*L
    full = (1 << v)-1
    classes = [sum(1 << x for x in range(i,v,n)) for i in range(n)]
    old = {sum(classes[i] for i in range(n) if w>>i & 1) for w in range(1<<n)}
    # Arithmetic is also checked on an actual closed family. The old cube
    # is fair, so adding a positive score produces a negative final deficit.
    holes = set()
    steps = (1, 3)
    for i in range(n):
        holes.update(sum(1 << (n*x+i) for x in local) for local in clone_cluster(7 if i == 0 else 0))
    edge_rows = {full ^ ((1 << x) | (1 << ((x+h)%v))) for x in range(v) for h in steps}
    f = old | {full ^ h for h in holes} | edge_rows
    assert len(f) == len(old) + len(holes) + v*len(steps)
    assert all(x|y in f for x in f for y in f)
    assert {len(f)-2*sum(x >> i & 1 for x in f) for i in range(v)} == {
        -(9*v-38+len(steps)*(v-4)+7)}
    for r in edge_rows:
        proper_union = 0
        for z in f:
            if z != r and not z & ~r:
                proper_union |= z
        assert proper_union != r
    x, y = 0, 9
    visible = [next(s for s in range(i,v,n)
                    if all((s-z)%v not in (1,3,v-1,v-3) for z in (x,y))) for i in (2,3)]
    keep = sum(1<<z for z in visible)
    tags = (1<<x) | (1<<y)
    assert all((r & tags) and (r & tags == tags or r & keep == keep) for r in f-old)
    print('explicit graph + 42-group correction:', len(f), 'closed rows,',
          len(edge_rows), 'indispensable pair holes, score', 9*v-38+len(steps)*(v-4)+7)


if __name__ == '__main__':
    census_test()
    graph_check()
    cyclic_check()
    explicit_repair()
