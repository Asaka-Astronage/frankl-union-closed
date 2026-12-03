# exhaustive: union-closed pairwise-intersecting families on [n], n<=5, support = [n]; min f2 overall and for f1<1
import sys, random
from fractions import Fraction
sys.setrecursionlimit(10000)
def run(n):
    full=(1<<n)-1
    res={'cnt':0,'min':None,'min_tau2':None,'cnt_tau2':0}
    fam=[]; infam=[False]*(1<<n)
    def leaf():
        if not fam: return
        sup=0
        for a in fam: sup|=a
        if sup!=full: return
        M=len(fam)
        deg=sorted((sum(1 for a in fam if a>>i&1) for i in range(n)),reverse=True)
        f2=Fraction(deg[1],M)
        res['cnt']+=1
        if res['min'] is None or f2<res['min'][0]: res['min']=(f2,sorted(fam))
        if deg[0]<M:
            res['cnt_tau2']+=1
            if res['min_tau2'] is None or f2<res['min_tau2'][0]: res['min_tau2']=(f2,sorted(fam))
    def rec(s):
        if s==0: leaf(); return
        rec(s-1)  # exclude s
        ok=True
        for t in fam:
            if (s&t)==0 or not infam[s|t]: ok=False;break
        if ok:
            fam.append(s); infam[s]=True
            rec(s-1)
            fam.pop(); infam[s]=False
    rec(full)
    print(n,res,flush=True)
for n in range(2,6): run(n)
# random search, larger ground sets, tau>=2
random.seed(1)
best=None
for trial in range(200000):
    n=random.randint(4,9); g=random.randint(3,7)
    gens=[]
    for _ in range(g):
        s=0
        p=random.choice([0.3,0.4,0.5,0.6])
        for i in range(n):
            if random.random()<p: s|=1<<i
        gens.append(s)
    if any(a==0 for a in gens) or any((a&b)==0 for a in gens for b in gens): continue
    F=set(gens)
    ch=True
    while ch:
        ch=False
        for a in list(F):
            for b in gens:
                if a|b not in F: F.add(a|b); ch=True
    M=len(F); deg=sorted((sum(1 for a in F if a>>i&1) for i in range(n)),reverse=True)
    if deg[0]==M or deg[1]==0: continue
    f2=Fraction(deg[1],M)
    if best is None or f2<best[0]: best=(f2,M,n,gens)
print("random tau>=2 min f2:",best, float(best[0]))
