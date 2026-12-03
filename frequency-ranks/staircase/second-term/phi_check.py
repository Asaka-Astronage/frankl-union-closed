# 全設計（独立一様 r 点集合 s 個）の平均 Σ_i(D_i/a-1) が s(φ-1) と一致するか、総当たりで（Fraction）
import itertools
from fractions import Fraction
from math import comb
def phi(h,r,s):
    n=h-r; q=comb(h,r)
    return sum(Fraction(comb(n,j),2**n)*(1+Fraction(comb(h-j,r),q))**(s-1) for j in range(n+1))
def brute(h,r,s):
    sets=[sum(1<<x for x in c) for c in itertools.combinations(range(h),r)]
    a=2**(h-r); tot=Fraction(0); cnt=0
    for Bs in itertools.product(sets,repeat=s):
        D=[0]*s
        for A in range(1<<h):
            us=[i for i,b in enumerate(Bs) if A&b==b]
            for i in us: D[i]+=1<<(len(us)-1)
        tot+=sum(Fraction(d,a)-1 for d in D); cnt+=1
    return tot/cnt
for (h,r,s) in [(5,2,2),(5,2,3),(6,2,3),(6,3,3),(7,3,3)]:
    x=brute(h,r,s); y=s*(phi(h,r,s)-1)
    print(h,r,s,x,y,"OK" if x==y else "MISMATCH",flush=True)
