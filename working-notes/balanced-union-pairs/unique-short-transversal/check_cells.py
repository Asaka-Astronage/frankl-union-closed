"""Materialize a two-stage, two-class model and all four tagged cells."""
from collections import Counter
from itertools import product
from math import ceil, log2


def sub(x):
    y = x
    while True:
        yield y
        if not y:
            return
        y = (y - 1) & x


def closure_from_generators(family):
    # At each step current is the closed family generated so far.
    current = set()
    generators = 0
    for v in sorted(family, key=lambda a: (a.bit_count(), a)):
        if v in current:
            continue
        generated = {x | v for x in current} | {v}
        assert generated <= family
        current.update(generated)
        generators += 1
    assert current == family
    return generators


def arm(side):
    # Two varying data bits at slots 0,1. A third data point is always present
    # and supplies a guaranteed nonempty window word in this finite control.
    side_offset = 5 + 4*side
    all_helpers = 15 << side_offset
    rows = set()
    normal = set()
    copies = Counter()
    for stage, word in product(range(2), range(4)):
        marker = stage ^ side
        obs = word | 4 | (marker << 3)
        # Physical marker value is an increasing threshold within either arm.
        # 'stage' indexes the stage before reversing its enumeration on the right.
        m = marker
        value = 0
        for owner, c in product(range(2), range(2)):
            slot = 1 - c
            if m > owner or word >> slot & 1:
                value |= 1 << (side_offset + 2*owner + c)
        normal.add(obs | value)
        for c in range(2):
            if not word >> c & 1:
                continue
            bit = 1 << (side_offset + 2*m + c)
            low = bool(word >> (1-c) & 1)
            local_states = [1] if low else [0, 1]
            for choice in local_states:
                row = obs | 16 | (all_helpers if choice else all_helpers ^ bit)
                rows.add(row)
                copies[m, c] += 1
    assert len(normal) == 8 and all(n == 3 for n in copies.values()) and len(rows) == 10
    f = normal | rows
    assert all(x | y in f for x in f for y in f)
    return f


def window(v, side, k):
    # Three bits in five are fixed by the common point. Others read a data slot.
    return sum(1 << j for j in range(k)
               if (j % 5 < 3 or v >> ((j+side)%2) & 1))


def finish(k):
    start_window = 13
    winmask = (1 << k)-1
    tags = [1 << (start_window+k+i) for i in range(2)]
    top = (1 << start_window)-1
    tl, tr = [{x | (window(x, side, k) << start_window) for x in arm(side)} for side in range(2)]
    u = {w for w in range(winmask+1)
         if any(w | (r >> start_window) == w for r in tl | tr)}
    h = 1 << k
    make_top = lambda w: top | (w << start_window)
    for w in range(winmask, -1, -1):
        if len(u) == h//2:
            break
        u.add(w)
    assert len(u) == h//2
    caps = {make_top(w) for w in u}
    mandatory = {x | y for x in tl for y in tr} | caps
    assert len(mandatory) < h
    elev = set(mandatory)
    for w in range(winmask, -1, -1):
        if len(elev) == h:
            break
        elev.add(make_top(w))
    assert len(elev) == h
    family = {make_top(w) for w in range(h)}
    family |= {tags[0] | r for r in tl | caps}
    family |= {tags[1] | r for r in tr | caps}
    family |= {tags[0] | tags[1] | r for r in elev}
    generators = closure_from_generators(family)
    sizes = Counter(tuple(bool(r & tag) for tag in tags) for r in family)
    assert sizes[0,0] == sizes[1,1] == h and sizes[0,1] == sizes[1,0]
    for tag in tags:
        assert 2*sum(bool(r & tag) for r in family) == len(family)
    for side in range(2):
        pure_obs = {r & 15 for r in family if r & (tags[0] | tags[1]) == tags[side]}
        assert pure_obs == {4,5,6,7,12,13,14,15}
    m = len(family)//2
    gap = [m - sum(bool(r & (1 << j)) for r in family) for j in range(start_window+k)]
    print('physical control: k, pure, 00=11, mandatory11, total, generators, other degree gaps',
          k,sizes[0,1],h,len(mandatory),len(family),generators,(min(gap),max(gap)))


def schedule():
    # Counts for the tested 4-letter, 8-position packet. Check exact face
    # overlap, cyclic activation, and both arm sizes without constructing powers.
    P = 4**8
    b, f, n = 97, 6, 20
    L, Lshort = 2*P, 2*P-P//16
    for ell in (n, ceil((f*n+log2(4*b/(1/8)))/log2(P))):
        fixed = {(c,p) for c in range(b) for p in range(ell)}
        active = {(c,k) for c in range(b) for k in range(b) if 1 <= (k-c)%b <= f}
        assert all(sum((c,k) in active for c in range(b)) == f for k in range(b))
        assert all(sum((c,k) in fixed and c==j for c in range(b))<=1
                   for j in range(b) for k in range(n))
        V = P**(b*n-ell)
        T = V * 2**(f*n)
        # Fixed blocks used by distinct faces are disjoint.
        span = P**(b*n) - (P**ell-1)**b * P**(b*(n-ell))
        stages = [b*(T-V)+span, b*(T//L*Lshort-V)+span]
        assert 0 < stages[1] < stages[0] and span <= b*V
        print('schedule: ell, extra bit lengths by stage, overlap error < 2^-r, r',
              ell,[z.bit_length() for z in stages],f*n-1)


if __name__ == '__main__':
    for k in (9, 11):
        finish(k)
    schedule()
