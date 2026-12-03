# k=6（h=5）: 主イデアル型（特別点 s 個、B_i ⊆ 頭）＋鎖 で式 (1) の最小 b を全数
import itertools
h=5; N=1<<h; C=N
def ev(Bs):
    s=len(Bs); R=0; D=[0]*s
    for A in range(N):
        us=[i for i,b in enumerate(Bs) if A&b==b]; u=len(us)
        R+=(1<<u)-1
        for i in us: D[i]+=1<<(u-1)
    Dm=max(D)
    if R-Dm-1<=0: return None
    return max(s,1+((C+1)*(Dm-s))//(R-Dm-1))
best={}
for s in range(1,7):
    bb=None
    for Bs in itertools.combinations_with_replacement(range(N),s):
        b=ev(Bs)
        if b is not None and (bb is None or b<bb[0]): bb=(b,Bs)
    if bb is None: print("s=",s,"none"); continue
    print("s=",s,"min b=",bb[0],"B=",[format(x,'05b') for x in bb[1]],flush=True)
