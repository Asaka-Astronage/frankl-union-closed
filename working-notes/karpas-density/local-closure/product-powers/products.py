"""問い5：直積のべき F^m（密度 → 0）での H_x。小さいものは直接、他は (k,d,d') の多項式の畳み込みで厳密に（Python int）。
x は第1因子の点。T1[k][d][d'] = Σ_{|S|=k} r_x(S,d) r_x(S,d')（G0×G1 の対）、T2 は F×F の全対で同じ量。M も同様。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, itertools, math
from collections import defaultdict
import numpy as np
import hx_core as hc
import families as fk
pc = lambda v: bin(v).count('1')
def tensors(F, x=None):
    F = sorted(F)
    A = [a for a in F if x is None or not a >> x & 1]; B = [b for b in F if x is None or b >> x & 1]
    r = defaultdict(lambda: defaultdict(int))
    for a in A:
        for b in B: r[a | b][pc(a ^ b)] += 1
    T = defaultdict(int); M = defaultdict(int)
    for S, dd in r.items():
        k = pc(S)
        for d, v in dd.items():
            M[(k, d)] += v
            for d2, v2 in dd.items(): T[(k, d, d2)] += v * v2
    return dict(T), dict(M), len(A), len(B)
def mul(P, Q):
    R = defaultdict(int)
    for kp, vp in P.items():
        for kq, vq in Q.items():
            R[tuple(i + j for i, j in zip(kp, kq))] += vp * vq
    return dict(R)
def H_from(T, M, n, layered=True):
    """各条件の H（層 size、または層なし）。厳密。"""
    out = {}
    ks = sorted({k for k, _ in M})
    for cond in hc.conditions(n):
        kind, t = cond
        ok = (lambda d: True) if kind == 'all' else (lambda d: d >= t) if kind == 'ge' else (lambda d: d <= t)
        Mk = defaultdict(int); Ek = defaultdict(int)
        for (k, d), v in M.items():
            if ok(d): Mk[k] += v
        for (k, d, d2), v in T.items():
            if ok(d) and ok(d2): Ek[k] += v
        if layered: out[cond] = sum(-(-Mk[k] ** 2 // Ek[k]) for k in ks if Ek[k])
        else:
            m = sum(Mk.values()); e = sum(Ek.values()); out[cond] = -(-m * m // e) if e else 0
    return out
if __name__ == '__main__':
    chain = frozenset([0, 1, 3]); cube1 = frozenset([0, 1])
    fams = {'五角形16': fk.pentagon(), '8点27': fk.eight27(), '343': fk.z11_343(), '鎖{∅,1,12}': (chain, 2)}
    for name, xs, maxm in [('五角形16', [0], 6), ('8点27', [0, 7, 5], 5), ('343', [0], 4)]:
        F, n = fams[name]; T2, M2, _, _ = tensors(F)
        for x in xs:
            T1, M1, g0, g1 = tensors(F, x)
            T, M = T1, M1
            print(f'## {name}^m, x={x}（第1因子）, |G0|/|F|={g0}/{len(F)}')
            for m in range(1, maxm + 1):
                if m > 1: T = mul(T, T2); M = mul(M, M2)
                N = n * m; G0 = g0 * len(F) ** (m - 1)
                Hs = H_from(T, M, N); Hn = H_from(T, M, N, layered=False)
                cb = max(Hs, key=lambda c: Hs[c]); cn = max(Hn, key=lambda c: Hn[c])
                le1 = Hs[('le', 1)]
                print(f'  m={m} n={N} 密度={len(F)**m/2**N:.3e} |G0|={G0}  層size: 全対 {Hs[("all",0)]/G0:.4f} 最良 {Hs[cb]/G0:.4f} {cb}  距離≤1 {le1/G0:.4f} | 層なし最良 {Hn[cn]/G0:.4f} {cn} | 指数 log H/log|G0| = {math.log(Hs[cb])/math.log(G0):.4f}  成否={"成功" if Hs[cb]>=G0 else "失敗"}', flush=True)
