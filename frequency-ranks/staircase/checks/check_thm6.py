# k=6,7,8 の全台の検査（主任 12/03 01:0x）。目標 t = β/(C+β+1)、β = min(b,k)、台 n = k−1+b。
# (i) b²−b−1 ≤ C: 定理3'（Lean 済み）。
# (ii) M ≤ 2C+1: d ≥ b と補題E（Lean 済み）。
# (iii) 2C+2 ≤ M ≤ 2^{B}: DW 命題3.3 の議論の精密化（check_holes.py の dlow）と補題E。
# (iv) M > 2^{B(t,k)}: Das–Wu 定理2.6 の第2の不等式（B の式は論文の B(1/9,4) 等の3値で照合済み）で f_k > t。
import math
from fractions import Fraction as Fr
def dlow(k, b, M):
    C = 2**(k-1); smax = min(b, (M+1).bit_length()-1)   # 2^s − 1 ≤ M（Y≠∅ の F_Y は相異なる行）
    best = None
    for s in range(1, smax+1):
        v = -(-(M - C + (s-2)*2**(s-1) + 1)//s)
        best = v if best is None else min(best, v)
    e = b + max(0, -(-(M - C - b - 1)//b))
    return max(best, b, e)
H = lambda p: -p*math.log2(p) - (1-p)*math.log2(1-p)
def Bdw(a, k):
    lam = H(2*a - a*a)/H(a); C = 2**(k-1)
    return lam/(lam-1)*C*(k-1)/(C-1) - 1/(lam-1)*math.log2(lam*C*(k-1)*math.e/((C-1)*math.log2(math.e)))
for k in [6, 7, 8]:
    C = 2**(k-1); bad = []
    for b in range(2, 400):
        beta = min(b, k); t = Fr(beta, C+beta+1); n = k-1+b; top = 2**n
        if C + b + 1 >= b*b: continue
        ok = True
        for d in range(b, 2*C+2):
            M = min(C+b+1+b*(d-b), 2*C+1, top)
            if M < d: break
            if Fr(d, M) < t: ok = False; bad.append((b, 'ii', d)); break
        if not ok or top < 2*C+2: continue
        assert float(t) < (3-5**.5)/2
        Mmax = min(top, math.floor(2**(Bdw(float(t), k) + 1e-6)))
        for M in range(2*C+2, Mmax+1):
            if Fr(dlow(k, b, M), M) < t: bad.append((b, 'iii', M)); break
    print(f"k={k}: 2^B = {2**Bdw(float(Fr(k,C+k+1)),k):.1f}、落ちる = {bad if bad else 'なし（b=2..399、b ≥ 400 は b によらない）'}", flush=True)
