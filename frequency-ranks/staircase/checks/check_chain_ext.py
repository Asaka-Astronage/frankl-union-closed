# 主任 12/03 02:4x: 定理A の範囲（b² ≤ C+b+1）の外で、鎖の値 t = b/(C+b+1) が台 n=k−1+b の最小値かを検査する。
# 使う不等式（R = L と交わる行の数、M ≤ C + R、C = 2^{k−1}）:
#  (*) 査読者（12/03 02:40、Maßberg 式(7)–(9) の型）・主任が手で再導出: S を ⇒ の極大点からなる極小の打つ集合、s=|S|。
#      R ≤ b + s(d−b) + s(s−1) − g_s、g_s = (s−2)2^{s−1}+1、かつ 2^s − 1 ≤ R、1 ≤ s ≤ b。
#  補題C: d ≥ b（Lean）。
#  Das–Wu 定理2.6 の第2の不等式: f_k ≤ α なら log2 M ≤ B(α,k)（α < (3−√5)/2）。M > 2^B なら f_k > t。
# 各 M ≤ min(2^n, 2^B) で d の下界 = max(b, min_s ceil(b + (M−C−b−s(s−1)+g_s)/s)) を取り、d/M ≥ t を有理数で確認。
import math, sys
from fractions import Fraction as Fr
H = lambda p: -p*math.log2(p) - (1-p)*math.log2(1-p)
def Bdw(a, k):
    lam = H(2*a - a*a)/H(a); C = 2**(k-1)
    return lam/(lam-1)*C*(k-1)/(C-1) - 1/(lam-1)*math.log2(lam*C*(k-1)*math.e/((C-1)*math.log2(math.e)))
def g(s): return (s-2)*2**(s-1)+1
# Use a high-precision cutoff with an outward margin.
# B を Decimal（60桁、ln は正しく丸められる）で計算し、余裕 1e-30 を足して打ち切る（探索を広げる向き）。
from decimal import Decimal as Dc, getcontext
getcontext().prec = 60
def Bdw_dec(a, k):
    a = Dc(a.numerator)/Dc(a.denominator); one = Dc(1); l2 = Dc(2).ln()
    Hd = lambda p: -(p*p.ln() + (one-p)*(one-p).ln())/l2
    lam = Hd(2*a - a*a)/Hd(a); C = Dc(2**(k-1))
    e = one.exp()
    return lam/(lam-one)*C*(k-1)/(C-one) - one/(lam-one)*((lam*C*(k-1)*e*l2/(C-one)).ln()/l2)
def floor2B(a, k):
    B = Bdw_dec(a, k) + Dc('1e-30')
    j = int(B)            # 2^B の整数部を厳密に: 2^j ≤ 2^B、整数 m で log2(m+1) > B となる最小の m
    m = 2**j
    while (Dc(m+1).ln()/Dc(2).ln()) <= B: m += 1
    return m
def check(k, b):
    C = 2**(k-1); t = Fr(b, C+b+1); n = k-1+b
    if float(t) >= (3-5**.5)/2: return None, 'DW 定理2.6 の範囲外'
    Mmax = min(2**n, floor2B(t, k))
    for M in range(1, Mmax+1):
        R = M - C  # R ≥ M − C
        best = None
        for s in range(1, b+1):
            if 2**s - 1 > M: break
            num = M - C - b - s*(s-1) + g(s)   # s(d−b) ≥ num
            v = b + max(0, -(-num//s))
            best = v if best is None else min(best, v)
        d = max(b, best)
        if Fr(d, M) < t: return False, (M, d)
    return True, Mmax
for k in range(3, int(sys.argv[1]) + 1):
    C = 2**(k-1); res = []
    b = 1
    while b*b <= C+b+1: b += 1
    first = b
    for b in range(first, first + 12):
        ok, info = check(k, b)
        res.append((b, ok, info))
    print(f"k={k} (定理A は b ≤ {first-1}):", ", ".join(f"b={b}:{'通る' if ok else ('落ちる'+str(info) if ok is False else info)}" for b, ok, info in res), flush=True)
