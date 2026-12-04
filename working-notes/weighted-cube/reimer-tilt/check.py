import random, math, itertools
phi=(1+5**.5)/2; L2=math.log(2)
def closure(gens):
    F={0}|set(gens); ch=True
    while ch:
        ch=False; L=list(F)
        for a in L:
            for b in L:
                c=a|b
                if c not in F: F.add(c); ch=True
    return F
def stats(F,n,beta):
    w={A:math.exp(beta*bin(A).count('1')) for A in F}; Z=sum(w.values())
    p={A:w[A]/Z for A in F}
    E=sum(p[A]*bin(A).count('1') for A in F)
    H=-sum(q*math.log(q) for q in p.values() if q>0)
    fr=max(sum(p[A] for A in F if A>>i&1) for i in range(n))
    return E,H,fr
def hh(x): return 0 if x<=0 or x>=1 else -x*math.log(x)-(1-x)*math.log(1-x)
random.seed(1)
worst1=1e9; worst2=1e9; worstR=1e9; cnt=0
for trial in range(20000):
    n=random.randint(2,7); k=random.randint(1,6)
    gens=[random.randint(1,(1<<n)-1) for _ in range(k)]
    F=closure(gens)
    if len(F)<2: continue
    # 台を実際に使う点に限る（全成員で 0 の点は頻度 0 だが max には影響しない）
    for beta in [0,0.05,0.1,0.2,0.3,0.5,1.0]:
        E,H,fr=stats(F,n,beta); cnt+=1
        worst1=min(worst1, E-H/(2*L2))                    # 定理1の不等式 E|A| >= H/(2 log2)
        qbr=1-1/(phi+beta/(2*L2))
        worst2=min(worst2, fr-qbr)                         # 頻度 >= q_BR(beta)
        pb=math.exp(beta)/(1+math.exp(beta))
        worstR=min(worstR, E-pb/hh(pb)*H)                  # 重み付き Reimer 予想
print("cases",cnt)
print("min(E - H/(2log2))      =",worst1)
print("min(maxfreq - q_BR)     =",worst2)
print("min(E - p/h(p) H) [予想] =",worstR)
# q_BR と q_ind の比較（β→0 の傾き）
def R(m): return (hh(m)-hh(m*m))/(m*(1-m))
def qind(beta):
    lo,hi=0.4,0.999999
    # R は m で単調か確認しつつ二分法：R(m*)=beta
    for _ in range(200):
        mid=(lo+hi)/2
        if R(mid)>beta: lo=mid
        else: hi=mid
    return 1-(lo+hi)/2
for b in [0,1e-3,0.01,0.1,0.2,0.233,0.3,0.45,0.49797,0.5295]:
    print(b, "q_ind",round(qind(b),6),"q_BR",round(1-1/(phi+b/(2*L2)),6))
