"""難例（上の段）と関門の世界（下の段）での H_x。整数だけ。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys
import numpy as np
import hx_core as hc
import families as fk
LAY = ['none', 'size', 'astar', 'size+astar', 'ushadow', 'size+ushadow', 'down_log2', 'size+down_log2', 'up_log2', 'd0xd1_log2', 'down_exact', 'exact']
def report(name, F, n, xs=None, verbose=True):
    S = set(F); conds = hc.conditions(n); rows = []
    for x in (xs if xs is not None else range(n)):
        A0, A1, us, R = hc.table(F, n, x); g0, g1 = len(A0), len(A1)
        if len(us) == 0: continue
        keys, _ = hc.layer_keys(F, n, x, us)
        outside = sum(1 for s in us.tolist() if s not in S)
        d = {}
        for L in LAY:
            hs = {c: hc.H_layers(hc.rvec(R, c), keys[L]) for c in conds}
            cb = max(hs, key=lambda c: hs[c][0])
            d[L] = (hs[('all', 0)][0], hs.get(('ge', 4), (0,))[0], hs.get(('le', 3), (0,))[0], hs[cb][0], cb, hs[cb][1])
        rows.append((x, g0, g1, outside, d))
    if verbose:
        print(f'## {name}  n={n} |F|={len(F)}')
        for x, g0, g1, outside, d in rows:
            print(f'  x={x} |G0|={g0} |G1|={g1} 族外の出力={outside}')
            for L in LAY:
                a, f4, n3, b, cb, nl = d[L]
                print(f'     {L:16s} 全対 {a:5d}  距離≥4 {f4:5d}  距離≤3 {n3:5d}  最良 {b:5d} {cb} (層の数 {nl})  {"成功" if b >= g0 else "失敗"}')
    return rows
if __name__ == '__main__':
    print('# 上の段：難例（343・五角形は点について対称なので x=0 だけ。8点27 は全点）')
    for name, F, n in fk.hard_instances():
        report(name, F, n, xs=None if n == 8 else [0])
    # 343 の層の中身
    F, n = fk.z11_343(); A0, A1, us, R = hc.table(F, n, 0); size = hc.popc(us)
    print('# 343、x=0：出力サイズ k ごとの (出力の数 D_k, 遠い対 M_k, ⌈M²/E⌉ 遠, 近い対 M_k, ⌈M²/E⌉ 近, 全対の r の最小・最大)')
    for k in range(1, 12):
        m = size == k
        if not m.any(): continue
        rf = hc.rvec(R, ('ge', 4))[m]; rn = hc.rvec(R, ('le', 3))[m]; ra = hc.rvec(R, ('all', 0))[m]
        f = lambda r: (int(r.sum()), -(-int(r.sum()) ** 2 // int((r * r).sum())) if r.sum() else 0, int((r > 0).sum()))
        print('   k=', k, 'D_k=', int(m.sum()), '遠', f(rf), '近', f(rn), '全対 r の範囲', int(ra.min()), int(ra.max()))
    print('# 下の段：関門の世界（層分け size、全条件の最良）。補題の推論「H ≤ |G1|」が破れるか')
    for name, F, n in fk.gate_worlds():
        S = set(F); bad = 0; worst = None
        for x in range(n):
            A0, A1, us, R = hc.table(F, n, x); g0, g1 = len(A0), len(A1); lam = hc.popc(us)
            hb = max(hc.H_layers(hc.rvec(R, c), lam)[0] for c in hc.conditions(n))
            outside = sum(1 for s in us.tolist() if s not in S)
            if hb > g1: bad += 1
            if worst is None or hb - g1 > worst[0]: worst = (hb - g1, x, g0, g1, hb, outside)
        print(f'  {name}: |F|={len(F)} 推論が破れる点（H>|G1|）{bad}/{n}、最悪の点 x={worst[1]} |G0|={worst[2]} |G1|={worst[3]} H={worst[4]} 族外の出力={worst[5]}  「H≥|G0| なのに |G1|<|G0|」={worst[4] >= worst[2] and worst[3] < worst[2]}')
