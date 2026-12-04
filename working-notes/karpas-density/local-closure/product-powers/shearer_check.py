"""問い4：Shearer 型の上界 β_𝒥(S) ≥ r(S) と、下界 Σ_S r(S)/β(S) ≤ D（=出力の数）を難例と関門で計算。有理数（Fraction）は使わず、
β は整数の積の t 乗根なので比較は浮動小数（数値）。r ≤ β の検査は r^t ≤ Πτ_J を整数で厳密に行う。
また和閉性が強制する衝突の下界 r(S) ≥ d0(S)+e(S)−1 を検査（厳密）。全対。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, itertools, math
from collections import defaultdict
import hx_core
import families as fk
pc = lambda v: bin(v).count('1')
def run(name, F, n, x, ts=(1, 2, 3)):
    S_ = set(F); G0 = [a for a in F if not a >> x & 1]; G1 = [b for b in F if b >> x & 1]
    R = defaultdict(list)
    for a in G0:
        for b in G1: R[a | b].append((a, b))
    D = len(R); res = {}; okup = True; oklow = True; outside = sum(1 for s in R if s not in S_)
    sums = {t: 0.0 for t in ts}
    for S, prs in R.items():
        r = len(prs); pts = [i for i in range(n) if S >> i & 1 and i != x]
        # 強制される衝突（和閉性）：S∈F のときだけ意味を持つ
        A_S = [a for a in G0 if a & ~S == 0]; astar = 0
        for a in A_S: astar |= a
        e = sum(1 for b in G1 if b & ~S == 0 and (S & ~astar) & ~b == 0)
        if S in S_ and astar in S_ and r < len(A_S) + e - 1: oklow = False
        if (S not in S_ or astar not in S_) and r < len(A_S) + e - 1: res['low_fail'] = res.get('low_fail', 0) + 1
        for t in ts:
            if len(pts) < t: sums[t] += 1.0; continue      # 点が t 個未満の出力は J = S∖x 全体の一枚で覆う（τ_J = r なので β = r）
            prod = 1
            for J in itertools.combinations(pts, t):
                m = sum(1 << i for i in J); prod *= len({(a & m, b & m) for a, b in prs})
            cover = math.comb(len(pts) - 1, t - 1)      # 各点が入る J の数
            if r ** cover > prod: okup = False
            sums[t] += r / prod ** (1 / cover)
    print(f'  {name} x={x}: |G0|={len(G0)} |G1|={len(G1)} D={D} 族外={outside} | Σ r/β：' + '  '.join(f't={t}: {sums[t]:.2f}（切上げ前の参考値）' for t in ts) + f' | r≤β（厳密）{okup} | 強制衝突の下界 r≥d0+e−1（厳密）{oklow} 破れ {res.get("low_fail", 0)}')
if __name__ == '__main__':
    print('# 上の段（難例）')
    F, n = fk.pentagon(); run('五角形16', F, n, 0, ts=(1, 2, 3))
    F, n = fk.eight27()
    for x in (0, 1, 5, 7): run('8点27', F, n, x)
    F, n = fk.z11_343(); run('343', F, n, 0, ts=(1, 2))
    print('# 下の段（関門）')
    F, n = fk.complement_full(8); run('2^[8]∖[8]', F, n, 0, ts=(1, 2))
    F, n = fk.pentagon(); G = fk.perturb(F, 3, 0); run('五角形16 から3個抜く', G, n, 0)
    F, n = fk.eight27(); G = fk.perturb(F, 3, 0); run('8点27 から3個抜く', G, n, 2)
    F, n = fk.z11_343(); G = fk.perturb(F, 3, 0); run('343 から3個抜く', G, n, 0, ts=(1,))
