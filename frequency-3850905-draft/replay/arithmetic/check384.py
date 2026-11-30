"""Independent referee checker for curve2-384462.json (Frankl 38.4462%).

Written from the specification 38.4462監査.md only (author code consulted only
to disambiguate data layout).  Standard library only, exact rationals.

Logarithms: own binary fixed-point atanh series, P bits, outward rounding,
explicit tail bound.  Everything else is exact Fraction arithmetic.

Bundled edition: python -I -B verify/check384.py [--target RATIONAL].
The on-disk input is hash-pinned. All proof comparisons use exact arithmetic.
"""
import argparse, json, sys, hashlib
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run without -O or -OO: proof checks use assertions.")
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from bisect import bisect_left

P = 150
ONE = 1 << P

def _atanh_fixed(Z, up):
    """sum_{j<NT} Z^(2j+1)/(2j+1) for fixed-point Z (value Z/2^P <= 1/3)."""
    NT = 50
    z2 = (Z * Z + (ONE - 1 if up else 0)) >> P
    pw = Z; s = 0
    for j in range(NT):
        t = pw // (2 * j + 1) if not up else -((-pw) // (2 * j + 1))
        s += t
        pw = (pw * z2 + (ONE - 1 if up else 0)) >> P
    if up:
        # tail <= (1/3)^(2NT+1)/((2NT+1)(1-1/9)), plus rounding slack 2NT units
        tail = -((-ONE * 9) // (8 * (2 * NT + 1) * 3 ** (2 * NT + 1))) + 2 * NT + 2
        s += tail
    return s

def _ln_m(m):
    """bounds (lo,hi) integers /2^P on ln m, m Fraction in [1,2)."""
    z = (m - 1) / (m + 1)
    zlo = (z.numerator * ONE) // z.denominator
    zhi = -((-z.numerator * ONE) // z.denominator)
    return 2 * _atanh_fixed(zlo, False), 2 * _atanh_fixed(zhi, True)

# ln 2 = 2 atanh(1/3)
_z = F(1, 3)
LN2 = (2 * _atanh_fixed((ONE) // 3, False), 2 * _atanh_fixed(-((-ONE) // 3), True))
assert 0 < LN2[0] < LN2[1] < ONE * F('0.693148')

@lru_cache(maxsize=None)
def ln_bounds(y):
    """y Fraction > 0 -> (lo,hi) Fractions with lo <= ln y <= hi."""
    assert y > 0
    k = y.numerator.bit_length() - y.denominator.bit_length()
    m = y / F(2) ** k
    while m >= 2: m /= 2; k += 1
    while m < 1: m *= 2; k -= 1
    lo, hi = _ln_m(m)
    if k >= 0:
        lo += k * LN2[0]; hi += k * LN2[1]
    else:
        lo += k * LN2[1]; hi += k * LN2[0]
    return F(lo, ONE), F(hi, ONE)

@lru_cache(maxsize=None)
def hb(x):
    """rational bounds of binary entropy (nats) at rational x in [0,1]."""
    x = F(x)
    assert 0 <= x <= 1
    if x == 0 or x == 1:
        return F(0), F(0)
    a = ln_bounds(x); b = ln_bounds(1 - x)
    lo = -x * a[1] - (1 - x) * b[1]
    hi = -x * a[0] - (1 - x) * b[0]
    return max(lo, F(0)), hi

def hlo(x): return hb(x)[0]

# ---------------------------------------------------------------------------
def load(path):
    def reject_noninteger(token):
        raise ValueError(f'Expected an integer or quoted rational, found {token!r}')
    raw = Path(path).read_bytes()
    return raw, json.loads(raw, parse_float=reject_noninteger, parse_constant=reject_noninteger)

def check(d, verbose=True, observer=None):
    log = (lambda *a: print(*a, flush=True)) if verbose else (lambda *a: None)
    unit = d['unit']; assert unit in (10**8, 2*10**8) and d['scale'] == 10**11
    S = d['stages']; assert S == 3
    NB = d['nprefix']; assert NB == 22
    s0 = 1 - F(d['target']); z = F(d['peel']); w = F(d['tiny'])
    assert z == F(38, 100) and w == F(9, 100)
    grid = d['grid']
    x = [F(a, unit) for a in grid]; N = len(x)
    assert all(type(a) is int for a in grid) and x[0] == 0 and x[-1] == 1
    assert all(a < b for a, b in zip(x, x[1:]))
    edges = [F(e) for e in d['binEdges']]
    assert len(edges) == NB + 2 and edges[0] == 0 and edges[-1] == 1
    assert all(a < b for a, b in zip(edges, edges[1:]))
    for key in ('spectralPlans', 'meshProfiles'):
        assert d[key]['grid'] == grid
    pairs = [(i, j) for i in range(N) for j in range(i, N)]; NP = len(pairs)

    # node entropy bounds and basic interpolation error
    L = [hb(t)[0] for t in x]
    H = [hb(t)[1] for t in x]
    err = [F(0)] * N
    for i in range(N - 1):
        l, r = x[i], x[i + 1]; dl = r - l
        m = min(l * (1 - l), r * (1 - r))
        e = 2 * dl if m == 0 else min(2 * dl, dl * dl / (8 * m))
        err[i] = max(err[i], e); err[i + 1] = max(err[i + 1], e)
    Dn = [a + b for a, b in zip(H, err)]
    log('max node width H-L', float(max(b - a for a, b in zip(L, H))))
    gap = max(a - b for a, b in zip(Dn, L))
    log('max D-L', float(gap)); assert gap < w
    if unit == 10**8 and N == 141:
        assert gap < F('.000367')

    def av(f): return [(f[i] + f[j]) / 2 for i, j in pairs]
    Lbar = av(L)

    # ---- mesh profiles (11)
    @lru_cache(maxsize=None)
    def mesh(k, b):
        assert type(k) is int and 0 <= k < len(d['meshProfiles']['profiles'])
        prof = d['meshProfiles']['profiles'][k][b]
        assert len(prof) == N and all(type(t) is int and t >= 0 for t in prof)
        a = [F(t, 10**11) for t in prof]
        for i in range(N - 1):
            l, r = x[i], x[i + 1]; dl = r - l
            if min(a[i], a[i + 1]) ** 2 >= 2 * dl: continue
            assert 0 < l and r < 1, ('mesh end', k, b, i)
            assert 2 * min(l * (1 - l), r * (1 - r)) * (a[i] + a[i + 1]) ** 2 >= dl * dl, ('mesh', k, b, i)
        return [t * t for t in a]
    def Dk(k, b): return [h + q for h, q in zip(H, mesh(k, b))]

    # ---- finite kernels (7)
    @lru_cache(maxsize=None)
    def kernel(ix):
        assert type(ix) is int and 0 <= ix < len(d['finiteGlobal'])
        st, wire = d['finiteGlobal'][ix]
        assert 0 <= st <= S
        assert wire['channel'] == 'sign'
        for column in [wire['b'], wire['c'], *wire['v']]:
            assert len(column) == N and all(type(t) is int for t in column)
        c = [F(t, unit) for t in wire['c']]; bb = [F(t, unit) for t in wire['b']]
        v = [[F(t, unit) for t in row] for row in wire['v']]
        assert len(c) == N and len(bb) == N and all(len(r) == N for r in v)
        assert all(0 <= b_ <= min(t, 1 - t) for b_, t in zip(bb, x))
        G = []
        for i, j in pairs:
            g = c[i] + c[j] - sum((r[i] - r[j]) ** 2 for r in v) / 2
            q = x[i] * x[j] + bb[i] * bb[j]
            # four probabilities of r = xy + b b
            assert 0 <= q <= min(x[i], x[j]) and 1 - x[i] - x[j] + q >= 0
            assert g <= hlo(q), ('kernel', ix, i, j)
            G.append(g)
        return st, c, v, G

    # ---- phase banks for tangent rows
    FE = 10**14
    @lru_cache(maxsize=None)
    def phase(ix):
        assert type(ix) is int and 0 <= ix <= len(d['amps'])
        if ix == 0:
            vol, amp = F('.49657477'), [t * (1 - t) for t in x]
        else:
            a = F(d['amps'][ix - 1]); assert F(1, 2) <= a <= 1
            vol, amp = F(1), [min((1 - a) * t / a, 1 - t) for t in x]
        assert all(b_ >= 0 and vol * b_ * b_ <= min(t, 1 - t) ** 2 for t, b_ in zip(x, amp))
        f = []
        for t, b_ in zip(x, amp):
            v0 = (hlo(t * t + vol * b_ * b_) * FE).__floor__()
            f.append(F(isqrt(v0 * FE), FE))
        for i, j in pairs:
            q = x[i] * x[j] + vol * amp[i] * amp[j]
            assert 0 <= q <= 1 and f[i] * f[j] <= hlo(q), ('phase', ix, i, j)
        return f

    # ---- spectral plan blocks (5),(7),(9)
    @lru_cache(maxsize=None)
    def plan(ix):
        sp = d['spectralPlans']; assert sp['unit'] == unit
        blocks = sp['plans'][ix]; assert len(blocks) == S + 1
        out = []; rho0 = None
        for blk in blocks:
            assert set(blk) == {'rho', 'u', 'c', 'v', 'w'}
            assert len(blk['rho']) == 2 and all(type(t) is int for t in blk['rho'])
            for column in [blk['c'], *blk['u'], *blk['v'], *blk['w']]:
                assert len(column) == N and all(type(t) is int for t in column)
            rho = F(*blk['rho']); rho0 = rho0 or rho; assert rho == rho0 and 0 <= rho <= 1
            u = [[F(t, unit) for t in r] for r in blk['u']]
            v = [[F(t, unit) for t in r] for r in blk['v']]
            ww = [[F(t, unit) for t in r] for r in blk['w']]
            c = [F(t, unit) for t in blk['c']]
            for i in range(N):
                assert sum(r[i] ** 2 for r in u) <= rho * x[i] * (1 - x[i]), ('rho', i)
            Sk = []
            for i, j in pairs:
                q = x[i] * x[j] + sum(r[i] * r[j] for r in u)
                assert q >= 0 and x[i] - q >= 0 and x[j] - q >= 0 and 1 - x[i] - x[j] + q >= 0
                g = c[i] + c[j] - sum((r[i] - r[j]) ** 2 for r in v) / 2
                pl = sum((r[i] - r[j]) ** 2 for r in ww) / 2
                assert g + pl <= hlo(q), ('plan', ix, i, j)
                Sk.append(g + (1 - rho) * pl)
            out.append(Sk)
        return rho0, out

    # ---- scalar lemma constants (10)
    def Lrho(rho):
        M, C, a, b = F('2.03'), F('2.46'), F('.115'), F('.37')
        beta = max(F(0), s0 - C * w)
        t = min(1 / (M * w), 4 * beta * M / rho)
        K = 1 + 2 * t * beta / M - t * t * rho / (4 * M * M)
        r = F(isqrt((K * 10**16).__floor__()), 10**8)
        assert r > 0 and r*r <= K
        return 1 / (a / r + b) ** 2
    L1, L53 = Lrho(F(1)), Lrho(F(53, 100))
    if s0 == F('.615538'):
        assert L1 == F(162137904262246890000, 34355249986801599241), L1
        assert L53 == F(216214782788989690000, 43435615152512688561), L53

    # ---- accumulators
    W = [[F(0)] * NP for _ in range(S + 1)]
    GT = {(j, b): [[F(0)] * N for _ in range(NB + 1)] for j in (1, 2) for b in range(j, S)}
    R = {(j, b, t): [F(0)] * (NB + 1) for (j, b) in GT for t in (0, 1)}
    g = [F(0)] * (S + 1)
    lo = {'E': F(0), 'U': F(0), 'V': F(0)}
    rhs = 0
    marg = [[] for _ in range(N)]
    for k, (i, j) in enumerate(pairs):
        if i == j: marg[i].append((k, j, F(1)))
        else:
            marg[i].append((k, j, F(1, 2))); marg[j].append((k, i, F(1, 2)))
    def addv(dst, src, v):
        for k, a in enumerate(src):
            if a: dst[k] += v * a

    if observer is not None:
        W, GT, R, g, lo = observer.attach(W, GT, R, g, lo)
    seen = set(); counts = {}
    EQKINDS = {'entropy', 'same', 'same2', 'gammaMarg', 'gammaEq'}
    for iseq, lst in ((False, d['leq']), (True, d['eq'])):
        for tag, v in lst:
            if observer is not None:
                observer.begin_row(v)
            assert type(tag) in (str, list)
            ta = (tag,) if isinstance(tag, str) else tuple(tag)
            assert all(type(x_) in (int, str) for x_ in ta)
            assert type(v) is int and (iseq or v >= 0)
            key = (iseq, json.dumps(ta))
            assert key not in seen, ('duplicate', ta); seen.add(key)
            kind, *a = ta
            assert (kind in EQKINDS) == iseq, ta
            counts[kind] = counts.get(kind, 0) + 1
            if kind == 'row':
                b, i, t = a; assert 0 <= b <= S and 0 <= i < N and 0 <= t <= 3
                hmin, hmax = (z, F('.693148')) if b < S else (w, z)
                for k, j, wt in marg[i]:
                    f = (s0 - x[j], x[j] - 1, hmin - Dn[j], L[j] - hmax)[t]
                    W[b][k] += v * wt * f
            elif kind == 'same':
                j, t = a; assert 1 <= j < S and t in (0, 1)
                f = [F(1)] * NP if t == 0 else av(x)
                addv(W[0], f, v); addv(W[j], f, -v)
            elif kind == 'same2':
                j, = a; assert 1 <= j < S
                f = [x[i] * x[jj] for i, jj in pairs]
                addv(W[0], f, v); addv(W[j], f, -v)
            elif kind == 'square':
                b, ix = a; su = d['square_unit']
                assert type(su) is int and su > 0
                assert 0 <= b <= S and 0 <= ix < len(d['squares'])
                assert all(type(t) is int for t in d['squares'][ix])
                uu = [F(t, su) for t in d['squares'][ix]]; assert len(uu) == N
                addv(W[b], [-uu[i] * uu[jj] for i, jj in pairs], v)
            elif kind == 'gammaMarg':
                j, b, i = a
                assert 1 <= j <= b < S and 0 <= i < N
                for k in range(NB + 1): GT[j, b][k][i] += v
                for k, _, wt in marg[i]: W[b][k] -= v * wt
            elif kind == 'gammaEq':
                j, b, k, t = a; assert 1 <= j < b < S and 0 <= k <= NB and t in (0, 1)
                f = [F(1)] * N if t == 0 else x
                addv(GT[j, b][k], f, v); addv(GT[j, j][k], f, -v)
            elif kind == 'binDrift':
                j, k, t = a; assert j in (1, 2) and 0 <= k <= NB and t in (0, 1)
                f = [edges[k] - t_ for t_ in x] if t == 0 else [t_ - edges[k + 1] for t_ in x]
                addv(GT[j, j][k], f, v)
            elif kind == 'binStop':
                j, u = a; u = F(u); assert j in (1, 2) and 0 < u < 1
                old = [max(F(0), t_ - u) for t_ in x]
                kk = bisect_left(x, u)
                if x[kk] != u:
                    eta = (u - x[kk - 1]) * (x[kk] - u) / (x[kk] - x[kk - 1])
                    old[kk - 1] -= eta; old[kk] -= eta
                addv(W[j - 1], av(old), v)
                for k in range(NB + 1):
                    l, r = edges[k], edges[k + 1]
                    if l >= u: ch = [t_ - u for t_ in x]
                    elif r > u: ch = [(t_ - l) * (r - u) / (r - l) for t_ in x]
                    else: continue
                    addv(GT[j, j][k], ch, -v)
            elif kind == 'tangent':
                j, b, t, k, ix, t0 = a; t0 = F(t0)
                assert t == 1 and 1 <= j <= b < S and 0 <= k <= NB and t0 >= 0
                f = phase(ix)
                addv(GT[j, b][k], [2 * t0 * fi - t0 * t0 for fi in f], v)
                R[j, b, t][k] -= v
            elif kind == 'gammaFinite':
                j, b, k, gi = a; assert 1 <= j <= b < S and 0 <= k <= NB and 0 <= gi < len(d['gammaFinite'])
                kix, tan = d['gammaFinite'][gi]
                _, c, vv, _ = kernel(kix)
                assert all(type(t_) is int for t_ in tan)
                dd = [F(t_, unit) for t_ in tan]; assert len(dd) == len(vv)
                f = [2 * c[l] - sum((r[l] - e) ** 2 for r, e in zip(vv, dd)) for l in range(N)]
                addv(GT[j, b][k], f, v); R[j, b, 1][k] -= v
            elif kind == 'finiteG':
                ix, = a; st, _, _, G = kernel(ix)
                addv(W[st], G, v); g[st] -= v
            elif kind == 'blend':
                assert a == [0]
                lo['E'] += v * L1 * 2 * s0; lo['U'] -= v * L1; lo['V'] -= v
            elif kind == 'meshUcurve':
                corr = av([hh - ll for hh, ll in zip(H, L)])
                k, = a
                for b in range(S + 1):
                    asq = mesh(k, b)
                    row = []
                    for p_, (i, j) in enumerate(pairs):
                        xp = x[min(i + 1, N - 1)]; ym = x[max(j - 1, 0)]
                        al = ym * (1 - xp) / (1 - xp * ym) if xp * ym != 1 else F(0)
                        xp2 = x[min(j + 1, N - 1)]; ym2 = x[max(i - 1, 0)]
                        al2 = ym2 * (1 - xp2) / (1 - xp2 * ym2) if xp2 * ym2 != 1 else F(0)
                        cij = max(F(0), F(1, 2) - al) * asq[i] + max(F(0), F(1, 2) - al2) * asq[j]
                        row.append(hlo(x[i] * x[j]) - cij - corr[p_])
                    addv(W[b], row, v)
                lo['U'] += v; rhs += v
            elif kind == 'entropy':
                assert not a
                for b in range(S + 1): addv(W[b], Lbar, v)
                lo['E'] += v; rhs += v
            elif kind == 'mesh':
                k, code = a; inner = json.loads(code)
                inner = [inner] if isinstance(inner, str) else inner
                ik, *ia = inner
                if ik == 'V':
                    assert not ia
                    for b in range(S + 1):
                        addv(W[b], av([l_ - dk for l_, dk in zip(L, Dk(k, b))]), v); g[b] += v
                    lo['V'] += v; rhs += v
                elif ik == 'spectralBlend':
                    pix, kk = ia; assert pix == 17 and kk == 0
                    rho, blocks = plan(pix); assert rho == F(53, 100)
                    assert (1 - F('.82114526')) / F('.82114526') <= rho
                    for b in range(S + 1):
                        addv(W[b], blocks[b], v)
                        addv(W[b], av([l_ - dk for l_, dk in zip(L, Dk(k, b))]), v)
                    lo['E'] += v * L53 * 2 * s0; lo['U'] -= v * L53; rhs += v
                elif ik == 'tailBest':
                    j, t = ia; assert j in (1, 2) and t == 1
                    for b in range(j, S):
                        for kk in range(NB + 1): R[j, b, t][kk] += v
                    for b in range(j, S + 1):
                        addv(W[b], av(Dk(k, b)), -v)
                    g[S] += v; lo['V'] += v; lo['E'] -= v
                else:
                    raise AssertionError(('unknown mesh', inner))
            else:
                raise AssertionError(('unsupported', ta))
    log('grid nodes', N, 'unordered pairs per kernel', NP,
        'phase kernels', phase.cache_info().currsize, 'finite kernels', kernel.cache_info().currsize)
    log('low constants at this target', L1, L53)
    log('rows', len(seen), counts)
    assert len(seen) == len(d['leq']) + len(d['eq'])
    assert F(LN2[1], ONE) < F('.693148')
    # ---- a priori lower bound (14)
    def mn(seq): return min(seq)
    cH = sum(mn(W[b]) for b in range(S)) + sum(min(F(0), g[b]) for b in range(S))
    cH += sum(mn(t_ for row in tab for t_ in row) for tab in GT.values())
    cH += sum(min(F(0), mn(r_)) for r_ in R.values())
    cM = mn(W[S]) + min(F(0), g[S])
    cL = lo['E'] + 2 * min(F(0), lo['U']) + 2 * min(F(0), lo['V'])
    A = [F(t_, 1000) for t_ in (1000, 1001, 1002, 1005, 1010, 1020, 1050, 1100, 1200, 1500, 2000, 3000, 5000)]
    def B(t):
        return max((t - max(dd - aa * ll for dd, ll in zip(Dn, L))) / aa for aa in A)
    Bz, Bw = B(z), B(w); assert Bz > 0 and Bw > 0
    lower = min(F(0), cH / (3 * Bz), cM / Bw, cL)
    log('cH', float(cH), 'cM', float(cM), 'cL', float(cL), 'B(z)', float(Bz), 'B(w)', float(Bw))
    log('normalized lower', float(lower / 10**11), 'rhs', float(F(rhs, 10**11)),
        'margin', float((lower - rhs) / 10**11))
    log('exact normalized lower', lower / 10**11)
    log('exact normalized RHS', F(rhs, 10**11))
    log('exact normalized margin', (lower - rhs) / 10**11)
    return lower, rhs, dict(cH=cH, cM=cM, cL=cL, W=W, GT=GT, R=R, g=g, lo=lo, L1=L1, L53=L53)

CERTIFICATE = Path(__file__).with_name('curve2-384462.json')
DIGEST = '381295b9277dd518819d03c6c4da050e9ddcb467cd228c9d2c3b1fcc43327756'

def read_certificate():
    raw, data = load(CERTIFICATE)
    assert hashlib.sha256(raw).hexdigest() == DIGEST, 'certificate hash mismatch'
    assert F(data['target']) == F(192231, 500000)
    assert (len(data['leq']), len(data['eq'])) == (754, 435)
    return data

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--target', help='recompute the target-dependent rows at this rational frequency')
    parser.add_argument('--weights', type=Path, help='rational target and integer multipliers on the same rows')
    parser.add_argument('--rows', type=Path, help='alternate row list on the pinned data, same proof rules')
    parser.add_argument('--data', type=Path, help='recheck tables from an alternate certificate')
    args = parser.parse_args()
    if args.data:
        raw, data = load(args.data)
        digest = hashlib.sha256(raw).hexdigest()
    else:
        data = read_certificate()
        digest = DIGEST
    if args.rows:
        assert not args.weights and not args.target
        replacement = json.loads(args.rows.read_bytes())
        assert set(replacement) == {'target', 'leq', 'eq'}
        data['leq'] = replacement['leq']
        data['eq'] = replacement['eq']
        args.target = replacement['target']
        print('rows sha256', hashlib.sha256(args.rows.read_bytes()).hexdigest())
    if args.weights:
        weights = json.loads(args.weights.read_bytes())
        assert not args.target and set(weights) == {'target', 'leq', 'eq'}
        for name in ('leq', 'eq'):
            assert len(data[name]) == len(weights[name])
            for row, multiplier in zip(data[name], weights[name]):
                assert type(multiplier) is int
                row[1] = multiplier
        args.target = weights['target']
        print('weights sha256', hashlib.sha256(args.weights.read_bytes()).hexdigest())
    if args.target:
        assert 0 < F(args.target) < F(1, 2)
        data['target'] = args.target
    assert 0 < F(data['target']) < F(1, 2)
    print('sha256', digest, 'target', data['target'], flush=True)
    lower, rhs, _ = check(data)
    print('ACCEPT' if lower > rhs else 'REJECT', flush=True)
    sys.exit(0 if lower > rhs else 1)
