# Exhaustive check (support <= 4 points) of the "zero decoding loss" rigidity lemma.
# For a union-closed family F (uniform law), a coordinate order, and a coordinate i:
#   q_i(K) = P(i absent | trace K on earlier coordinates)
#   J_i = E h(E[q(K)q(K') | K u K']) - E h(q(K)q(K'))   (K,K' independent traces)
# Lemma: J_i = 0  <=>  there is c with q_i(K) in {0,c} for all traces K, and
#        the alive set {K: q_i(K)>0} is a down-set inside the trace family.
import itertools, math, sys
from fractions import Fraction as Fr
from collections import defaultdict

def h(x):
    x=float(x)
    return 0.0 if x<=0 or x>=1 else -x*math.log(x)-(1-x)*math.log(1-x)

def uc_families(n):
    sets=list(range(1<<n))
    for mask in range(1,1<<(1<<n)):
        fam=[s for s in sets if mask>>s&1]
        fs=set(fam); ok=True
        for a in fam:
            for b in fam:
                if a|b not in fs: ok=False;break
            if not ok:break
        if ok and len(fam)>=2: yield fam

def analyse(fam,order,pos):
    i=order[pos]; prev=order[:pos]
    pm=0
    for j in prev: pm|=1<<j
    cnt=defaultdict(lambda:[0,0])
    for a in fam: cnt[a&pm][(a>>i)&1]+=1
    N=len(fam)
    tr=list(cnt)
    q={K:Fr(cnt[K][0],sum(cnt[K])) for K in tr}
    w={K:Fr(sum(cnt[K]),N) for K in tr}
    # decoding loss
    grp=defaultdict(lambda:[Fr(0),Fr(0)])
    base=0.0
    for K in tr:
        for L in tr:
            ww=w[K]*w[L]; r=q[K]*q[L]
            g=grp[K|L]; g[0]+=ww; g[1]+=ww*r
            base+=float(ww)*h(r)
    J=sum(float(g[0])*h(g[1]/g[0]) for g in grp.values())-base
    # exact zero test: r constant on each union class
    zero=True
    cls=defaultdict(set)
    for K in tr:
        for L in tr:
            r=q[K]*q[L]
            cls[K|L].add(r if 0<r<1 else (Fr(0) if r==0 else Fr(1)))
    # h(r) strictly concave: Jensen equality iff r a.s. constant on class
    for U,s in cls.items():
        if len(s)>1: zero=False
    # structure predicate
    vals={q[K] for K in tr if q[K]>0}
    const=len(vals)<=1
    alive={K for K in tr if q[K]>0}
    down=all((L in alive) for K in alive for L in tr if L|K==K)
    struct=const and down
    return J,zero,struct

tot=0; bad=0; nz=0
for n in range(1, (int(sys.argv[1]) if len(sys.argv) > 1 else 4) + 1):
    for fam in uc_families(n):
        for order in itertools.permutations(range(n)):
            for pos in range(n):
                J,zero,struct=analyse(fam,order,pos)
                tot+=1
                if zero: nz+=1
                if zero!=struct or (zero and J>1e-12) or ((not zero) and J<1e-13):
                    bad+=1
                    if bad<5: print("MISMATCH",n,fam,order,pos,J,zero,struct)
    print("n<=",n,"cases",tot,"J=0 cases",nz,"mismatches",bad,flush=True)
