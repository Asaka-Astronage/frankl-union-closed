"""step2 F（著者）：H_x の共通計算。整数だけ（numpy int64／Python int）。
族は整数（ビット集合）の集まり。x は座標。
table(F,n,x) -> (S の配列, R[s,d] = 和が S で距離 d の対 (a,b)∈G0×G1 の数)
"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, itertools
import numpy as np

def table(F, n, x):
    F = sorted(F)
    A0 = np.array([a for a in F if not a >> x & 1], dtype=np.int64)
    A1 = np.array([a for a in F if a >> x & 1], dtype=np.int64)
    if len(A0) == 0 or len(A1) == 0:
        return A0, A1, np.zeros(0, np.int64), np.zeros((0, n + 1), np.int64)
    U = (A0[:, None] | A1[None, :]).ravel()
    D = np.bitwise_count(A0[:, None] ^ A1[None, :]).ravel().astype(np.int64)
    key = U * (n + 1) + D
    uk, cnt = np.unique(key, return_counts=True)
    S = uk // (n + 1); d = uk % (n + 1)
    us, inv = np.unique(S, return_inverse=True)
    R = np.zeros((len(us), n + 1), np.int64)
    R[inv, d] = cnt
    return A0, A1, us, R

def conditions(n):
    """距離の条件の一覧：('all',0), ('ge',t) t=2..n, ('le',t) t=1..n-1"""
    c = [('all', 0)]
    c += [('ge', t) for t in range(2, n + 1)]
    c += [('le', t) for t in range(1, n)]
    return c

def rvec(R, cond):
    kind, t = cond
    if kind == 'all': return R.sum(axis=1)
    if kind == 'ge': return R[:, t:].sum(axis=1)
    return R[:, :t + 1].sum(axis=1)

def H_layers(r, lam):
    """r: 各出力の多重度（0 は出力でない）, lam: 各出力の層の番号（整数）。Σ_層 ⌈M²/E⌉ と層の数。整数で厳密。"""
    m = r > 0
    if not m.any(): return 0, 0
    r = r[m]; lam = lam[m]
    ul, inv = np.unique(lam, return_inverse=True)
    if int(r.sum()) < 2 ** 31:          # int64 で桁あふれしない範囲（M² < 2^62）
        M = np.zeros(len(ul), np.int64); np.add.at(M, inv, r)
        E = np.zeros(len(ul), np.int64); np.add.at(E, inv, r * r)
        return int((-(-(M * M) // E)).sum()), len(ul)
    Mi = [0] * len(ul); Ei = [0] * len(ul)
    for i, v in zip(inv.tolist(), r.tolist()): Mi[i] += v; Ei[i] += v * v
    return sum(-(-Mv * Mv // Ev) for Mv, Ev in zip(Mi, Ei)), len(ul)

def popc(arr): return np.bitwise_count(arr).astype(np.int64)

def layer_keys(F, n, x, us):
    """出力 S ごとの層の鍵いろいろ。"""
    Fa = np.array(sorted(F), dtype=np.int64)
    sub = (Fa[None, :] & ~us[:, None]) == 0          # C ⊆ S
    sup = (us[:, None] & ~Fa[None, :]) == 0          # C ⊇ S
    hasx = (Fa >> x & 1) == 1
    d_all = sub.sum(axis=1); d0 = (sub & ~hasx[None, :]).sum(axis=1); d1 = (sub & hasx[None, :]).sum(axis=1)
    up = sup.sum(axis=1)
    # a*(S) = S 以下の G0 の成員の和
    astar = np.zeros(len(us), np.int64)
    for j in np.nonzero(~hasx)[0]:
        astar |= np.where(sub[:, j], Fa[j], 0)
    Fset = set(int(v) for v in Fa)
    ush = np.array([sum(1 for i in range(n) if not s >> i & 1 and (s | 1 << i) in Fset) for s in us.tolist()], np.int64)
    size = popc(us)
    lg = lambda v: np.floor(np.log2(np.maximum(v, 1))).astype(np.int64)
    return {
        'none': np.zeros(len(us), np.int64),
        'size': size,
        'down_log2': lg(d_all),
        'd0xd1_log2': lg(d0 * d1),
        'size+down_log2': size * 64 + lg(d_all),
        'up_log2': lg(up),
        'astar': popc(astar),
        'size+astar': size * 64 + popc(astar),
        'ushadow': ush,
        'size+ushadow': size * 64 + ush,
        'down_exact': d_all,
        'exact': np.arange(len(us), dtype=np.int64),
    }, dict(d0=d0, d1=d1, up=up, astar=astar)

def best(F, n, layer='size', conds=None, xs=None):
    """各 x・各条件の H。返り値：[(x,|G0|,|G1|,{cond:H})]"""
    out = []
    conds = conds or conditions(n)
    for x in (xs if xs is not None else range(n)):
        A0, A1, us, R = table(F, n, x)
        if len(us) == 0:
            out.append((x, len(A0), len(A1), {c: 0 for c in conds})); continue
        if layer == 'size': lam = popc(us)
        elif layer == 'none': lam = np.zeros(len(us), np.int64)
        else: lam = layer_keys(F, n, x, us)[0][layer]
        out.append((x, len(A0), len(A1), {c: H_layers(rvec(R, c), lam)[0] for c in conds}))
    return out

def closure_inc(gens, empty=True):
    C = {0} if empty else set()
    for g in gens:
        if g in C: continue
        C |= {g | c for c in C} | {g}
    return frozenset(C)

if __name__ == '__main__':
    import families as fk
    for name, F, n in list(fk.hard_instances()) + [('P1+P2', frozenset([0, 3, 7, 11, 15, 16, 20, 24, 28]), 5)]:
        b = best(F, n, 'size', conds=[('all', 0), ('ge', 4), ('le', 3)], xs=[0])[0]
        print(name, b)
