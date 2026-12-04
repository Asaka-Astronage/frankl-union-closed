"""問い3・5：直積のべき F^m で、層分けを size / ⌊log2(d0(S)·d1(S))⌋（S 以下の G0・G1 の成員数の積。直積で積になる）/ 両方 に変えたときの H_x（厳密、Python int）。
因子ごとの鍵 (k, dn) を (和, 積) で合成する。d(S) は直積で積になる。x は第1因子。
T[(k,dn)] = (d,d') の行列（object 配列）、M[(k,dn)] = d のベクトル。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, math
from collections import defaultdict
import numpy as np
import hx_core as hc
import families as fk
pc = lambda v: bin(v).count('1')
def tensors(F, n, x=None):
    Fs = sorted(F)
    A = [a for a in Fs if x is None or not a >> x & 1]; B = [b for b in Fs if x is None or b >> x & 1]
    r = defaultdict(lambda: defaultdict(int))
    for a in A:
        for b in B: r[a | b][pc(a ^ b)] += 1
    T = {}; M = {}
    for S, dd in r.items():
        key = (pc(S), (sum(1 for c in A if c & ~S == 0) * sum(1 for c in B if c & ~S == 0)))
        if key not in T: T[key] = np.zeros((n + 1, n + 1), dtype=object); M[key] = np.zeros(n + 1, dtype=object)
        for d, v in dd.items():
            M[key][d] += v
            for d2, v2 in dd.items(): T[key][d, d2] += v * v2
    return T, M, len(A), len(B)
def conv2(P, Q):
    R = np.zeros((P.shape[0] + Q.shape[0] - 1, P.shape[1] + Q.shape[1] - 1), dtype=object)
    for i in range(Q.shape[0]):
        for j in range(Q.shape[1]):
            if Q[i, j]: R[i:i + P.shape[0], j:j + P.shape[1]] += P * Q[i, j]
    return R
def conv1(p, q):
    R = np.zeros(len(p) + len(q) - 1, dtype=object)
    for i in range(len(q)):
        if q[i]: R[i:i + len(p)] += p * q[i]
    return R
def mul(T, M, T2, M2):
    Tn = {}; Mn = {}
    for (k, dn), P in T.items():
        for (k2, dn2), Q in T2.items():
            key = (k + k2, dn * dn2)
            c = conv2(P, Q); m = conv1(M[(k, dn)], M2[(k2, dn2)])
            if key in Tn: Tn[key] = Tn[key] + c; Mn[key] = Mn[key] + m
            else: Tn[key] = c; Mn[key] = m
    return Tn, Mn
def H_all(T, M, N):
    """層分け 4 種 × 全条件。返り値 {層分け: (最良 H, 条件, 全対の H, 層の数)}"""
    proj = {'none': lambda k: 0, 'size': lambda k: k[0], 'd0d1_log2': lambda k: k[1].bit_length() - 1, 'size+d0d1_log2': lambda k: (k[0], k[1].bit_length() - 1)}
    res = {}
    for L, pf in proj.items():
        best = (-1, None); allv = None
        for cond in hc.conditions(N):
            kind, t = cond
            sl = slice(0, None) if kind == 'all' else slice(t, None) if kind == 'ge' else slice(0, t + 1)
            Mk = defaultdict(int); Ek = defaultdict(int)
            for key in T:
                Mk[pf(key)] += int(M[key][sl].sum()); Ek[pf(key)] += int(T[key][sl, sl].sum())
            h = sum(-(-Mk[l] ** 2 // Ek[l]) for l in Mk if Ek[l])
            if kind == 'all': allv = h; nl = sum(1 for l in Ek if Ek[l])
            if h > best[0]: best = (h, cond)
        res[L] = (best[0], best[1], allv, nl)
    return res
if __name__ == '__main__':
    which = sys.argv[1]; maxm = int(sys.argv[2])
    F, n = {'pentagon': fk.pentagon, 'eight27': fk.eight27, 'z343': fk.z11_343}[which]()
    xs = range(n) if which == 'eight27' else [0]
    T2, M2, _, _ = tensors(F, n)
    for x in xs:
        T1, M1, g0, g1 = tensors(F, n, x); T, M = T1, M1
        print(f'## {which}^m x={x} |G0|/|G1|={g0}/{g1}')
        for m in range(1, maxm + 1):
            if m > 1: T, M = mul(T, M, T2, M2)
            G0 = g0 * len(F) ** (m - 1); res = H_all(T, M, n * m)
            print(f'  m={m} n={n*m} |G0|={G0} ' + ' | '.join(f'{L}: 最良 {v[0]/G0:.4f} {v[1]} 全対 {v[2]/G0:.4f} 層{v[3]}' for L, v in res.items()), flush=True)
