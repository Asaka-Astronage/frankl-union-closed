# 第一モーメント版の上界（発見的な数値。浮動小数点、証明ではない）
# 特別点 s 個に独立一様な r 点集合 B_i。A ⊇ B_i が一様のとき E_design[2^{Z_i}] = φ = E_{m~Bin(h-r,1/2)} (1 + C(r+m,r)/C(h,r))^{s-1}
# ある設計で F_sum := Σ_i (E_A 2^{Z_i} - 1) ≤ s(φ-1)。D_max ≤ C 2^{-r}(1+F_sum)、R ≥ C s 2^{-r}。
# b ≤ max(s, 1 + (C+1)(D-s)/(R-D-1)) ≈ C (1+F)/(s-1-F)  → 分母 x_eff = h - (s-1-F)/(1+F)
import math
def lcomb(n,k): return math.lgamma(n+1)-math.lgamma(k+1)-math.lgamma(n-k+1)
def phi_minus_1(h,s,r):
    tot=0.0; n=h-r
    for m in range(n+1):
        lp=lcomb(n,m)-n*math.log(2)
        p=math.exp(lcomb(r+m,r)-lcomb(h,r))
        val=math.expm1((s-1)*math.log1p(p))
        tot+=math.exp(lp)*val if val<1e300 else float('inf')
    return tot
for h in [64,128,256,512,1024,2048,4096]:
    L=math.log2(h); best=None
    for r in range(int(L),int(5*L)):
        for s in range(max(2,h-int(9*L)),h-r):
            F=s*phi_minus_1(h,s,r)
            if not math.isfinite(F): continue
            denom=(s-1-F)/(1+F)
            if denom>0 and (best is None or denom>best[0]): best=(denom,s,r,F)
    d,s,r,F=best
    print(h,"denom=%.2f  h-denom=%.2f  (h-denom)/log2h=%.3f  s=%d r=%d F=%.3f"%(d,h-d,(h-d)/L,s,r,F),flush=True)
