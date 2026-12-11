"""Finite relaxations for mixed base/trace channels and one branching two-cut law."""
from itertools import combinations_with_replacement
from intercept import np,h,constants,linprog
from extensions import channels
from scipy.optimize import minimize_scalar,brentq,minimize


def setup(p,nested):
    s,g,_,nu,_=constants(p,range(2,9))
    rates=np.unique(np.r_[s,.652,.684,.705,.80,.8499])
    rates=rates[(rates>=s)&(s*h(rates)/rates>.295)]
    if nested:
        a,c,z,d,q=np.array(list(combinations_with_replacement(range(len(rates)),5))).T
    else:
        a,c,q=np.array(list(combinations_with_replacement(range(len(rates)),3))).T
        z=d=c
    X={b:channels(s,b,rates,list(range(2,9))) for b in (2,3)}
    def score(frac):
        t,mid=frac
        r=1-t-mid
        if r<0 or t<0 or mid<0:return -1.
        pri=[]
        linear=[]
        poolprices=[]
        bases=(2,) if nested else (2,3)
        ks=(2,) if nested else (2,3)
        for b in bases:
            ub,pool=X[b]
            B=ub[a]*t+ub[z]*mid+ub[q]*r
            pri.append(B)
            linear.append(pool[a]*t+pool[z]*mid+pool[q]*r)
            poolprices.extend(nu)
        common=[]
        for k in ks:
            y1=s*rates[c]**(k-1)
            um=y1/rates[z]**k*h(rates[z]**k)-s/rates[z]*h(rates[z])
            yl=s*rates[c]*rates[d]**2 if nested else y1
            arms=4 if nested else k
            ul=yl/rates[q]**arms*h(rates[q]**arms)-s/rates[q]*h(rates[q])
            cm=mid*um+r*ul+h(t*s+mid*y1+r*yl)-t*h(s)-mid*h(y1)-r*h(yl)
            common.append(g*cm)
        # B_b=T_b+sum_j nu_j w_bj; split the total T freely among k.
        tab=np.column_stack(linear+pri+common)
        K=len(poolprices);nb=len(bases);nk=len(ks)
        eq=np.array([np.r_[np.ones(K),np.zeros(nb+nk+1)],
                     np.r_[poolprices,-np.ones(nb),np.ones(nk),0]])
        con=np.c_[-tab,np.ones(len(tab))]
        # Preserve T_b>=0 as well as B_b>=0 on each base.
        for i in range(nb):
            row=np.zeros(K+nb+nk+1)
            row[7*i:7*i+7]=nu
            row[K+i]=-1
            con=np.vstack((con,row))
        res=linprog(np.r_[np.zeros(K+nb+nk),-1],A_ub=con,b_ub=np.zeros(len(con)),A_eq=eq,b_eq=[1,0],
                    bounds=[(0,None)]*(K+nb+nk)+[(None,None)],method="highs")
        if res.status==3:return float("inf")
        assert res.success,res.message
        return -res.fun
    return score


def best(p,nested):
    score=setup(p,nested)
    if not nested:
        rr=minimize_scalar(lambda t:-score((t,0)),bounds=(0,1),method="bounded")
        return max(score((0,0)),score((1,0)),-rr.fun)
    # Fractions refer to single copied arm, two branches, then four leaves.
    grid=np.linspace(0,1,6)
    def transformed(x):return score((x[0],(1-x[0])*x[1]))
    pairs=[(a,b) for a in grid for b in grid]
    starts=sorted(pairs,key=transformed,reverse=True)[:2]
    value=transformed(starts[0])
    for start in starts:
        r=minimize(lambda x:-transformed(x),start,method="Nelder-Mead",bounds=[(0,1)]*2,
                   options={"maxiter":110,"xatol":1e-5})
        value=max(value,-r.fun)
    return value


if __name__=="__main__":
    for nested in (False,True):
        vals=[best(p,nested) for p in (.391,.395,.4)]
        lo=brentq(lambda p:best(p,nested),.389,.395,xtol=1e-8)
        print("nested",nested,"crossing, margins at .391/.395/.4",lo,vals,flush=True)
