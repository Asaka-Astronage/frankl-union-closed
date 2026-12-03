# 検算（数値、浮動小数）: 小さい和閉族で、結合の主張と座標ごとの下界を直接確かめる。
#  1) 結合 (X,Y) の周辺が pi、U=X∪Y∈F
#  2) H(U) >= sum_i E h(r(Q_i,Q_i'))、(1.1): H(U)-H(X)+sum beta(Pr(i∈U)-Pr(i∈X)) <= 0
#  3) 点ごとの不等式 g(r(x,y)) >= phi(x)+phi(y)
#  4) 座標ごと: (1-w)Delta_ind + w Delta_c >= min_q W(m_i,q)  (m_i>=1/2)
#  5) 結論: 最大頻度 >= 1/2
import numpy as np, itertools, sys
rng=np.random.default_rng(int(sys.argv[1]) if len(sys.argv)>1 else 1)
def h(x):
    x=np.clip(x,1e-300,1-1e-16); return -x*np.log(x)-(1-x)*np.log1p(-x)
def closure(gens):
    F=set(gens); ch=True
    while ch:
        ch=False
        for a in list(F):
            for b in list(F):
                if a|b not in F: F.add(a|b); ch=True
    return F
def rfun(x,y,c):
    return min(x,y) if min(x,y)<=c else c+(x-c)*(y-c)/(1-c)
def test(n,F,t,kap,A,w):
    b=-np.log(t); c=t/(1+t); lam=1/t
    F=sorted(F); wt={a:lam**bin(a).count('1') for a in F}; Z=sum(wt.values()); pi={a:wt[a]/Z for a in F}
    # 接頭辞の質量
    def pref(k):
        d={}
        for a,p in pi.items():
            key=a&((1<<k)-1); d[key]=d.get(key,0)+p
        return d
    P=[pref(k) for k in range(n+1)]
    def Q(k,pre):  # 座標 k が不在の条件付き確率
        return P[k+1].get(pre,0)/P[k][pre]
    joint={(0,0):1.0}; sumhr=0; res=[]; g=lambda r:h(r)-b*r
    for k in range(n):
        new={}; Ehr=0; Egr=0; EhQ=0; m=0; EhQQ=0
        for (a,bb),p in joint.items():
            x=Q(k,a); y=Q(k,bb); r=rfun(x,y,c)
            Ehr+=p*h(r); Egr+=p*g(r); EhQ+=p*h(x); m+=p*x
            for da,db,pp in [(0,0,r),(0,1,x-r),(1,0,y-r),(1,1,1-x-y+r)]:
                if pp>1e-15:
                    key=(a|(da<<k),bb|(db<<k)); new[key]=new.get(key,0)+p*pp
                else: assert pp>-1e-12
        # 独立側
        for a,pa in P[k].items():
            for bb,pb in P[k].items(): EhQQ+=pa*pb*h(Q(k,a)*Q(k,bb))
        joint=new; sumhr+=Ehr
        res.append((m,(1-w)*(EhQQ-EhQ+b*m*(1-m))+w*(Egr+b*m-EhQ)))
    # 1)
    mx={};my={};U={}
    for (a,bb),p in joint.items():
        mx[a]=mx.get(a,0)+p; my[bb]=my.get(bb,0)+p; U[a|bb]=U.get(a|bb,0)+p
    assert all(abs(mx.get(a,0)-pi[a])<1e-9 for a in F) and all(abs(my.get(a,0)-pi[a])<1e-9 for a in F)
    assert all(u in pi for u in U)
    HU=-sum(p*np.log(p) for p in U.values() if p>0); HX=-sum(p*np.log(p) for p in pi.values())
    fr=lambda D,i: sum(p for a,p in D.items() if a>>i&1)
    lhs=HU-HX+b*sum(fr(U,i)-fr(pi,i) for i in range(n))
    assert HU>=sumhr-1e-9, (HU,sumhr)
    assert lhs<=1e-9, lhs
    lamS=1-w*kap/(1-w); worst=1e9
    for m,T in res:
        if 0.5<=m<1-1e-9:
            q=np.linspace(m,1,2001)
            Wm=((1-w)*(m*m*h(q*q)/q**2-lamS*m*h(q)/q+b*m*(1-m))-w*A*(1-m)).min()
            assert T>=Wm-1e-9,(m,T,Wm); worst=min(worst,T-Wm)
    maxf=max(fr(pi,i) for i in range(n))
    assert maxf>=0.5-1e-12
    return lhs,worst,maxf
def pointwise(t,kap,A):
    b=-np.log(t); c=t/(1+t); g=lambda r:h(r)-b*r
    x=np.linspace(0,1,801); X,Y=np.meshgrid(x,x)
    R=np.where(np.minimum(X,Y)<=c,np.minimum(X,Y),c+(X-c)*(Y-c)/(1-c))
    rx=c+(x-c)**2/(1-c); D=np.where(x>c,g(c)-g(rx),0); phi=g(np.minimum(x,c))-g(c)/2-D/2
    d1=(g(R)-phi[None,:]-phi[:,None]).min()
    neglam=2*phi+b*x-h(x)
    d2=(neglam-(kap*h(x)-A*(1-x))).min()
    return d1,d2
if __name__=="__main__":
    for t,kap,A,w in [(3/5,0.4,0.497,0.31),(8/13,0.4,0.501,0.31)]:
        print("t=%.5f pointwise min g(r)-phi-phi = %.2e ; min(-lam - (kap h - A(1-x))) = %.2e"%((t,)+pointwise(t,kap,A)))
        cnt=0; wl=-1e9; ww=1e9; mf=1
        for trial in range(1500):
            n=int(rng.integers(2,7)); k=int(rng.integers(1,6))
            gens=[int(rng.integers(1,1<<n)) for _ in range(k)]
            if rng.random()<0.5: gens.append(0)
            F=closure(gens)
            lhs,worst,maxf=test(n,F,t,kap,A,w); cnt+=1; wl=max(wl,lhs); ww=min(ww,worst); mf=min(mf,maxf)
        print("  families %d: max LHS(1.1) = %.3e (<=0), min slack of coordinate bound = %.3e (>=0), min max-freq = %.4f"%(cnt,wl,ww,mf))
