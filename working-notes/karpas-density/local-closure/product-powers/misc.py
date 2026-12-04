"""分類の補助・Chase–Lovett・疎な乱択・Wang 型の小さい構成。"""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import sys, json, math, random, collections, itertools
import numpy as np
import hx_core as hc
import families as fk
from enum_small import fmt
pc = lambda v: bin(v).count('1')
def part_enum():
    data = json.load(open('enum_n5.json')); n = 5
    print('# n=5 の分類（29326 族）')
    far_fail = [d for d in data if not d['res']['size']['far4']]
    expl = 0
    for d in far_fail:
        F = d['F']; ok = False
        for x in range(n):
            g0 = sum(1 for a in F if not a >> x & 1); big = sum(1 for a in F if a >> x & 1 and pc(a) >= 4)
            if big >= g0: ok = True
        expl += not ok
    print(f'距離≥4（size 層）で全点が失敗：{len(far_fail)}。うち「どの x でも #{{S∈G1:|S|≥4}} < |G0|」（数え上げだけで失敗が決まる）：{expl}')
    nf = [d for d in data if not d['res']['size']['near3']]
    print(f'距離≤3（size 層）で全点が失敗：{len(nf)}')
    for d in nf: print('   ', fmt(d['F'], n), '最大頻度', max(sum(1 for a in d['F'] if a >> i & 1) for i in range(n)), '/', len(d['F']))
    none_fail = [d for d in data if not d['res']['none']['any']]
    st = collections.Counter()
    for d in none_fail:
        F = d['F']; top = 31 in F; n4 = sum(1 for a in F if pc(a) == 4); small = sum(1 for a in F if 0 < pc(a) <= 2)
        st[(top, n4 >= 3)] += 1; st['empty' if 0 in F else 'noempty'] += 1
        tot = len(F) ** 2; toppairs = sum(1 for a in F for b in F if a | b == 31); st['topshare'] += toppairs / tot
    print(f'層なしで全条件・全点が失敗：{len(none_fail)}。[5] を含み 4点集合が3個以上：{st[(True, True)]}、∅ あり {st["empty"]}、順序対の和が [5] になる割合の平均 {st["topshare"]/max(1,len(none_fail)):.3f}')
    allp = [d for d in data]; tp = sum(sum(1 for a in d['F'] for b in d['F'] if a | b == max(d['F'])) / len(d['F']) ** 2 for d in allp) / len(allp)
    print(f'（比較）全 29326 族での「和が最大元になる対の割合」の平均 {tp:.3f}')
def part_cl():
    print('# Chase–Lovett 例1.4（全対、size 層。点の固定群が各サイズの出力に推移的なので C–S は等号で H = 出力の数。二項係数で厳密）')
    psi = (3 - 5 ** .5) / 2
    for n in (12, 100, 200):   # n=60 は k1 ≥ k2 で kit が構成不能とする
        if n == 12: k1, k2 = 3, 6
        else: k1 = round(psi * n + n ** (2 / 3)); k2 = math.ceil((1 - psi) * n)
        C = math.comb
        g0 = C(n - 1, k1) + sum(C(n - 1, k) for k in range(k2, n))
        g1 = C(n - 1, k1 - 1) + sum(C(n - 1, k - 1) for k in range(k2, n + 1))
        H = sum(C(n - 1, s - 1) for s in range(k1 + 1, n + 1))
        outside = sum(C(n - 1, s - 1) for s in range(k1 + 1, k2))
        print(f'  n={n} k1={k1} k2={k2} 頻度={g1/(g0+g1):.4f} H/|G0|={H/g0:.4g} H/|G1|={H/g1:.4g} 族外の出力の割合={outside/H:.4f} 密度={(g0+g1)/2**n:.3g}')
def part_sparse(seed=0, per=30):
    print('# 疎な乱択の和閉包（n=12..18、生成元 g 個、各点を確率 p で入れる、∅ あり）。最良比 = max_{x,条件} H/|G0|')
    rnd = random.Random(seed)
    print('n g p | 族の数 | 密度の中央値 | size 層：成功数・最良比の最小・中央値 | 全対だけ：成功数 | 距離≤1 だけの比の中央値')
    for n, g, p in [(12, 6, .3), (12, 10, .3), (14, 8, .25), (14, 12, .3), (16, 8, .2), (16, 11, .25), (18, 9, .2), (18, 12, .2), (16, 6, .5), (18, 7, .5)]:
        rs = []; dens = []; alls = 0; le1 = []
        for _ in range(per):
            gens = [sum(1 << i for i in range(n) if rnd.random() < p) or 1 for _ in range(g)]
            F = hc.closure_inc(gens)
            if len(F) > 3000 or len(F) < 4: continue
            best = -1; ball = -1; b1 = -1
            for x in range(n):
                A0, A1, us, R = hc.table(F, n, x)
                if len(A0) == 0: best = ball = b1 = 9; continue
                if len(us) == 0: continue
                lam = hc.popc(us)
                for c in hc.conditions(n):
                    h = hc.H_layers(hc.rvec(R, c), lam)[0] / len(A0)
                    best = max(best, h)
                    if c[0] == 'all': ball = max(ball, h)
                    if c == ('le', 1): b1 = max(b1, h)
            rs.append(best); dens.append(len(F) / 2 ** n); alls += ball >= 1; le1.append(b1)
        rs.sort(); dens.sort(); le1.sort()
        print(f'  {n} {g} {p} | {len(rs)} | {dens[len(dens)//2]:.2e} | {sum(r>=1 for r in rs)} {rs[0]:.3f} {rs[len(rs)//2]:.3f} | {alls} | {le1[len(le1)//2]:.3f}', flush=True)
def part_wang():
    print('# Wang 2026 の拡張の一段（原文 §1.1：ブロック Y_j（古い点の写し t 個ずつ）、補助ブロック X_j（大きさ s=nt+t）、主類 P_j={X_j∪B∪C}）を小さい助変数で組む')
    for (nold, Fold, r, t) in [(1, [1], 2, 1), (1, [1], 2, 2), (1, [1], 3, 1), (2, [1, 2, 3], 2, 1)]:
        s = nold * t + t; pos = 0; X = []; Y = []
        for j in range(r): X.append(list(range(pos, pos + s))); pos += s
        for j in range(r): Y.append([[pos + c * t + u for u in range(t)] for c in range(nold)]); pos += nold * t
        n = pos
        if n > 16: print('  大きすぎるので省略', (nold, r, t)); continue
        mask = lambda L: sum(1 << i for i in L)
        E = lambda A: mask([p for j in range(r) for c in range(nold) if A >> c & 1 for p in Y[j][c]])
        EF = [E(A) for A in Fold]
        P = []
        for j in range(r):
            rest = [p for jj in range(r) if jj != j for p in X[jj]]; yj = [p for c in range(nold) for p in Y[j][c]]
            free = rest + yj
            for sub in range(1 << len(free)):
                P.append(mask(X[j]) | mask([free[i] for i in range(len(free)) if sub >> i & 1]))
        G = set(EF) | set(P); ch = True
        # 和閉包（生成：主類どうし、古い族との和）
        G = set(hc.closure_inc(sorted(G), empty=False))
        levels = [frozenset(EF), frozenset(G)]
        assert all(fk.is_union_closed(L) for L in levels)
        w = collections.defaultdict(float)
        for L in levels:
            for A in L: w[A] += 1 / (len(levels) * len(L))
        px = [sum(v for A, v in w.items() if A >> i & 1) for i in range(n)]
        inh = [p for j in range(r) for c in range(nold) for p in Y[j][c]]
        fr = fk.freqs(levels[1], n)
        res = []
        for li, L in enumerate(levels):
            ok = []
            for x in range(n):
                A0, A1, us, R = hc.table(L, n, x)
                if len(A0) == 0: ok.append(x); continue
                if len(us) == 0: continue
                if max(hc.H_layers(hc.rvec(R, c), hc.popc(us))[0] for c in hc.conditions(n)) >= len(A0): ok.append(x)
            res.append(ok)
        print(f'  古い族 {Fold} r={r} t={t}: n={n} |E(F)|={len(EF)} |G|={len(G)}  G での継承点の頻度 最大 {max(fr[i] for i in inh):.3f}（1/r={1/r:.3f}）、新しい点の頻度 最大 {max(fr[i] for i in range(n) if i not in inh):.3f}')
        print(f'     2水準の重み w での δ(w)={max(px):.3f}；H の判定が通る点：水準1（E(F)）{res[0]}、水準2（G）{res[1]}、共通 {sorted(set(res[0]) & set(res[1]))}（継承点は {inh}）')
if __name__ == '__main__':
    for p in sys.argv[1:]: globals()['part_' + p]()
