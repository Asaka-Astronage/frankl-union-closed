"""Independent checks by trace tables, full row signatures and integer counts."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import comb
import numpy as np
import search
import spectral


def closure_check(rows):
    s = set(rows)
    return all(x | y in s for x, y in combinations(s, 2))


def gate_check(n, gens, expected):
    # Evaluate the truth table on both inputs. The second input permutes the
    # tag columns; the search instead permutes generators and unions bitsets.
    t = np.arange(1 << n)
    x = (t[:, None] >> np.arange(n)) & 1
    perm = [j ^ 1 if j ^ 1 < n else j for j in range(n)]
    t2 = x[:, perm] @ (1 << np.arange(n))
    def gate(v):
        return np.logical_or.reduce([(v & g) == g for g in gens])
    a, b = gate(t), gate(t2)
    ok = np.column_stack([a & b, a, b, a & b])
    totals = ok.sum(axis=0)
    weights = ok.sum(axis=1)
    assert totals[0] == totals[3] and totals[1] == totals[2]
    assert all(ok[-1 ^ (1 << j), 3] for j in range(n))
    assert (weights.sum(), max(weights @ x), totals[3]) == expected


def direct_blocks(rows, n):
    vals = np.array([[(x >> i) & 1 for i in range(n)] for x in rows], dtype=np.int64)
    masks = np.array(rows)
    groups = Counter()
    for x in rows:
        signatures = vals[(masks & x) == masks].T
        blocks = {}
        for i in range(n):
            if x >> i & 1:
                blocks.setdefault(signatures[i].tobytes(), []).append(i)
        groups.update(tuple(b) for b in blocks.values())
    return vals, groups


def all_spectra(rows, n):
    vals, groups = direct_blocks(rows, n)
    # Four membership patterns evaluated in parallel for all pairs of probes.
    a, b = np.triu_indices(len(rows))
    label = 2*vals[a] + vals[b]
    matrices = np.zeros((len(a), n, n))
    for block, multiplicity in groups.items():
        bits = label[:, block]
        for i, u in enumerate(block):
            same = bits == bits[:, i:i+1]
            matrices[:, u, block] += multiplicity * same / same.sum(axis=1)[:, None]
    return np.linalg.eigvalsh(matrices / len(rows))[:, -1]


audit_counts = Counter()
def spectral_check(rows, n, val, probes):
    high = max(sum(x >> i & 1 for x in rows) for i in range(n))
    y, z = probes
    for i in range(n):
        eq = [j for j in range(n) if (y >> i ^ y >> j) & 1 == 0
              and (z >> i ^ z >> j) & 1 == 0]
        if len(eq) == 1 and sum(x >> i & 1 for x in rows) == high:
            assert abs(val - high/len(rows)) < 1e-12
            audit_counts['exact singleton'] += 1
            return
    assert abs(val - max(all_spectra(rows, n))) < 1e-12
    audit_counts['all matrices'] += 1


def boundary(rows, n):
    """Two low bits mark the pair. Return strict/equals or None."""
    cells = [{x >> 2 for x in rows if (x & 3) == p} for p in range(4)]
    d, b, b2, d2 = map(len, cells)
    if not 0 < d == d2 or not b == b2 or b <= d:
        return None
    M = len(rows)
    B = sum((x ^ (1 << j)) not in cell for cell in cells
            for x in cell for j in range(n))
    holes = sum(not (x >> j & 1) and (x | (1 << j)) not in cell
                for cell in cells for x in cell for j in range(n))
    excess = sum(2*(x >> 2).bit_count()-n for x in rows)
    assert B == excess + 2*holes
    gap = (1 << B) * d**(M+2*d) - b**(M+2*d)
    assert gap >= 0
    # Recognise the claimed equality structure, without rounded logarithms.
    tag_cube = set(range(1 << n))
    def cube(cell):
        lo, hi = (1 << n) - 1, 0
        for x in cell:
            lo &= x
            hi |= x
        return {x for x in tag_cube if x & lo == lo and x | hi == hi}
    arm_min = [min(cells[k]) for k in (1, 2)]
    up = [{x for x in tag_cube if x & s == s} for s in arm_min]
    model = (not (arm_min[0] & arm_min[1]) and up == cells[1:3]
             and cells[3] == up[0] & up[1] and cells[0] == cube(cells[0]))
    assert model == (gap == 0)
    return 'equality' if gap == 0 else 'strict'


def finite_checks():
    hits = Counter()
    num = 0
    for mask in range(1, 1 << 16):
        rows = [x for x in range(16) if mask >> x & 1]
        if not closure_check(rows):
            continue
        num += 1
        for i, j in combinations(range(4), 2):
            order = [i, j] + [k for k in range(4) if k not in (i, j)]
            rr = [sum(((x >> k) & 1) << l for l, k in enumerate(order)) for x in rows]
            kind = boundary(rr, 2)
            if kind:
                hits[kind] += 1
    print('four labels closed nonempty families', num, 'fair negative pairs', dict(hits))
    assert hits == {'equality': 48}
    rows = []
    for tag in range(16):
        a, b = (tag & 7).bit_count() >= 2, bool(tag & 8)
        rows += [4*tag+p for p, ok in enumerate([a and b, a, b, a and b]) if ok]
    assert closure_check(rows) and boundary(rows, 4) == 'strict'
    print('six-point majority example gives strict boundary inequality')
    # Independently vary the 00 subcube, including fixed zeros.
    tests = 0
    for m in range(1, 4):
        n = 2*m+1
        left, right = (1 << m) - 1, ((1 << m)-1) << m
        for fixed in combinations(range(n), 2*m):
            fmask = sum(1 << k for k in fixed)
            for sign in range(1 << (2*m)):
                value = sum(((sign >> a) & 1) << k for a,k in enumerate(fixed))
                rows = [4*x+p for x in range(1 << n) for p, ok in enumerate(
                    [x & fmask == value, x & left == left, x & right == right,
                     x & (left|right) == left|right]) if ok]
                assert closure_check(rows) and boundary(rows, n) == 'equality'
                tests += 1
    print('constructed equality families with variable 00 cube', tests)


def lift_checks():
    # Every union-closed support on two bits and every assignment of weights 1,2,3.
    count = 0
    for mask in range(1, 16):
        support = [p for p in range(4) if mask >> p & 1]
        if not closure_check(support):
            continue
        for weights in product(range(1,4), repeat=len(support)):
            n = sum(w-1 for w in weights)
            top = (1 << n)-1
            rows = []
            k = 0
            for s,w in zip(support, weights):
                rows.append(4*top+s)
                for j in range(k,k+w-1):
                    rows.append(4*(top^(1 << j))+s)
                k += w-1
            assert closure_check(rows)
            assert [sum(x % 4 == s for x in rows) for s in support] == list(weights)
            ss = set(rows)
            assert all(x | (1 << j) in ss for x in rows for j in range(2,n+2))
            count += 1
    print('all two-mark supports, weights 1..3', count)

    # Materialize a lifted nonmonotone trace law with two private coatoms.
    # The balanced increasing gate on 3 bits is majority.
    base = {0:[3], 1:[3,2], 2:[3,1], 3:[3]}
    rows = []
    for tag in range(64):
        latent = int((tag & 7).bit_count() >= 2) + 2*int((tag >> 3).bit_count() >= 2)
        rows += [4*tag+s for s, codes in base.items() if latent in codes]
    assert closure_check(rows)
    freq = [Q(sum(x>>i & 1 for x in rows),len(rows)) for i in range(8)]
    assert freq == [Q(1,2)]*2 + [Q(2,3)]*6
    print('majority lift full enumeration', len(rows), 'rows', freq[:3])

    # Empty-member variant with weights (1,1,1,3); move the whole 00 fibre.
    rows = []
    for tag in range(64):
        latent = int((tag & 7).bit_count() >= 2) + 2*int((tag >> 3).bit_count() >= 2)
        rows += [4*tag+p for p, ok in enumerate([tag & 3 == 0, latent == 3,
                     latent == 3, latent in (1,2,3)]) if ok]
    assert closure_check(rows) and 0 in rows
    counts = Counter(x % 4 for x in rows)
    assert [counts[p] for p in range(4)] == [16,16,16,48]
    assert max(sum(x >> i & 1 for x in rows) for i in range(2,8)) < 64
    print('empty-member replacement',len(rows),'rows, marked maximum',Q(2,3),
          'cooccurrence',Q(1,2))

    # For the large explicit example count completions of a bit fixed at one;
    # this never uses the pivotal-probability expression checked against it.
    m, L = 5, 1025
    H = 1 << (L-1)
    positive_and_one = sum(comb(L-1, k) for k in range((L+1)//2-1, L))
    for with_zero in [False, True]:
        mult = [int(with_zero), 1<<m, 1<<m, 1]
        observed = Counter()
        total_bit = 0
        for code in range(1 << (2*m)):
            left = code & ((1<<m)-1) == (1<<m)-1
            right = code >> m == (1<<m)-1
            for mark, ok in enumerate((with_zero and left and right,
                                        left, right, left and right)):
                if ok:
                    observed[mark] += 1
                    total_bit += code & 1
        assert [observed[p] for p in range(4)] == mult
        M0 = sum(mult)
        requiring = mult[0] + mult[1] + mult[3]
        actual = (Q(requiring, M0)*Q(positive_and_one, H)
                  + Q(M0-requiring, 2*M0))
        ref = Q(1,2)+Q(requiring, 2*M0)*Q(comb(L-1,(L-1)//2), H)
        via_codes = (total_bit*Q(positive_and_one,H)
                     + (M0-total_bit)*(1-Q(positive_and_one,H)))/M0
        assert actual == ref == via_codes
        p = Q(mult[1]+mult[3], M0)
        if not with_zero:
            assert actual < p and Q(mult[3],M0) == 2*p-1
        print('m,L',m,L,'00 present',with_zero,'M factor',M0,'times 2^',2*m*(L-1),
              'p_mark',p,'c',Q(mult[3],M0),'p_aux',f'{float(actual):.12f}')
    # A numerically visible exactly balanced tribes gate.
    w,t = 2,2
    n = w*t
    truth = {x for x in range(1<<n) if (x & 3) == 3 or (x >> 2) == 3}
    before = len(truth)
    for x in sorted(set(range(1<<n))-truth, key=lambda u:(-u.bit_count(),u)):
        if len(truth) == 1 << (n-1):
            break
        truth.add(x)
    infl = [Q(sum(((x^(1<<j)) in truth) != (x in truth) for x in range(1<<n)),1<<n)
            for j in range(n)]
    assert all((x | (1<<j)) in truth for x in truth for j in range(n))
    assert len(truth) == 1 << (n-1)
    print('balanced tribes test',before,'to',len(truth),'influences',infl)


def signed_check():
    # Construct Huang's matrix recursively, then take actual principal minors.
    for m in (1,2,3):
        n = 2*m
        cube = np.zeros((1,1),dtype=int)
        for _ in range(n):
            ident = np.eye(len(cube),dtype=int)
            cube = np.block([[cube,ident],[ident,-cube]])
        assert np.array_equal(cube @ cube,n*np.eye(1<<n))
        top = (1<<n)-1
        left, right = (1<<m)-1, ((1<<m)-1)<<m
        cells = [[0],[x for x in range(1<<n) if x&left==left],
                 [x for x in range(1<<n) if x&right==right],[top]]
        rows = [4*x+p for p,cell in enumerate(cells) for x in cell]
        M = len(rows)
        reduced = [cube[np.ix_(cell,cell)] for cell in cells]
        defect = n*M-sum(int(np.trace(a@a)) for a in reduced)
        assert defect == (M+2)*m
        assert boundary(rows,n) == 'equality'
        assert closure_check(rows)
        high = Q(max(sum(x>>j & 1 for x in rows) for j in range(n+2)),M)
        target = Q(1,2)+Q(defect-2*n,2*n*M)
        assert high == target
        assert abs(max(all_spectra(rows,n+2))-float(target)) < 1e-12
        print('signed compression, nonmonotone 00',m,'rows',M,'trace defect',
              defect,'upward holes',n,'Lambda2',high)


def controls():
    for n in range(10,15):
        top = (1<<n)-1
        rows = list(range(32)) + [top^(1<<j) for j in range(5,n)] + [top]
        assert closure_check(rows)
        freq = [Q(sum(x >> i & 1 for x in rows), len(rows)) for i in range(n)]
        old = sum(p*p for p in freq)/sum(freq)
        val, probes, _ = spectral.best_pair(rows, rows, n)
        spectral_check(rows,n,val,probes)
        assert old < Q(1,2) and abs(val - max(freq)) < 1e-12
        print('near twins',n,len(rows),'old',old,'Lambda2',max(freq))
    cube = list(range(16))
    assert np.max(abs(all_spectra(cube,4)-.5)) < 1e-14
    hard = [0,7,11,13,15]
    score = max(all_spectra(hard,4))
    assert score < .8 and abs(spectral.best_pair(hard,hard,4)[0] - score) < 1e-12
    copied = [x | (x & 1)<<4 for x in hard]
    patterns = list(zip(*[[(x>>i)&1 for i in range(5)] for x in copied]))
    assert [patterns.index(c) for c in patterns] == [0,1,2,3,0]
    assert list(dict.fromkeys(patterns)) == patterns[:4]
    print('powerset Lambda2',.5,'strict 4-point control Lambda2',score, '< 4/5; twin quotient recovered')


if __name__ == '__main__':
    finite_checks()
    lift_checks()
    signed_check()
    controls()
    search.proposals(gate_check)
    spectral.run(spectral_check)
    print('spectral verification incl. five controls', dict(audit_counts))
