# 補題E（Σμ ≤ b+1+b(D−b)）を使った定理3'・定理4' の不等式の有理数検査（主任 12/03 00:5x）。
# 主張: k, 台 n=k-1+b ≥ k+1, 目標 t = β/(C+β+1), β=min(b,k)。各 k について、どの b で証明が閉じるかを調べる。
# 使う上界: d ≥ b（補題C）、M ≤ C + b+1 + b(d−b)（補題E）、M ≤ 2^n。
#   M ≤ 2C+1 の範囲: d/M ≥ d/min(Ebound(d), 2C+1, 2^n) を全 d で（d ≤ M も）。
#   M ≥ 2C+2: Das–Wu 命題3.3 の中間不等式 (M−C)/(M log2 M)（区間 [2^j,2^{j+1}) で (max(2^j,2C+2)−C)/(max(2^j,2C+2)(j+1)) と下から評価）
#             と補題E からの d ≥ b + (M−C−b−1)/b の大きい方; M ≥ 2^{2.71(k−1)} は命題2.7(a) の 1/17。
import sys, math
from fractions import Fraction as Fr
def closes(k, b):
    C = 2**(k-1); beta = min(b, k); t = Fr(beta, C+beta+1); n = k-1+b; top = 2**n
    if C + b + 1 >= b*b: return True, "thm3'"
    # M ≤ 2C+1
    for d in range(b, 2*C+2):
        M = min(C + b + 1 + b*(d-b), 2*C+1, top)
        if M < d: break
        if Fr(d, M) < t: return False, f"M≤2C+1 d={d} M={M}"
    if top < 2*C+2: return True, "M≤2C+1"
    # M ≥ 2C+2
    jmax = math.floor(Fr(271,100)*(k-1))  # M < 2^{jmax+1} は区間で、M ≥ 2^{2.71(k-1)} は 1/17
    for j in range(k, jmax+1):
        Mlo = max(2**j, 2*C+2)
        if Mlo > top: break
        dw = Fr(Mlo - C, Mlo*(j+1))
        # 補題E: d ≥ b + (M−C−b−1)/b、d/M はこの式で M について… 単調でないので区間の上端 2^{j+1} で下から: d/M ≥ (b+(M−C−b−1)/b)/M、M→ (b*b+M−C−b−1)/(b M) は M に増加なら下端
        Mhi = min(2**(j+1), top)
        e = min(Fr(b*b + Mlo - C - b - 1, b*Mlo), Fr(b*b + Mhi - C - b - 1, b*Mhi))
        if max(dw, e) < t: return False, f"DW j={j}"
    if top >= 2**math.floor(Fr(271,100)*(k-1)) and Fr(1,17) < t: return False, "1/17"
    return True, "all"
res = {}
for k in range(int(sys.argv[1]), int(sys.argv[2])+1):
    bad = []
    for b in range(2, 4*k*k + 2**(k//2+3)):   # 十分大きい b まで（b が大きいと top が大きいだけで条件は b に単調でない→広く）
        ok, why = closes(k, b)
        if not ok: bad.append((b, why))
    print(f"k={k}: 未決の b = {bad[:12]}{' ...' if len(bad)>12 else ''}（{len(bad)} 個）", flush=True)
