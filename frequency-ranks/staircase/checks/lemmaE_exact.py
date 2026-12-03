# 補題E（次数上限 D で Σμ ≤ b+1+b(D−b)）の厳密検査。lemmaD_exact.py の D 版（主任 12/03 00:4x）。
# 無重みの次数 ≤ b のものを全列挙し、重みの上乗せの最大（各点の余裕 b−deg を超えない詰め込み）を総当たりで求める。
import sys
from functools import lru_cache
b = int(sys.argv[1]); D = int(sys.argv[2]); N = 1 << b; full = N - 1
def ok(fam):
    s = set(fam)
    if full not in s: return False
    if any((x|y) not in s for x in fam for y in fam): return False
    vec = set()
    for i in range(b):
        v = tuple(S>>i & 1 for S in fam)
        if not any(v) or v in vec: return False
        vec.add(v)
    return True
best = [0, None]; nfam = [0]
def maxextra(fam, slack):
    # 重みを1足すと、その行の点の余裕が1減る。最大の上乗せ数（小さいので記憶つき再帰）
    fam = tuple(fam)
    @lru_cache(None)
    def go(i, sl):
        if i == len(fam): return 0
        S = fam[i]; r = go(i+1, sl); sl2 = list(sl); t = 0
        while all(sl2[j] > 0 for j in range(b) if S>>j & 1):
            for j in range(b):
                if S>>j & 1: sl2[j] -= 1
            t += 1; r = max(r, t + go(i+1, tuple(sl2)))
        return r
    return go(0, tuple(slack))
def dfs(start, fam, deg):
    if ok(fam):
        nfam[0] += 1
        tot = len(fam) + maxextra(fam, [D - d for d in deg])
        if tot > best[0]: best[0], best[1] = tot, list(fam)
    for S in range(start, N):
        nd = deg[:]; bad = False
        for i in range(b):
            if S>>i & 1:
                nd[i] += 1
                if nd[i] > D: bad = True; break
        if bad: continue
        fam.append(S); dfs(S+1, fam, nd); fam.pop()
dfs(1, [], [0]*b)
print(f"b={b} D={D}: 族 {nfam[0]} 個、最大 Σμ = {best[0]}（補題E の上限 {b+1+b*(D-b)}）、例 {[bin(x) for x in best[1]]}", flush=True)
