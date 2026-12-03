# 上方閉な使用条件 U_i={A ⊇ B_i} の族で、R/D を最大化
# R = Σ_A (2^{u(A)}-1), D = max_i Σ_{A ∋ usable i} 2^{u(A)-1}
# 鎖の破れ: b(R-D-1) > (C+1)(D-s), b ≥ s → b = max(s, 1+floor((C+1)(D-s)/(R-D-1)))
import numpy as np, itertools, random, math, sys
def evalB(h, Bs):
    N=1<<h; A=np.arange(N,dtype=np.int64)
    use=np.array([(A & b)==b for b in Bs])  # s x N
    u=use.sum(0)
    w=np.power(2.0,u)  # exact up to 2^53
    R=int((w-1).sum());
    Ds=[int((w[use[i]]/2).sum()) for i in range(len(Bs))]
    D=max(Ds); s=len(Bs); C=N
    if R-D-1<=0: return None
    b=max(s,1+((C+1)*(D-s))//(R-D-1))
    return b,R,D
def masks_from_sets(sets): return [sum(1<<x for x in S) for S in sets]
best={}
random.seed(1)
for h in range(4,19):
    C=1<<h; bb=None
    for s in range(1,h+3):
        for r in range(1,h+1):
            trials = 1 if r==h else 40
            for t in range(trials):
                sets=[random.sample(range(h),r) for _ in range(s)]
                if len(set(map(frozenset,sets)))<s: continue
                res=evalB(h,masks_from_sets(sets))
                if res and (bb is None or res[0]<bb[0]): bb=(res[0],s,r,res[1],res[2],sets)
    print(h, "k=",h+1, "best b=",bb[0], "s=",bb[1],"r=",bb[2], " C/b=%.2f"%(C/bb[0]), " h-log2h=%.2f"%(h-math.log2(h)), flush=True)
