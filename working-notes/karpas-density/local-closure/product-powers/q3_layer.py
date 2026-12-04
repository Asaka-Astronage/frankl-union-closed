"""問い3：層分けの比較（難例と、size 層が失敗する直積）。Shearer の単点被覆から出る鍵 (p,q)：
τ_i(S) = [i∈a*] + [∃a∈A_S, i∉a] + [i∈a* かつ ∃b∈B_S, i∉b, b⊇S∖a*]、p = #{τ_i=2}, q = #{τ_i=3}、β1 = 2^p 3^q ≥ r(S)（全対）。
C–S の層分け（整数で厳密）と、重み付きの下界 Σ_S r(S)/β1(S)（数値）を並べる。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, math
import numpy as np
import hx_core as hc
import families as fk
from prod_search import prod
def pq(F, n, x, us):
    Fa = np.array(sorted(F), dtype=np.int64); hasx = (Fa >> x & 1) == 1
    A = Fa[~hasx]; B = Fa[hasx]
    P = np.zeros(len(us), np.int64); Q = np.zeros(len(us), np.int64)
    for j, S in enumerate(us.tolist()):
        AS = A[(A & ~S) == 0]; BS = B[(B & ~S) == 0]
        astar = int(np.bitwise_or.reduce(AS)) if len(AS) else 0
        need = S & ~astar; BB = BS[(need & ~BS) == 0]
        notA = int(np.bitwise_or.reduce(S & ~AS)) if len(AS) else 0      # ある a が外す点
        notB = int(np.bitwise_or.reduce(S & ~BB)) if len(BB) else 0
        for i in range(n):
            if i == x or not S >> i & 1: continue
            t = (astar >> i & 1) + (notA >> i & 1) + ((astar >> i & 1) & (notB >> i & 1))
            if t == 2: P[j] += 1
            elif t == 3: Q[j] += 1
    return P, Q
def run(name, F, n, xs):
    for x in xs:
        A0, A1, us, R = hc.table(F, n, x); g0 = len(A0)
        keys, _ = hc.layer_keys(F, n, x, us); P, Q = pq(F, n, x, us)
        keys['(p,q)'] = P * 64 + Q; keys['size+(p,q)'] = (hc.popc(us) * 64 + P) * 64 + Q
        r = hc.rvec(R, ('all', 0)); beta = 2.0 ** P * 3.0 ** Q
        assert (r <= beta * (1 + 1e-9)).all(), 'β1 < r'
        sh = float((r / beta).sum())
        out = []
        for L in ['none', 'size', 'down_exact', 'size+down_log2', 'd0xd1_log2', 'size+astar', '(p,q)', 'size+(p,q)', 'exact']:
            hs = {c: hc.H_layers(hc.rvec(R, c), keys[L]) for c in hc.conditions(n)}
            cb = max(hs, key=lambda c: hs[c][0]); out.append(f'{L}: {hs[("all",0)][0]/g0:.3f}/{hs[cb][0]/g0:.3f}（層{hs[("all",0)][1]}）')
        print(f'  {name} x={x} |G0|={g0} |G1|={len(A1)} | 全対の比/最良条件の比： ' + ' | '.join(out) + f' | 重み Σr/β1 ÷|G0| = {sh/g0:.3f}', flush=True)
if __name__ == '__main__':
    P5 = fk.pentagon(); E8 = fk.eight27(); Z = fk.z11_343()
    run('五角形16', *P5, [0]); run('8点27', *E8, range(8)); run('343', *Z, [0])
    F, n = prod([P5, P5]); run('五角形²', F, n, [0])
    F, n = prod([E8, E8]); run('8点27²', F, n, [0, 2, 3, 7])
    F, n = prod([P5, P5, P5]); run('五角形³', F, n, [0])
