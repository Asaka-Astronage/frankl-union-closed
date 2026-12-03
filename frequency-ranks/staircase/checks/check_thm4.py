# 定理4（k≥12）の各場合の不等式を有理数で検査（主任 12/02 23:0x）。C=2^{k-1}、目標 t=k/(C+k+1)。
from fractions import Fraction as Fr
bad=[]
for k in range(12, 200):
    C=2**(k-1); t=Fr(k, C+k+1)
    # 定理3 の条件 b<=k: C >= b^3-b^2-b-1
    if not all(C >= b**3-b**2-b-1 for b in range(2,k+1)): bad.append((k,'thm3'))
    # (iii) Lemma B 区間 b in [k+1, 2k]: 全 d>=b で d(C+k+1-kb) >= k(C-b+1)。係数正と d=b を確認
    for b in range(k+1, 2*k+1):
        coef=C+k+1-k*b
        if coef<=0 or b*coef < k*(C-b+1): bad.append((k,'B',b)); break
    # (iii) d>=b、M<=2C+1、b>=2k: b/(2C+1) >= t
    if Fr(2*k, 2*C+1) < t: bad.append((k,'d>=b'))
    # (i) 端点 M=2C+2: (M-C)/(M*(k+1)) >= t（log2 M <= k+1）、M=2^{3(k-1)}: (M-C)/(M*3(k-1)) >= t
    M=2*C+2
    if Fr(M-C, M*(k+1)) < t: bad.append((k,'DW-low'))
    M=2**(3*(k-1))
    if Fr(M-C, M*3*(k-1)) < t: bad.append((k,'DW-high'))
    # (ii) 1/17 >= t
    if Fr(1,17) < t: bad.append((k,'17'))
print("違反:", bad if bad else "なし (k=12..199)")
# k=11 で何が落ちるか
k=11; C=2**10
print("k=11 thm3 条件 b=11:", C, ">=", 11**3-11**2-11-1)
