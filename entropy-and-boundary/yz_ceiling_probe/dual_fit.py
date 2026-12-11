"""Optimize the actual phi and two-branch L_t expressions at individual marginals."""
from intercept import np,h,LN2,constants
from scipy.optimize import brentq,minimize_scalar
from math import log,sqrt,exp


def hp(x):
    return log((1-x)/x)


def calculate(p,theta,w,T,x,probs):
    s=1-p
    m=probs@x
    js=list(w)
    _,g,a,nu,aw=constants(p,js)
    w=np.array(list(w.values()))
    A=w@aw
    L=T*g
    B=T+nu@w
    r=1-theta
    d0=h(s*s)-h(s)
    fs=w@h(s*s+2*a*s*(1-s))-h(s)
    k=hp(s*s)-hp(theta*s+r*s*s)
    C0=fs+B*d0+L*(h(theta*s+r*s*s)-h(s))
    e=probs@h(x)
    mean_t=2*m*(1-m)
    products,idx=np.unique(np.outer(x,x).ravel(),return_inverse=True)
    masses=np.bincount(idx,weights=np.outer(probs,probs).ravel())
    def count(ell):
        def phi(y):
            if y==1:return 0.
            low=2*sqrt(y)/(1+sqrt(y))
            def slope(v):
                return np.dot(w*a,np.log1p(-(y+a*(1-y)*v))-np.log(y+a*(1-y)*v))-A*hp(v)-ell
            v=low if low and slope(low)>=0 else brentq(slope,max(1e-14,low),1-1e-14)
            return w@h(y+a*(1-y)*v)-(1-y)*(A*h(v)+ell*v)
        return mean_t*ell+sum(z*phi(y) for y,z in zip(products,masses))
    cnt=minimize_scalar(lambda ell:-count(ell),bounds=(-2,3),method="bounded",options={"xatol":1e-10})
    # bh=.09. For dh=0 both branches coincide. For any dh>=0 their
    # pointwise minimum is bounded by the plus branch, so dh=0 maximizes it.
    F=h(x*x)-k*x*x
    maxF=log(1+exp(-k))
    def common(z):
        upper=(x*x>=1/(1+exp(k)))&(F<=z)
        arm=np.where(upper,F+z,2*np.sqrt(np.maximum(F*z,0)))
        return k*m*m-z+probs@arm
    cm=minimize_scalar(lambda z:-common(z),bounds=(0,maxF),method="bounded",options={"xatol":1e-12})
    cmval,z=max((common(z),z) for z in [0,maxF,cm.x])
    R=lambda m:h(theta*m+r*m*m)-theta*h(m)-r*h(m*m)
    fixed=-(B+L)*d0+L*(R(m)-R(s))-fs-A*LN2*mean_t
    beta=B+L-(2*A-1)
    late=fixed-beta*e+(B-A)*(masses@h(products))-cnt.fun+L*cmval
    return C0,float(cnt.x),sqrt(z),float(late),float(C0+r*late)


if __name__=="__main__":
    for p,T,w in ((.3888,9.55,{2:.03,3:.97}),(.389108,4.55,{4:1}),(.391,4.1,{4:1}),
                  (.395,1.1,{2:1}),(.400,.3,{2:1})):
        s=1-p
        theta=(.5-s*s)/(s*(1-s))-(.014 if p==.3888 else 0)
        for q in (.685,.85):
            x=np.array([0.,q]);pr=np.array([1-s/q,s/q])
            print(p,"zero/live",q,"C0,ell,t+/t-,late,net upper-budget score",*calculate(p,theta,w,T,x,pr))
        for x,pr in [(np.array([0.,.71,1.]),np.array([1-(s-.02)/.71-.02,(s-.02)/.71,.02])),
                     (np.array([.02,.39,.72,.95]),None)]:
            if pr is None:
                def weights(b):
                    v=np.exp(b*x)
                    return v/v.sum()
                pr=weights(brentq(lambda b:weights(b)@x-s,-20,20))
            print(p,"multi",len(x),"C0,ell,t+/t-,late,net upper-budget score",*calculate(p,theta,w,T,x,pr))
