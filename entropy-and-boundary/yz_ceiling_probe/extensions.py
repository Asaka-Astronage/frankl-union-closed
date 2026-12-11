"""Matched-price comparisons of b-arm base and k-arm common channels."""
from math import comb
from intercept import np,h,LN2,linprog,brentq,constants
from scipy.optimize import minimize_scalar
from scipy.special import xlogy


def count_binomial(b,m):
    m=np.asarray(m)[...,None]
    return np.concatenate([comb(b,k)*m**(b-k)*(1-m)**k for k in range(b+1)],axis=-1)


def ent(P):
    return -np.sum(xlogy(P,P),axis=-1)


def channels(s,b,qs,js):
    q=qs[:,None]
    live=(s/q)**b
    cond=count_binomial(b,qs)
    marg=count_binomial(b,s)
    dead=np.divide(marg-live*cond,1-live,out=np.zeros_like(cond),where=(1-live)>1e-12)
    dead=np.clip(dead,0,1)
    ik=ent(marg)-live*ent(cond)[:,None]-(1-live)*ent(dead)[:,None]
    e=s*h(q)/q
    omit=(1-np.arange(b+1)[:,None]/b)**np.array(js)[None,:]
    eta=h(np.exp2(-np.asarray(js,dtype=float)))/LN2
    ret=live*h(cond@omit)+(1-live)*h(dead@omit)-e-eta*(b*(h(s)-e)-ik)
    return live*h(q**b)-e,ret


def game(p,b,k,js=(2,3,4,5,6,7,8),bare=False):
    s,g,_,nu,_=constants(p,js)
    rates=np.unique(np.r_[s,.65,.67,.685,.705,.75,.80,.8499])
    rates=rates[(rates>=s)&(s*h(rates)/rates>.295)]
    i,c,q=np.array([(i,c,q) for q in range(len(rates)) for c in range(q+1) for i in range(c+1)]).T
    base,pool=channels(s,b,rates,js)
    if bare:i=c=q=np.array([0])
    ls=rates[q];cs=rates[c]
    y=s*cs**(k-1)
    uc=s*cs**(k-1)/ls**k*h(ls**k)-s*h(ls)/ls
    def val(theta):
        r=1-theta
        com=r*uc+h(theta*s+r*y)-theta*h(s)-r*h(y)
        ab=theta*base[i]+r*base[q]
        ap=theta*pool[i]+r*pool[q]
        tab=np.c_[ap+ab*nu,ab+g*com[:,None]]
        z=linprog(np.r_[np.zeros(len(js)+1),-1],
                  A_ub=np.vstack((np.c_[-tab,np.ones(len(tab))],np.r_[-nu,-1,0])),
                  b_ub=np.zeros(len(tab)+1),A_eq=[np.r_[np.ones(len(js)),0,0]],b_eq=[1],
                  bounds=[(0,None)]*(len(js)+1)+[(None,None)],method='highs')
        if z.status==3:return np.inf
        assert z.success
        return -z.fun
    grid=np.linspace(0,1,13)
    vals=[val(t) for t in grid];best=int(np.argmax(vals))
    if vals[best]==np.inf:return np.inf
    rr=minimize_scalar(lambda t:-val(t),bounds=(grid[max(0,best-1)],grid[min(12,best+1)]),method="bounded")
    return max(vals[best],-rr.fun)


def main():
    for b,k in ((2,2),(2,3),(2,4),(3,2),(3,3),(3,4)):
        vals=[game(p,b,k) for p in (.3888,.391,.395,.4)]
        hi=brentq(lambda p:game(p,b,k,bare=True),.37,.45)
        lo=brentq(lambda p:game(p,b,k),.34,.43)
        print("base/common, interpolated finite-row crossing, bare, margins",b,k,lo,hi,vals,flush=True)
    for p in (.391,.395,.4):
        s=1-p
        for b in (2,3):
            K=count_binomial(b,s)
            print("p/base, iid and j=2,3 homogeneous gains",p,b,h(s**b)-h(s),
                  *[h(K@((1-np.arange(b+1)/b)**j))-h(s) for j in (2,3)])
    print("hybrid/copy mixing theta chosen at p=.4 to put the mean at 1/2")
    s=.6
    print((.5-(s*s+.5*s*(1-s)))/(s-(s*s+.5*s*(1-s))), LN2-h(s))


if __name__=="__main__":
    main()
