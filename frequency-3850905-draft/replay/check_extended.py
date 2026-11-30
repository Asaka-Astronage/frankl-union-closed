"""Exact verifier for shared-prefix grids and their marginal projections. The row replay derives from the supplied referee check384.py.
Binary, ternary, unequal-length, and projected tail rows are specified in RELAXATION.md.
"""
import argparse, json, sys, hashlib
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from bisect import bisect_left

SOURCE=Path(__file__).resolve().parent/'arithmetic'
sys.path.insert(0,str(SOURCE))
from check384 import hb,hlo,P,ONE,LN2,load
sys.path.append(str(Path(__file__).resolve().parent))
from convex_rows import integer_correction
from entropy_chords import verify_scalar
if not __debug__:raise RuntimeError("assertions required")
def cubert_floor(integer):
    lo=0
    hi=1 << ((integer.bit_length()+2)//3+1)
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**3<=integer:lo=mid
        else:hi=mid
    return lo
def check(d, verbose=True, observer=None):
    log = (lambda *a: print(*a, flush=True)) if verbose else (lambda *a: None)
    unit = d['unit']; assert unit in (10**8, 2*10**8) and d['scale'] == 10**11
    S = d['stages']; compact=d.get('compact',False)
    assert type(S) is int and S>=2 and type(compact) is bool
    protocols={} if compact else d['protocols']
    assert compact or set(protocols)==set(map(str,range(1,S)))
    assert all(k in ('gram','pair','triple') for k in protocols.values())
    high_weights=d.get('highWeights',[1]*S)
    assert len(high_weights)==S and all(type(w) is int and w>0 for w in high_weights)
    assert not compact or high_weights==[1]*S
    weighted='clockLengths' in d
    if weighted:
        seq=d['clockLengths']
        assert compact and 'highWeights' not in d and len(seq)==S and all(type(i)is int and i>0 for i in seq)
        high_weights=[F(S*i,sum(seq)) for i in seq]
    weights=high_weights+[1]
    NB = d['nprefix']; assert type(NB) is int and NB>=0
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

    wire_cache={}
    # ---- finite kernels (7)
    @lru_cache(maxsize=None)
    def kernel(ix):
        assert type(ix) is int and 0 <= ix < len(d['finiteGlobal'])
        st, wire = d['finiteGlobal'][ix]
        assert 0 <= st <= S
        key=json.dumps(wire,sort_keys=True)
        if key in wire_cache:return (st,*wire_cache[key])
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
        wire_cache[key]=c,v,G
        return st, c, v, G

    # ---- phase banks for tangent rows
    FE = 10**14
    @lru_cache(maxsize=None)
    def phase(ix):
        assert type(ix) is int and -1 <= ix <= len(d['amps'])
        if ix == -1:
            vol,amp=F(0),[F(0)]*N
        elif ix == 0:
            vol, amp = F('.49657477'), [t * (1 - t) for t in x]
        else:
            a = F(d['amps'][ix - 1]); assert F(1, 2) <= a <= 1
            vol, amp = F(1), [min((1 - a) * t / a, 1 - t) for t in x]
        assert all(b_ >= 0 and vol * b_ * b_ <= min(t, 1 - t) ** 2 for t, b_ in zip(x, amp))
        f = []
        for t, b_ in zip(x, amp):
            v0 = (hlo(t * t + vol * b_ * b_) * FE).__floor__()
            f.append(F(isqrt(v0 * FE), FE))
        verify_scalar(x,amp,vol,f,pairs,FE)
        return f

    @lru_cache(maxsize=1)
    def triple_feature():
        # At the diagonal of the common saturated-sign kernel; see three-variable proof.
        vals=[]
        for t in x:
            arg=(2*t)**3/2 if t<F(1,2) else (1+(2*t-1)**3)/2
            z=cubert_floor((FE**3*hlo(arg)).__floor__())
            assert F(z,FE)**3<=hlo(arg)
            vals.append(F(z,FE))
        return vals

    # ---- spectral plan blocks (5),(7),(9)
    @lru_cache(maxsize=None)
    def plan(ix):
        sp = d['spectralPlans']; assert sp['unit'] == unit
        blocks = sp['plans'][ix]; assert len(blocks) == S + 1
        out = []; rho0 = None; verified_blocks={}
        for blk in blocks:
            assert set(blk) == {'rho', 'u', 'c', 'v', 'w'}
            assert len(blk['rho']) == 2 and all(type(t) is int for t in blk['rho'])
            for column in [blk['c'], *blk['u'], *blk['v'], *blk['w']]:
                assert len(column) == N and all(type(t) is int for t in column)
            rho = F(*blk['rho']); rho0 = rho0 or rho; assert rho == rho0 and 0 <= rho <= 1
            blockkey=json.dumps(blk,sort_keys=True)
            if blockkey in verified_blocks:
                out.append(verified_blocks[blockkey]);continue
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
            out.append(Sk);verified_blocks[blockkey]=Sk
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

    affine_scale=10**10
    lift_rows={}
    if 'affineLift' in d:
        threshold=F(d['affineLift'])
        assert F(1,2)<=threshold<=1
        for i,xi in enumerate(x):
            if xi>=threshold:
                lift_rows[i]=[(2*affine_scale*hlo(xi*y)).__floor__() for y in x]
    @lru_cache(None)
    def affine(k):
        assert type(k) is int and 0<=k<len(d['affines'])
        tag=d['affines'][k]
        if tag==['zero']:return [0]*N
        if tag[0]=='finite':
            _,ix,vec=tag
            _,cc,vv,_=kernel(ix)
            assert len(vec)==len(vv) and all(type(z) is int for z in vec)
            zs=[F(z,unit) for z in vec]
            vals=[2*cc[i]-sum((r[i]-dd)**2 for r,dd in zip(vv,zs)) for i in range(N)]
        else:
            assert tag[0]=='phase' and len(tag)==3
            _,ix,t=tag;t=F(t);assert t>=0
            vals=[2*t*y-t*t for y in phase(ix)]
        old=[(v*affine_scale).__floor__() for v in vals]
        new=old.copy()
        for i,row in lift_rows.items():
            cap=min(a-b-1 for a,b in zip(row,old))
            new[i]=max(old[i],min(row[i]//2,cap))
        return new
    @lru_cache(None)
    def hull_cut(k,alts):
        flag=d.get('sharpHull',False);assert type(flag)is bool
        return integer_correction(grid,affine(k),[affine(m) for m in alts],flag)
    cr={(j,b):F(0) for j in range(S) for b in range(j,S)} if 'affines' in d else {}
    marg_aff=[[F(0)]*N for _ in range(S+1)]
    @lru_cache(None)
    def order_hinge(sign, knot):
        if sign == 0:
            assert knot == -1
            return [F(1)] * N
        assert sign in (-1, 1) and 0 <= knot < N
        den = x[knot] if sign == -1 else 1 - x[knot]
        assert den > 0
        return [max(F(0), sign * (value - x[knot])) / den for value in x]

    parts=d.get('sliceParts',0)
    assert type(parts) is int and (parts==0 or 2<=parts<=32)
    fine=[[F(0)]*N for _ in range(S*parts)]
    policies=d.get('slicePolicies',[])
    assert type(policies) is list and (not policies or parts)

    @lru_cache(None)
    def sliced_policy(pid):
        assert type(pid)is int and 0<=pid<len(policies)
        b,prof,start,ids,alts=policies[pid]
        assert type(b)is int and 0<=b<S-1 and type(prof)is int and type(start)is int
        assert len(ids)==S-b and all(type(i)is int for i in [*ids,*alts])
        def vals(k):return [F(z,affine_scale) for z in affine(k)]
        def cors(k):return [F(z,affine_scale) for z in hull_cut(k,tuple(alts))]
        k0=vals(start);neg=[F(0)]*N;sl=F(0)
        for j in range(1,N-1):
            sl+=max(F(0),(k0[j]-k0[j-1])/(x[j]-x[j-1])-(k0[j+1]-k0[j])/(x[j+1]-x[j]))
            neg[j+1]=neg[j]+sl*(x[j+1]-x[j])
        return b,prof,k0,neg,cors(start),[vals(i) for i in ids],[cors(i) for i in ids]

    # ---- accumulators
    W = [[F(0)] * NP for _ in range(S + 1)]
    GT = {(j, b): [[F(0)] * N for _ in range(NB + 1)] for j in ([] if compact else range(1,S)) for b in range(j, S)}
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
    EQKINDS = {'entropy', 'same', 'same2', 'gammaMarg', 'gammaEq', 'sliceEqual'}
    for iseq, lst in ((False, d['leq']), (True, d['eq'])):
        for tag, v in lst:
            if observer is not None:
                observer.begin_row(v)
            assert type(tag) in (str, list)
            ta = (tag,) if isinstance(tag, str) else tuple(tag)
            if ta[0]=='insideBudget':
                assert len(ta)==5 and all(type(z) is int for z in ta[1:4])
                assert type(ta[-1]) is list and all(type(z) is int for z in ta[-1])
            elif ta[0]=='affineTail':
                assert len(ta)==5 and type(ta[4]) is list and all(type(z) is int for z in ta[4])
            elif ta[0]=='compactTail':
                assert len(ta)==7 and type(ta[-1]) is list and type(ta[-2]) is list
                assert all(type(i) is int for i in ta[-2]) and all(type(t) is str for t in ta[-1])
            else:assert all(type(x_) in (int, str) for x_ in ta)
            assert type(v) is int and (iseq or v >= 0)
            key = (iseq, json.dumps(ta))
            assert key not in seen, ('duplicate', ta); seen.add(key)
            kind, *a = ta
            assert (kind in EQKINDS) == iseq, ta
            if weighted:
                assert kind in ('row','square','pairOrder','same','same2','entropy','mesh','meshUcurve','blend','finiteG','adaptiveCharge','terminalCharge','supportInterior','supportCharge','insideBudget','affineBudget','affineTail')
                if kind=='mesh':assert json.loads(a[1])[0]=='spectralBlend'
            counts[kind] = counts.get(kind, 0) + 1
            if kind == 'row':
                b, i, t = a; assert 0 <= b <= S and 0 <= i < N and 0 <= t <= 3
                hmin, hmax = (z, F('.693148')) if b < S else (w, z)
                for k, j, wt in marg[i]:
                    f = (s0 - x[j], x[j] - 1, hmin - Dn[j], L[j] - hmax)[t]
                    W[b][k] += v * wt * f
            elif kind == 'sliceEqual':
                b,l,t=a
                assert compact and 0<=b<S and 0<=l<parts-1 and t in (0,1)
                f=x if t else [1]*N
                addv(fine[b*parts+l],f,v)
                addv(marg_aff[b],f,-v)
            elif kind == 'sliceHinge':
                f,k=a
                assert compact and 0<=f<S*parts-1 and 0<k<N-1
                coeff=[max(F(0),xn-x[k]) for xn in x]
                addv(fine[f],coeff,v)
                addv(fine[f+1],coeff,-v)
            elif kind == 'sliceBudget':
                pid,l=a
                assert compact and 0<=l<parts
                b,prof,base,neg,corr,ds,cs=sliced_policy(pid)
                f=b*parts+l
                for c in range(b+1,S):
                    addv(marg_aff[c],ds[c-b],v)
                    addv(marg_aff[c],Dk(prof,c),-v)
                    addv(fine[f],cs[c-b],v)
                for j in range(l+1,parts):
                    addv(fine[b*parts+j],ds[0],F(v,parts))
                    addv(fine[b*parts+j],Dk(prof,b),-F(v,parts))
                addv(fine[f],cs[0],F(v*(parts-1-l),parts))
                addv(fine[f],base,F(v,2*parts))
                addv(fine[f],Dk(prof,b),-F(v,2*parts))
                addv(fine[f+1],neg,-F(v,8*parts))
                if f:
                    addv(fine[f-1],corr,F(v,2*parts))
                    addv(fine[f-1],neg,F(v,8*parts))
                addv(marg_aff[S],Dk(prof,S),-v)
                g[S]+=v;lo['V']+=v;lo['E']-=v
            elif kind == 'pairOrder':
                start, end, sign1, knot1, sign2, knot2 = a
                assert compact and 0 <= start < end < S
                h1 = order_hinge(sign1, knot1)
                h2 = order_hinge(sign2, knot2)
                if sign1 == 0 or sign2 == 0:
                    values = [aa*bb for aa, bb in zip(h1, h2)]
                    addv(marg_aff[start], values, v)
                    addv(marg_aff[end], values, -v)
                else:
                    f = [(h1[i]*h2[j] + h2[i]*h1[j])/2 for i, j in pairs]
                    addv(W[start], f, v)
                    addv(W[end], f, -v)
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
                j, k, t = a; assert 1 <= j < S and 0 <= k <= NB and t in (0, 1)
                f = [edges[k] - t_ for t_ in x] if t == 0 else [t_ - edges[k + 1] for t_ in x]
                addv(GT[j, j][k], f, v)
            elif kind == 'binStop':
                j, u = a; u = F(u); assert 1 <= j < S and 0 < u < 1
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
            elif kind == 'tripleTangent':
                j,b,k,t0=a; t0=F(t0)
                assert 1<=j<=b<S and 0<=k<=NB and t0>=0 and protocols[str(j)]=='triple'
                addv(GT[j,b][k],[3*t0*t0*f-2*t0**3 for f in triple_feature()],v)
                R[j,b,1][k]-=v
            elif kind == 'tangent':
                j, b, t, k, ix, t0 = a; t0 = F(t0)
                assert t == 1 and 1 <= j <= b < S and 0 <= k <= NB and t0 >= 0
                assert protocols[str(j)]=="gram" or (protocols[str(j)]=="pair" and ix==-1)
                f = phase(ix)
                addv(GT[j, b][k], [2 * t0 * fi - t0 * t0 for fi in f], v)
                R[j, b, t][k] -= v
            elif kind == 'gammaFinite':
                j, b, k, gi = a; assert 1 <= j <= b < S and 0 <= k <= NB and 0 <= gi < len(d['gammaFinite'])
                assert protocols[str(j)]=='gram'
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
            elif kind in ('adaptiveCharge','terminalCharge'):
                j,profile,offset=a
                assert compact and (weighted or high_weights==[1]*S)
                terminal=kind=='terminalCharge'
                assert (j==S and 0<=F(d['absenceCap'])<=1) if terminal else 1<=j<S
                assert 0<=profile<len(d['meshProfiles']['profiles'])
                from check384 import ln_bounds
                penalty=F(0)
                for k in range(j):
                    B=min(F('.8'),max(F('.01'),2*F(d['survivalFit'][k+1])-1+F(offset)))
                    plus,hi=ln_bounds(1+B);minus=ln_bounds(1-B)[0]
                    gain=[]
                    err=[(xr-xl)**2/(2*(1-B**2)) if xl<(1+B)/2 and xr>F(1,2) else 0
                         for xl,xr in zip(x,x[1:])]
                    for i,xx in enumerate(x):
                        raw=0 if 2*xx<=1 else (hlo(F(1,2))-hb(xx)[1] if 2*xx<=1+B else plus*xx+minus*(1-xx))
                        gain.append(raw-max(([0]+err)[i],(err+[0])[i]))
                    # For the half-current prefix use the preceding cap again.
                    addv(marg_aff[k],gain,v*(weights[k]+(weights[j]/F(2) if not terminal and k+1==j else 0)))
                    penalty+=hi*(weights[k]+(weights[j] if not terminal and k+1==j else 0))
                if terminal:addv(marg_aff[0],[penalty*F(d['absenceCap'])]*N,-v)
                else:addv(marg_aff[j],[0]*(N-1)+[penalty],-v)
                for k in range(j,S+1):
                    addv(marg_aff[k],Dk(profile,k),weights[k]*(-F(v,2) if k==j and not terminal else -v))
                lo['E']-=v
            elif kind=='orderedCharge':
                j, profile, bias = a
                assert compact and high_weights==[1]*S and 1<=j<S
                assert 0<=profile<len(d['meshProfiles']['profiles'])
                beta=F(bias)
                assert 0<beta<1
                from check384 import ln_bounds
                plus,upper=ln_bounds(1+beta)
                minus=ln_bounds(1-beta)[0]
                kink=next(node for node in x if plus*node+minus*(1-node)>=0)
                gain=[(plus-minus)*max(F(0),node-kink) for node in x]
                for k in range(j):
                    addv(marg_aff[k],gain,v if k+1<j else 3*F(v,2))
                endpoint=[0]*(N-1)+[upper]
                addv(marg_aff[j],endpoint,-(j+1)*v)
                for k in range(j,S+1):
                    addv(marg_aff[k],Dk(profile,k),-F(v,2) if k==j else -v)
                lo['E']-=v
            elif kind in ('supportCharge','supportInterior'):
                j, c, plan_id, bias = a
                assert compact and (weighted or high_weights == [1]*S) and 0 < j <= c < S
                beta = F(bias)
                assert 0 < beta < 1 and 0 <= plan_id < len(d['meshProfiles']['profiles'])
                from check384 import ln_bounds
                active = ln_bounds(1+beta)[0]
                present = ln_bounds(1-beta)[0]
                gain = [(active*xn if xn<1 else 0) + present*(1-xn) for xn in x]
                addv(marg_aff[c],gain,v*sum(weights[:j]))
                for stage in range(j,S+1):
                    wt=F(v,2) if kind=='supportInterior' and stage==j else v
                    addv(marg_aff[stage],Dk(plan_id,stage),-wt*weights[stage])
                if kind=='supportInterior':
                    assert j==c
                    if j+1<S:
                        addv(marg_aff[j+1],gain,weights[j]*F(v,2))
                    else:
                        # h(x) <= -x log(1/3)-(1-x) log(2/3) on x<1.
                        # At x=1 the entropy is zero, so the first term
                        # only needs the insertable absence mass.
                        num=z+(1-s0)*ln_bounds(F(2,3))[0]
                        dmin=max(F(0),num/ln_bounds(F(3))[1])
                        end=[dmin*active+present*(1-xn) for xn in x]
                        addv(marg_aff[j],end,weights[j]*F(v,2))
                lo['E'] -= v
            elif kind == 'insideBudget':
                b, plan_id, candidate, alts = a
                assert compact and 'affines' in d and 0 <= b < S-1
                for c in range(b+1,S):
                    cr[b+1,c] += v
                    addv(marg_aff[c], Dk(plan_id,c), -v*weights[c])
                addv(marg_aff[S], Dk(plan_id,S), -v)
                g[S] += v
                lo['V'] += v
                lo['E'] -= v
                base = [F(height,affine_scale) for height in affine(candidate)]
                curv = [F(0)]*N
                slope = F(0)
                for node in range(1,N-1):
                    l = (base[node]-base[node-1])/(x[node]-x[node-1])
                    r = (base[node+1]-base[node])/(x[node+1]-x[node])
                    slope += max(F(0),l-r)
                    curv[node+1] = curv[node]+slope*(x[node+1]-x[node])
                addv(marg_aff[b], base,weights[b]*F(v,2))
                addv(marg_aff[b], Dk(plan_id,b),-weights[b]*F(v,2))
                addv(marg_aff[b+1],curv,-weights[b]*F(v,8))
                if b:
                    corr = [F(z,affine_scale) for z in hull_cut(candidate,tuple(alts))]
                    addv(marg_aff[b-1], corr,weights[b]*F(v,2))
                    addv(marg_aff[b-1],curv,weights[b]*F(v,8))
            elif kind == 'affineBudget':
                j0,k=a
                assert compact and 'affines' in d and 0<=j0<S
                for b in range(j0,S):
                    cr[j0,b]+=v
                    addv(marg_aff[b],Dk(k,b),-v*weights[b])
                addv(marg_aff[S],Dk(k,S),-v)
                g[S]+=v;lo['V']+=v;lo['E']-=v
            elif kind == 'affineTail':
                j0,b,k,alts=a
                assert compact and 0<=j0<=b<S
                addv(marg_aff[b],[F(z,affine_scale) for z in affine(k)],v*weights[b])
                if j0:
                    addv(marg_aff[j0-1],[F(z,affine_scale) for z in hull_cut(k,tuple(alts))],v*weights[b])
                cr[j0,b]-=v
            elif kind == 'compactTail':
                j0,k,u,B,ids,ts=a
                assert compact and type(j0) is int and 0<=j0<S
                assert type(u) is int and 0<u<N and type(B) is int and B>0
                assert len(ids)==len(ts)==S-j0
                total=F(0)
                for b,(ix,tstr) in enumerate(zip(ids,ts),j0):
                    f=phase(ix);t0=F(tstr)
                    assert t0>0 and 2*B*x[u]<=t0 and all(fi<=B*xn for fi,xn in zip(f,x))
                    upper=Dk(k,b)
                    addv(W[b],av([2*t0*fi-di for fi,di in zip(f,upper)]),v)
                    total+=t0*t0
                cut=[min(F(1),xn/x[u]) for xn in x] if j0 else [F(1)]*N
                addv(W[max(0,j0-1)],av(cut),-v*total)
                addv(W[S],av(Dk(k,S)),-v)
                g[S]+=v;lo['V']+=v;lo['E']-=v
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
                    addv(W[b], row, v*weights[b])
                lo['U'] += v; rhs += v
            elif kind == 'entropy':
                assert not a
                for b in range(S + 1): addv(W[b], Lbar, v*weights[b])
                lo['E'] += v; rhs += v
            elif kind == 'mesh':
                k, code = a; inner = json.loads(code)
                inner = [inner] if isinstance(inner, str) else inner
                ik, *ia = inner
                if ik == 'V':
                    assert not ia
                    for b in range(S + 1):
                        addv(W[b], av([l_ - dk for l_, dk in zip(L, Dk(k, b))]), v*weights[b]); g[b] += v*weights[b]
                    lo['V'] += v; rhs += v
                elif ik == 'spectralBlend':
                    pix, kk = ia; assert pix == 17 and kk == 0
                    rho, blocks = plan(pix); assert rho == F(53, 100)
                    assert (1 - F('.82114526')) / F('.82114526') <= rho
                    for b in range(S + 1):
                        addv(W[b], blocks[b], v*weights[b])
                        addv(W[b], av([l_ - dk for l_, dk in zip(L, Dk(k, b))]), v*weights[b])
                    lo['E'] += v * L53 * 2 * s0; lo['U'] -= v * L53; rhs += v
                elif ik == 'tailBest':
                    j, t = ia; assert 1 <= j < S and t == 1
                    for b in range(j, S):
                        for kk in range(NB + 1): R[j, b, t][kk] += v*weights[b]
                    for b in range(j, S + 1):
                        addv(W[b], av(Dk(k, b)), -v*weights[b])
                    if protocols[str(j)]!='triple':
                        g[S] += v; lo['V'] += v
                    lo['E'] -= v
                else:
                    raise AssertionError(('unknown mesh', inner))
            else:
                raise AssertionError(('unsupported', ta))
    if parts:
        for b in range(S):
            rows=fine[b*parts:(b+1)*parts]
            mins=[min(col) for col in zip(*rows)]
            addv(marg_aff[b],mins,parts)
    if cr:
        for b in range(S+1):addv(W[b],av(marg_aff[b]),1)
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
    cH+=sum(min(F(0),value) for value in cr.values())
    if 'peerCap' in d:
        from rank_bound_binary import lower as rank_lower
        cH+=rank_lower(d,W,x,Dn,s0,z)-sum(mn(W[b]) for b in range(S))
    cM = mn(W[S]) + min(F(0), g[S])
    cL = lo['E'] + 2 * min(F(0), lo['U']) + 2 * min(F(0), lo['V'])
    A = [F(t_, 1000) for t_ in (1000, 1001, 1002, 1005, 1010, 1020, 1050, 1100, 1200, 1500, 2000, 3000, 5000)]
    def B(t):
        return max((t - max(dd - aa * ll for dd, ll in zip(Dn, L))) / aa for aa in A)
    Bz, Bw = B(z), B(w); assert Bz > 0 and Bw > 0
    lower = min(F(0), cH / (sum(high_weights) * Bz), cM / Bw, cL)
    log('cH', float(cH), 'cM', float(cM), 'cL', float(cL), 'B(z)', float(Bz), 'B(w)', float(Bw))
    log('normalized lower', float(lower / 10**11), 'rhs', float(F(rhs, 10**11)),
        'margin', float((lower - rhs) / 10**11))
    log('exact normalized lower', lower / 10**11)
    log('exact normalized RHS', F(rhs, 10**11))
    log('exact normalized margin', (lower - rhs) / 10**11)
    return lower, rhs, dict(cH=cH, cM=cM, cL=cL, W=W, GT=GT, R=R, g=g, lo=lo, L1=L1, L53=L53)

if __name__=='__main__':
    raw,data=load(sys.argv[1])
    print('sha256',hashlib.sha256(raw).hexdigest(),'target',data['target'],flush=True)
    assert 0<F(data['target'])<F(1,2)
    if 'peerCap' in data:print('CONDITIONAL on at most',data['peerCap'],'other high coordinates',flush=True)
    if 'absenceCap' in data:print('CONDITIONAL terminal true absence mass <=',data['absenceCap'],flush=True)
    lower,rhs,_=check(data)
    print('ACCEPT' if lower>rhs else 'REJECT')
    sys.exit(0 if lower>rhs else 1)
