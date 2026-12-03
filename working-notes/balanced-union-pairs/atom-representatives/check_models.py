"""Test four-cell models and the entropy inequalities on finite, biased supports."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import log2
from check_fibres import atom_charges, bits, cells, stats, union_all


def local_models():
    # Nonempty upsets and the bias comparison on each, including dimensions
    # larger than those left inside the tagged examples.
    from check_projection import closed_families
    for k in (1,2,3,4):
        up = []
        for family in closed_families(k):
            C = set(family)
            if all(s | (1<<i) in C for s in C for i in range(k)):
                up.append(C)
        whole = 1 << k
        for U in up:
            for t in (2,3,4):
                # q=2**(-t), denominator of mu_q is 2**(tk).
                assert sum(((1<<t)-1)**(k-s.bit_count()) for s in U) <= len(U)**t
            for v in (1/96,1/8,1/4):
                q = 2**(-1-v)
                mass = sum(q**s.bit_count()*(1-q)**(k-s.bit_count()) for s in U)
                assert mass <= (len(U)/whole)**(1+v) + 1e-12
            for V in up:
                assert whole*len(U & V) >= len(U)*len(V)
        print('cube', k, 'nonempty upsets', len(up), 'Harris pairs', len(up)**2)


def expansions(t):
    """Exact histogram of projected private patterns at one exterior trace."""
    r = (t-1)//2
    cube, arm = 64**t, 512**t
    seed = [p for p in range(64) if any(p & q == q for q in (3,12,48))]
    n = 64 * 37**(t-1)
    assert (len(seed), sum(bool(s&1) for s in seed)) == (37,23)
    targets = (cube >> r, (arm-cube//2) >> r, ((arm-cube//2) >> r)+cube//2)
    if r == 0:
        # Only the largest trace exists in this case.
        targets = (targets[0], targets[2])
    assert all(v >= n and (v-n)%4 == 0 for v in targets)
    for size in targets:
        extras = (size-n)//4
        repeats = 9*37**(t-1)
        assert 37**t + 3*repeats+4*extras == size
        assert 2*(23*37**(t-1)+repeats+2*extras) == size
        if t <= 3:
            patterns = Counter(sum(s<<(6*i) for i,s in enumerate(row))
                               for row in product(seed,repeat=t))
            for q in (3,12,48):
                patterns[sum(q<<(6*i) for i in range(t))] += repeats+extras
            patterns[cube-1] += extras
            assert sum(patterns.values()) == size and min(p.bit_count() for p in patterns) == 2*t
            assert all(sum(v for p,v in patterns.items() if p&b)*2 == size for b in bits(cube-1))
    if r:
        base = targets[1]
        assert (1<<r)*base + cube//2 == arm
        assert 2*((1<<(r-1))*base+cube//2)+cube//2 == arm+cube
    print('counts', t, 'external bits',r,'h,a',cube,arm,'H rows per trace',targets[0],
          'private support per trace',len(seed)**t)
    return seed


def materialize():
    # One hole unique to each extra row in any one cell. Only their unions
    # with themselves preserve a hole across two inputs with holes.
    seed = expansions(1)
    counts_h = Counter({s:1 for s in seed})
    for p in (3,12,48):
        counts_h[p] += 9
    counts_a = counts_h.copy()
    for p in (3,12,48,63):
        counts_a[p] += (512-64)//4
    hidden_count = sum(sum(v-1 for v in c.values()) for c in (counts_a,counts_a,counts_h))
    first = 8
    core = ((1<<hidden_count)-1)<<first
    tag_x,tag_y = 64,128
    family = {core|p for p in range(64)}
    bit_index = first
    for tag, counts in ((tag_x,counts_a),(tag_y,counts_a),(tag_x|tag_y,counts_h)):
        for p,n in counts.items():
            base = core|p|tag
            family.add(base)
            for _ in range(n-1):
                family.add(base ^ (1<<bit_index))
                bit_index += 1
    assert bit_index == first + hidden_count
    for x in family:
        for y in family:
            assert x|y in family
    D,A,B,H = cells(family,tag_x,tag_y)
    assert (len(D),len(A),len(B),len(H)) == (64,512,512,64)
    counts = [sum(bool(s & i) for s in family) for i in bits(union_all(family))]
    assert set(counts[:8]) == {len(family)//2}
    assert set(counts[8:]) == {len(family)-1}
    t,he,f,d,l = stats(A,0,63)
    edge_tests = Counter()
    atom_charges(A,D,0,63,edge_tests,1)
    assert edge_tests['one-atom strict loss'] > 0
    print('materialized', len(family), 'rows;',hidden_count,'hidden columns; degrees',
          counts[0], counts[-1], 'arm f,d,L',*(round(v,6) for v in (f,d,l)))
    print('marker model single-atom comparisons', dict(edge_tests))


def constants():
    # H_2((7/8)^5) > (9/5) H_2(1/8) by exponentiating in base 2.
    n = 8**5
    b = 7**5
    assert (n**n)**5 * (7**7)**(9*(n//8)) > (
        (b**b * (n-b)**(n-b))**5 * (8**8)**(9*(n//8)))
    coef = (Fraction(4,27) - Fraction(20,192)*Fraction(2,3))/(1+20*192)
    assert coef == Fraction(17,829656) > Fraction(1,50000)
    # h_2(3/4) > 4/5 and kappa_4096(1/4096)>128.
    assert 3**5 < 2**8 and Fraction(4096,2*14)>128
    assert Fraction(2,3) - Fraction(2,15)*Fraction(4096,4095) - Fraction(1,64) > Fraction(1,2)
    print('critical ambiguity coefficient >=',coef, 'flat case shared entropy > (1/2) log a')


if __name__ == '__main__':
    local_models()
    materialize()
    for t in (2,3,5,9):
        expansions(t)
    constants()
