"""Collision-free limit of distinct singleton predecessor labels on a copied record."""
from intercept import np,h,LN2,xlogy,constants
from scipy.optimize import differential_evolution


def ce(y,x):
    return -xlogy(y,x)-xlogy(1-y,1-x)


def score(pr,x,w,T,s,theta,details=False):
    x=np.asarray(x)
    m=pr@x
    e=pr@h(x)
    weights=np.outer(pr,pr)
    X,Y=x[:,None],x[None,:]
    p=X*Y
    t=X+Y-2*p
    d=np.divide(X*(1-Y),t,out=np.zeros_like(t),where=t>0)
    g=2*s-1
    B=T-1+2*s/g*sum(z*2**-j for j,z in w.items())
    L=T*g
    common=pr@(ce(x*x,x)-h(x))
    ik=2*h(m)-2*m*(1-m)*LN2-np.sum(weights*(h(p)+(1-p)*h(np.divide(t,1-p,out=np.zeros_like(t),where=p<1))))
    price=B
    omit=B*p
    extra=0.
    for j,v in w.items():
        a=2**-j
        left=d**j
        right=(1-d)**j
        both=(a-a*left-a*right)/(1-2*a)
        ih=t*(h(a)-a*h(left)-a*h(right)-(1-2*a)*h(both))
        extra+=v*(np.sum(weights*(a*ce(p+t*left,X)+a*ce(p+t*right,Y)+ih))-h(a)/LN2*(2*(h(m)-e)-ik))
        price+=v*(1-2*a)
        omit+=v*(1-2*a)*(p+t*both)
    ref=omit/price
    res=price*np.sum(weights*h(ref))+extra-(1+B)*e+L*(1-theta)*common
    if details:return res,common,ref
    return res


def main():
    for p,T,w in ((.3888,9.55,{2:.03,3:.97}),(.391,4.1,{4:1}),
                  (.395,1.1,{2:1}),(.4,.3,{2:1})):
        s=1-p
        theta=(.5-s*s)/(s*(1-s))-(.014 if p==.3888 else 0)
        def obj(z,ret=False):
            m=s+(.90-s)*z[3]
            x=np.array([m*z[0],m,m+(1-m)*z[1]])
            pl=(x[2]-m)/(x[2]-x[0])
            weights=np.array([z[2]*pl,1-z[2],z[2]*(1-pl)])
            e=weights@h(x)
            psi=weights@(h(.91*x)/.91-h(x)+x*np.log(.91))/m
            if e<=.295 or (e<=.350 and psi>.158):return 1+max(.295-e,0)
            if ret:return weights,x,e,psi,score(weights,x,w,T,s,theta,True)
            return score(weights,x,w,T,s,theta)
        res=differential_evolution(obj,[(1e-8,1-1e-8)]*4,seed=31098,popsize=9,maxiter=80,tol=1e-9)
        print("sparse-class search",p,res.fun,obj(res.x,True),flush=True)


if __name__=="__main__":
    main()
