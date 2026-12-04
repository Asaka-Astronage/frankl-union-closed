# Finite sample of nine-point union-closed families and triple co-occurrences.
import random, itertools, math, sys
def closure(gens):
    F={0}|set(gens)
    frontier=list(F)
    while frontier:
        new=[]
        for a in frontier:
            for b in list(F):
                c=a|b
                if c not in F: F.add(c); new.append(c)
        frontier=new
    return F
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
n=9; rows=[]
for trial in range(3000):
    k=random.randint(2,7); dens=random.uniform(0.15,0.6)
    gens=[sum(1<<i for i in range(n) if random.random()<dens) for _ in range(k)]
    F=closure(gens); F.discard(0); F=list(F)
    N=len(F)
    if N<6: continue
    deg=[sum(1 for A in F if A>>i&1) for i in range(n)]
    x=max(range(n),key=lambda i:deg[i]); p=deg[x]/N
    # min transversal
    tau=None
    for r in range(1,n+1):
        for T in itertools.combinations(range(n),r):
            m=sum(1<<i for i in T)
            if all(A&m for A in F): tau=r;break
        if tau: break
    best=None
    for y,z in itertools.combinations([i for i in range(n) if i!=x],2):
        m=(1<<x)|(1<<y)|(1<<z)
        if all(A&m for A in F):
            b3=sum(1 for A in F if A>>x&1 and (A>>y&1 or A>>z&1))
            if best is None or b3<best: best=b3
    rows.append((N,p,tau,best))
import collections
print("N 範囲, 件数, 平均 p, τ 分布, 三点横断ありの割合, b3/N 平均, min b3/N^(2/3)")
for lo,hi in [(6,16),(16,40),(40,100),(100,600)]:
    R=[r for r in rows if lo<=r[0]<hi]
    if not R: continue
    T3=[r for r in R if r[3] is not None]
    print(lo,hi,len(R),round(sum(r[1] for r in R)/len(R),3),dict(collections.Counter(r[2] for r in R)),
          round(len(T3)/len(R),2), round(sum(r[3]/r[0] for r in T3)/max(1,len(T3)),3),
          round(min((r[3]/r[0]**(2/3) for r in T3),default=float('nan')),3))
# 最小の p を持つ族
R=sorted(rows,key=lambda r:r[1])[:5]
print("最小 p の5族 (N,p,τ,b3):",[(r[0],round(r[1],3),r[2],r[3]) for r in R])
