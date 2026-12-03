# Independent checks for 26B
import math, random, sys
from fractions import Fraction
try:
    import mpmath as mp; mp.mp.dps=40
    def h(x): x=mp.mpf(x); return -(x*mp.log(x,2)+(1-x)*mp.log(1-x,2))
    HAVE=True
except ImportError:
    def h(x): x=float(x); return -(x*math.log2(x)+(1-x)*math.log2(1-x))
    HAVE=False
print("mpmath:",HAVE)
def kappa(u): return h(2*u-u*u)/h(u)
u=Fraction(343,1000)
k=kappa(u); h34=h(Fraction(3,4))
print("kappa(343/1000)=",k," h(3/4)=",h34)
bound=k*k/(4*(k-1)*h34)
print("Entropy bound: log2 M <=",bound," i.e. M <=",2**bound," log2(46)=",math.log2(46))
# Das-Wu Thm 2.6 style: log2(rho M) >= kappa (log2 M - 2(1-rho)), rho in [1/2,1]
def dw_bound(uu):
    kk=kappa(uu)
    best=max((math.log2(r/10000)+2*float(kk)*(1-r/10000)) for r in range(5000,10001))
    return best/(float(kk)-1)
print("Das-Wu-style bound at u=343/1000: log2 M <=",dw_bound(u)," M<=",2**dw_bound(u))
# cover inequality: intersecting, tau>=2: M <= t*d - C_t, 2^(t-1)<=d<=floor(uM); general: M <= 2 + t d - C_t
def feasible(M,uu,extra):
    out=[]
    dmax=(uu.numerator*M)//uu.denominator
    for t in range(1,12):
        C=(t-2)*2**(t-1)+1
        for d in range(1,dmax+1):
            if 2**(t-1)<=d and M<=extra+t*d-C: out.append((t,d))
    return out
sm=[M for M in range(1,200) if feasible(M,u,0)]
print("u=343/1000 intersecting tau>=2: smallest M passing cover test:",sm[:3]," -> M>=",sm[0])
# How far does the combination go?  largest u (grid 1/10000) such that entropy bound M_max < first feasible M
def works(uu,extra,ent):
    Mmax=int(2**ent(uu))
    return not any(feasible(M,uu,extra) for M in range(1,Mmax+1))
def neon_ent(uu):
    kk=float(kappa(uu)); return kk*kk/(4*(kk-1)*float(h34))
for name,ent in (("x-tail entropy",neon_ent),("Das-Wu Thm2.6 entropy",dw_bound)):
    best=None
    for num in range(3340,3819):
        uu=Fraction(num,10000)
        if works(uu,0,ent): best=uu
        else: break
    print(name,": method proves f2 > u for intersecting tau>=2 up to u =",best, float(best) if best else None)
# general separating n>=3 (d>=2), extra=2 rows inside H: NAGEL23 row 3 claim 7/19
uu=Fraction(7,19); Mmax=int(2**dw_bound(uu))
print("7/19: Das-Wu entropy M<=",Mmax," cover-feasible (d>=2) M in range:",[ (M,[x for x in feasible(M,uu,2) if x[1]>=2]) for M in range(1,Mmax+1) if [x for x in feasible(M,uu,2) if x[1]>=2]])
