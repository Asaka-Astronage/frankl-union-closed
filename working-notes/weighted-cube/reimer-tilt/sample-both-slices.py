"""Reimer tilt: a fixed-seed experiment with empty-containing and empty-free families."""
import random, math
phi=(1+5**.5)/2; L2=math.log(2); psi=1-1/phi
def hh(x): return 0.0 if x<=0 or x>=1 else -x*math.log(x)-(1-x)*math.log(1-x)
def closure(gens, with_empty):
    F=set(gens)|({0} if with_empty else set()); ch=True
    while ch:
        ch=False; L=list(F)
        for a in L:
            for b in L:
                c=a|b
                if c not in F: F.add(c); ch=True
    return frozenset(F)
def stats(F,n,beta):
    w={A:math.exp(beta*bin(A).count('1')) for A in F}; Z=sum(w.values())
    p={A:w[A]/Z for A in F}
    E=sum(p[A]*bin(A).count('1') for A in F)
    H=-sum(q*math.log(q) for q in p.values() if q>0)
    fr=max(sum(p[A] for A in F if A>>i&1) for i in range(n))
    return E,H,fr
random.seed(7)
fams=set()
for trial in range(30000):
    n=random.randint(2,7); k=random.randint(1,7)
    gens=[random.randint(1,(1<<n)-1) for _ in range(k)]
    F=closure(gens, with_empty=random.random()<0.5)
    if len(F)>=2: fams.add((n,F))
betas=[0,0.02,0.05,0.1,0.2,0.3,0.4,0.5,0.7,1.0,1.5,2.0,3.0,5.0]
w1=w2=wR=1e9; ne=sum(1 for n,F in fams if 0 in F)
for n,F in fams:
    for b in betas:
        E,H,fr=stats(F,n,b)
        w1=min(w1,E-H/(2*L2)); w2=min(w2,fr-(1-1/(phi+b/(2*L2))))
        pb=math.exp(b)/(1+math.exp(b)); wR=min(wR,E-pb/hh(pb)*H)
print(f"一意な族 {len(fams)}（∅ を含む {ne}、含まない {len(fams)-ne}）× β {len(betas)} 点（0〜5）")
print("min(E - H/(2log2))       =",w1)
print("min(maxfreq - q_BR)      =",w2)
print("min(E - p/h(p) H) [予想] =",wR)
# q_ind：R(m*)=β の解 m* ∈ (0,1)、q_ind=1-m*。R の単調性を数値で確認してから二分法
def R(m): return (hh(m)-hh(m*m))/(m*(1-m))
ms=[i/10000 for i in range(1,10000)]
mono=all(R(ms[i])>=R(ms[i+1]) for i in range(len(ms)-1))
def qind(beta):
    lo,hi=1e-12,1-1e-12
    for _ in range(200):
        mid=(lo+hi)/2
        if R(mid)>beta: lo=mid
        else: hi=mid
    return 1-(lo+hi)/2
qbr=lambda b:1-1/(phi+b/(2*L2))
print("検査格子で R は単調減少：",mono, " R(1-)=",R(0.9999))
# 傾き差（数値微分）と、閉じた形
h=1e-6
print("傾き差（数値）=",((qbr(h)-qind(h))-(qbr(0)-qind(0)))/h, " 閉じた形 =",psi/(2*L2)-1/((4*phi+3)*math.log(phi)))
# 交点（差の符号変化を二分法）
d=lambda b:qbr(b)-qind(b)
lo,hi=0.3,0.7
for _ in range(100):
    mid=(lo+hi)/2
    if d(mid)>0: lo=mid
    else: hi=mid
print("交点 β =",lo)
best=max((d(i/10000),i/10000) for i in range(1,5000)); print("最大上積み",best)
lo,hi=0,2
for _ in range(100):
    mid=(lo+hi)/2
    if qbr(mid)<0.5: lo=mid
    else: hi=mid
print("q_BR=1/2 の β =",lo," 閉じた形 2ψlog2 =",2*psi*L2)
print("q_ind(0.5295) =",qind(0.5295),"（全区間で二分）")
