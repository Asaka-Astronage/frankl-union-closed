# 定理2の具体例: F={1,2,12,13,123}, w=1+1_U (U={2,12,123}), δ(w)=3/4。w の正の上位集合はどちらも δ ≥ 4/5。
# 直積の層から δ(L) < 4/5 の無重み和閉族を実際に作って全対の和で検査する。
import itertools
from fractions import Fraction as Fr
s=lambda t: sum(1<<(int(c)-1) for c in t)
F=[s(t) for t in ("1","2","12","13","123")]; U={s(t) for t in ("2","12","123")}
w={A:(2 if A in U else 1) for A in F}; W=sum(w.values()); X=range(3)
print("delta(w)=",max(Fr(sum(w[A] for A in F if A>>x&1),W) for x in X))
# all up-sets within F
ups=[]
for r in range(1,len(F)+1):
    for S in itertools.combinations(F,r):
        S=set(S)
        if all((A|B) in S for A in S for B in F): ups.append(S)
print("min delta over all up-sets of F (including non-level sets):",min(max(Fr(sum(1 for A in S if A>>x&1),len(S)) for x in X) for S in ups))
for k in range(1,7):
    tup=list(itertools.product(F,repeat=k))
    z={a:eval('*'.join(str(w[A]) for A in a)) for a in tup}
    best=None
    for t in sorted(set(z.values())):
        L=[a for a in tup if z[a]>=t]
        d=max(Fr(sum(1 for a in L if a[0]>>x&1),len(L)) for x in X)
        if best is None or d<best[0]: best=(d,t,L)
    d,t,L=best
    Ls=set(L)
    if len(L)<=3000: assert all(tuple(x|y for x,y in zip(a,b)) in Ls for a in L for b in L)
    # all copies same freq
    for i in range(k):
        assert max(Fr(sum(1 for a in L if a[i]>>x&1),len(L)) for x in X)==d
    print(f"k={k}: best layer z>={t}, |L|={len(L)}, delta(L)={d} = {float(d):.4f}", "< 4/5" if d<Fr(4,5) else "")
