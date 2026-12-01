# 主任の独立検査（verify.py を見ずに書いた）: c_mon=c_UC の定理1の恒等式と層の性質を有理数で全数確認
import itertools, random
from fractions import Fraction as Fr
random.seed(1202)
def uc_families(n):
    sets=list(range(1<<n))
    out=[]
    # random union-closed families by closure of random generators
    for _ in range(400):
        g=random.sample(sets[1:],random.randint(1,min(4,len(sets)-1)))
        F=set(g)
        ch=True
        while ch:
            ch=False
            for a in list(F):
                for b in list(F):
                    if a|b not in F: F.add(a|b); ch=True
        if random.random()<0.5: F.add(0)
        out.append(sorted(F))
    return out
def mono_weight(F):
    # random monotone nonneg integer weight: w(A)=max over subsets in F of base + increments
    w={}
    for A in sorted(F,key=lambda s:bin(s).count('1')):
        lo=max([w[B] for B in w if B&A==B and B!=A],default=0)
        w[A]=lo+random.choice([0,0,1,2,3])
    if sum(w.values())==0: w[max(F)]=1
    return w
bad=0; tested=0
for n in (2,3):
    for F in uc_families(n):
        w=mono_weight(F); W=sum(w.values()); P={A:Fr(w[A],W) for A in F}
        X=[x for x in range(n) if any(A>>x&1 for A in F)]
        p={x:sum(P[A] for A in F if A>>x&1) for x in X}
        for k in (1,2,3):
            if len(F)**k>4000: continue
            tup=list(itertools.product(F,repeat=k))
            z={a:eval('*'.join(['P[a[%d]]'%i for i in range(k)])) for a in tup}
            ts=sorted(set(v for v in z.values() if v>0))
            prev=Fr(0); lhs=Fr(0); best=None; mass={a:Fr(0) for a in tup}
            for t in ts:
                L=[a for a in tup if z[a]>=t]; Ls=set(L)
                # union closed & symmetric & contains top
                assert all(tuple(x|y for x,y in zip(a,b)) in Ls for a in L for b in L)
                assert all(tuple(a[i] for i in perm) in Ls for a in L for perm in itertools.permutations(range(k)))
                lam=(t-prev)*len(L); prev=t
                for a in L: mass[a]+=lam/len(L)
                # per-copy frequencies equal
                q={}
                for x in X:
                    fs=[Fr(sum(1 for a in L if a[i]>>x&1),len(L)) for i in range(k)]
                    assert len(set(fs))==1; q[x]=fs[0]
                err=sum((q[x]-p[x])**2 for x in X)
                var=sum(Fr(sum((Fr(sum(a[i]>>x&1 for i in range(k)),k)-q[x])**2 for a in L),len(L)) for x in X)
                lhs+=lam*(err+var)
                if best is None or err<best: best=err
            assert all(mass[a]==z[a] for a in tup)  # layer decomposition exact
            rhs=sum(p[x]*(1-p[x]) for x in X)/k
            assert lhs==rhs, (lhs,rhs)   # exact variance identity
            assert best<=rhs
            tested+=1
print("tested",tested,"all identities exact")
