"""Exact checks for maximal disjoint partners and a dispersed-centre construction."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb
from functools import reduce
from operator import or_


def subsets(mask):
    value = mask
    while value:
        yield value
        value = (value - 1) & mask
    yield 0


def largest(rows):
    return reduce(or_, rows, 0)


def profiles(arm):
    return {x: largest(c for c in arm if not c & x) for x in arm}


def audit_classes(n):
    counts = Counter()
    for mask in range(1, 1 << (1 << n)):
        arm = [x for x in range(1 << n) if mask >> x & 1]
        if any(not (mask >> (x | y) & 1) for x,y in combinations(arm, 2)):
            continue
        p = profiles(arm)
        fibres = defaultdict(list)
        for x, c in p.items():
            if c:
                fibres[x | c].append(x)
        counts['families'] += 1
        for x,y in product(arm, repeat=2):
            meet = largest(z for z in arm if not z & ~(p[x] & p[y]))
            assert p[x | y] == meet
            counts['class products'] += 1
        for z, xs in fibres.items():
            assert all(x == z & ~p[x] for x in xs)
            counts['colliding tops'] += len(xs) > 1
            counts['max multiplicity'] = max(counts['max multiplicity'], len(xs))
    print('all labelled nonempty union-closed families', n, dict(counts))


def star(b):
    d = 1 << b
    l = d-1
    r = l << b
    u = (d*d-1) << (2*b)
    v = u << (2*b)
    sub_u = l << (2*b)
    sub_v = sub_u << (2*b)
    q = (b+1)//2
    a0 = {s|t|v|f for s in subsets(l) for t in subsets(u) for f in (0,r)}
    b0 = {s|t|u|f for s in subsets(r) for t in subsets(v) for f in (0,l)}
    ca = {r|s for s in subsets(sub_u) if s.bit_count() >= q}
    cb = {l|s for s in subsets(sub_v) if s.bit_count() >= q}
    left, right = a0|ca, b0|cb
    for arm in (left,right):
        assert all(x|y in arm for x,y in combinations(arm,2))
    j = {x|y for x,y in product(left,right)}
    a, h = left | j, right | j
    size = len(a)
    c = sum(comb(b,k) for k in range(q,b+1))
    assert len(j) == 5*d*d-4+c*c
    assert len(a) == len(h) == 2*d**3+3*d*d-2*d-2+c+c*c
    assert a & h == j and {x|y for x,y in product(a,h)} == j
    assert all(x|y in j for x,y in product(j,a|h))
    for arm in (a,h):
        assert all(x|y in arm for x,y in combinations(arm,2))
    core = [x for x in a0 if not x & r and x & l and x & (u^sub_u)]
    core_leaves = [x for x in core if (sub_u & ~x).bit_count() >= q]
    p = profiles(a)
    assert {x for x in core if p[x]} == set(core_leaves)
    tops = Counter()
    for x in core_leaves:
        assert p[x] == r | (sub_u & ~x)
        assert not any(not x & y for y in a-ca)
        tops[x|p[x]] += 1
    assert len(tops) == (d-1)**2 and set(tops.values()) == {c}
    assert len(core_leaves) == (d-1)**2*c
    # A typical output with both small bands nonempty and proper. On its
    # left axis only the L trace is fixed; the right leaves have no L bit.
    if b>=2:
        mask = u|v|1|(1<<b)
        right_partners = profiles(h)
        az = [x for x in a if p[x] and x & mask == x]
        bz = [y for y in h if right_partners[y] and y & mask == y]
        ax = {x for x in az if any(x|y==mask for y in bz)}
        bx = {y for y in bz if any(x|y==mask for x in az)}
        assert all(x|y==mask for x,y in product(ax,bx))
        assert min(len(ax),len(bx)) >= (d-1)*c
        largest_fixed = max(sum(not x&t for x in ax) for t in a)
        assert largest_fixed <= d*(2**(b-q)+1)
        print('dispersed rectangle b, actual axis sizes, largest fixed left axis',
              b,len(ax),len(bx),largest_fixed)
    leaves = sum(bool(t) for t in p.values())
    max_star = max(sum(not x & t for x in a) for t in a)
    excess = [sum(bool(x & (1<<i)) for arm in (a,h) for x in arm)-size
              for i in range(6*b)]
    # Every A and B general row contributes half + all at any U point.
    assert min(excess[2*b:4*b]) >= 3*d**3-size
    print('model b, points, a, j, centres, typical leaves, distinct tops, '
          'all leaves, largest star, excess on U', b,6*b,size,len(j),c,
          len(core_leaves),len(tops),leaves,max_star,
          (min(excess[2*b:4*b]),max(excess[2*b:4*b])))


if __name__ == '__main__':
    for n in range(1,5):
        audit_classes(n)
    for b in (1,2,3):
        star(b)
