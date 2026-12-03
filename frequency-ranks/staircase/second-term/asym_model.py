# 乱択モデル（各特別点が各頭点を確率ρで独立に要求）での平均 R/C, D/C の閉じた式（平均のみ）
# E[R/C] = 2^{-h} Σ_a C(h,a)[(1+q^{m})^s - 1],  E[D/C] = 2^{-h} Σ_a C(h,a) q^{m}(1+q^{m})^{s-1}, m=h-a, q=1-ρ
import math
def lse(xs):
    M=max(xs); return M+math.log(sum(math.exp(x-M) for x in xs))
def seff(h,s,rho):
    q=1-rho; lr=[]; ld=[]
    for m in range(h+1):
        lc=math.lgamma(h+1)-math.lgamma(m+1)-math.lgamma(h-m+1)
        e=q**m
        lr.append(lc+math.log(math.expm1(s*math.log1p(e))))
        ld.append(lc+m*math.log(q)+(s-1)*math.log1p(e))
    return math.exp(lse(lr)-lse(ld))
for h in [50,100,200,400,800,1600,3200]:
    best=None
    L=math.log2(h)
    for s in range(max(2,h-int(8*L)),h+1):
        for r in [x/4 for x in range(4,int(16*L))]:
            v=seff(h,s,r/h)
            if best is None or v>best[0]: best=(v,s,r)
    v,s,r=best
    print(h,"max s_eff=%.2f"%v,"h-s_eff=%.2f"%(h-v),"log2h=%.2f  (h-s_eff)/log2h=%.3f  s=%d E|B|=%.2f"%(L,(h-v)/L,s,r),flush=True)
