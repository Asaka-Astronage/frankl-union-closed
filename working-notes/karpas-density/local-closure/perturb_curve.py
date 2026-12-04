"""Frankl (ii)：厳密な和閉性を壊したとき、最大頻度が和の閉包率の関数としてどう下がるか。"""
import sys, itertools, random
from fractions import Fraction as Fr
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import families as fk
def maxfreq(F, n): return max(Fr(sum(1 for A in F if A >> i & 1), len(F)) for i in range(n))
def crate(F): S = set(F); L = list(F); return Fr(sum((a | b) in S for a in L for b in L), len(L) ** 2)
def greedy(F, n, stop=Fr(1, 2), only_unions=False):
    """最大頻度を最も下げる成員を1つずつ抜く（同点は大きい集合）。最大頻度 < stop になるまで。"""
    S = set(F); path = [(0, crate(S), maxfreq(S, n))]; k = 0
    while maxfreq(S, n) >= stop and len(S) > 2:
        cnt = [sum(1 for A in S if A >> i & 1) for i in range(n)]; m = len(S)
        best = None
        for C in sorted(S):
            if C == 0: continue
            val = max(Fr(cnt[i] - (C >> i & 1), m - 1) for i in range(n))
            key = (val, -bin(C).count("1"))
            if best is None or key < best[0]: best = (key, C)
        S.discard(best[1]); k += 1
        path.append((k, None, maxfreq(S, n)))
    path[-1] = (k, crate(S), maxfreq(S, n)); return path, S
if __name__ == "__main__":
    print("## 1. 公開例の perturb（和として出る成員を無作為に k 個抜く、seed 0..4 の平均と最小）")
    print("| 族 | k | 閉包率（平均） | 最大頻度（平均） | 最大頻度（最小） |"); print("|---|---|---|---|---|")
    for name, F, n in fk.hard_instances():
        base = maxfreq(F, n)
        for k in (0, 1, 2, 4, 8, 16, 32, 64, 128):
            if k >= len(F) - 2: break
            rs = [fk.perturb(F, k, sd) for sd in range(5)]
            if k > 0 and len(rs[0]) == len(F): break
            cr = sum(float(crate(G)) for G in rs) / 5; mf = [float(maxfreq(G, n)) for G in rs]
            print(f"| {name} | {k} | {cr:.5f} | {sum(mf)/5:.4f} | {min(mf):.4f} |")
    print("\n## 2. 敵対的に抜く（最大頻度を最も下げる成員を貪欲に）。最大頻度が 1/2 を下回るまでに要る数と、そのときの閉包率")
    print("| 族 | 成員 | 元の最大頻度 | 抜いた数 k | 残りの成員 | 閉包率 | 最大頻度 | 下界 k ≥ (2d−|F|+1)（d=最多点の出現数） |"); print("|---|---|---|---|---|---|---|---|")
    for name, F, n in fk.hard_instances():
        path, S = greedy(F, n)
        d = max(sum(1 for A in F if A >> i & 1) for i in range(n))
        print(f"| {name} | {len(F)} | {float(maxfreq(F, n)):.4f} | {path[-1][0]} | {len(S)} | {float(path[-1][1]):.4f} | {float(path[-1][2]):.4f} | {2*d-len(F)+1} |")
    print("\n## 3. 2^[n]∖{[n]}（閉じない対は A∪B=[n] の対だけ）：厳密な式")
    print("| n | 閉包率 | 1−閉包率 | 最大頻度 | 1/2−最大頻度 | 抜いた成員の数 |"); print("|---|---|---|---|---|---|")
    for n in (2, 3, 4, 6, 8, 10, 12, 16, 20):
        m = 2 ** n - 1; bad = 3 ** n - 1 - 2 * (2 ** n - 1) + 0   # 順序対 (A,B)、A,B≠[n]、A∪B=[n] の数 = 3^n − 2·2^n + 1
        bad = 3 ** n - 2 * 2 ** n + 1
        cr = 1 - Fr(bad, m * m); mf = Fr(2 ** (n - 1) - 1, m)
        if n <= 8:
            F, _ = fk.complement_full(n); assert crate(F) == cr and maxfreq(F, n) == mf
        print(f"| {n} | {float(cr):.6f} | {float(1-cr):.3e} | {mf} | {float(Fr(1,2)-mf):.3e} | 1 |")
    print("\n## 4. n=4 の全数（非空成員を持つ全ての族 2^16−2 個）：閉じない非順序対の数 v ごとの、最大頻度の最小")
    N = 16; U = [[a | b for b in range(N)] for a in range(N)]
    best = {}; bestrate = None
    for mask in range(2, 1 << N):
        mem = [a for a in range(N) if mask >> a & 1]; m = len(mem)
        v = 0
        for i in range(m):
            ui = U[mem[i]]
            for j in range(i + 1, m):
                if not mask >> ui[mem[j]] & 1: v += 1
        mf = max(Fr(sum(1 for a in mem if a >> i & 1), m) for i in range(4))
        if v not in best or (mf, -m) < (best[v][0], -best[v][1]): best[v] = (mf, m, mask)
        if mf < Fr(1, 2):
            rate = Fr(m * m - 2 * v, m * m)
            if bestrate is None or rate > bestrate[0]: bestrate = (rate, m, v, mask, mf)
    print("| v（閉じない非順序対） | 最大頻度の最小 | その族の成員数 | 族（ビットマスクの成員） |"); print("|---|---|---|---|")
    for v in sorted(best)[:8]:
        mf, m, mask = best[v]; print(f"| {v} | {mf} = {float(mf):.4f} | {m} | {[a for a in range(N) if mask >> a & 1]} |")
    r = bestrate; print(f"\n最大頻度 < 1/2 の族のうち閉包率が最大：閉包率 {r[0]} = {float(r[0]):.4f}、成員 {r[1]}、v={r[2]}、最大頻度 {r[4]}、族 {[a for a in range(N) if r[3] >> a & 1]}")
    print("\n## 5. Chase–Lovett 例1.4（公開例の chase_lovett_stats。頻度は厳密、閉包率は標本＝数値）")
    for n in (60, 100, 200, 400, 1000): print(fk.chase_lovett_stats(n, samples=4000))
