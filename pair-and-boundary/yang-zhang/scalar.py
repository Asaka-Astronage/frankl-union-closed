"""Independent scalar implementation of B.10, in double precision (search only)."""
from math import exp, log, log1p, sqrt
from functools import lru_cache
from scipy.optimize import brentq, differential_evolution, minimize_scalar
from balance import h,hp,theta,r,s,B,L,weights,A,abar,f,k,d0,mix,debit

M=B-A
beta=B+L-(2*A-1)
dh=.50*theta/(r*L)
ln2=log(2)
def A0(x): return h(x)/x
def ap(x): return log1p(-x)/(x*x)
def D(x): return 1. if x==1 else 1+log1p(-x)*(1-x)/x
def dp(x): return (-x-log1p(-x))/(x*x)
def dpp(x): return (x*x/(1-x)+2*(x+log1p(-x)))/x**3
def edge(p): return 2*sqrt(p)*(1-sqrt(p))
def slope(p,v): return sum(w*2**-j*hp(p+2**-j*(1-p)*v) for j,w in weights.items())-A*hp(v)
def kernel(p,t):
    if p==1:return 0.
    return sum(w*h(p+2**-j*t) for j,w in weights.items())-A*(1-p)*h(t/(1-p))
def envelope(p,ell):
    if p==1:return 0.
    low=2*sqrt(p)/(1+sqrt(p))
    if low and slope(p,low)>=ell:v=low
    else:v=brentq(lambda z:slope(p,z)-ell,max(1e-14,low),1-1e-14)
    t=(1-p)*v
    return kernel(p,t)-ell*t
def fitted(m,e):
    if e==0:return 1.
    if e<1e-8:
        gap=brentq(lambda y:m*h(y)/(1-y)-e,0,1-m,xtol=1e-100)
        return 1-gap
    if abs(e-h(m))<1e-15:return m
    return brentq(lambda q:m*A0(q)-e,m,1,xtol=1e-15)
def features(xs,ps):
    m=sum(x*p for x,p in zip(xs,ps))
    e=sum(p*h(x) for x,p in zip(xs,ps))
    psi=sum(p*(h(.91*x)/.91-h(x)+x*log(.91)) for x,p in zip(xs,ps))/m
    return m,e,psi,fitted(m,e)
def calibration(m,q):
    t0=2*m*q/(m+q)
    ell=slope(0,t0)
    plus=m*sqrt(A0(q*q)-k)
    return ell,plus,sqrt(plus*plus-.09*dh)
def common(x,plus,minus):
    F=h(x*x)-k*x*x
    def arm(t):
        if x*x>=1/(1+exp(k)) and F<=t*t:return F+t*t
        return 2*t*sqrt(max(F,0))
    return min(arm(plus),arm(minus)+dh*x)
def Cell(m,ell):
    return -(B+L)*d0+L*(mix(m,m*m)-mix(s,s*s))-f(s)+debit+2*m*(1-m)*(ell-A*ln2)
def score(m,q,one,two):
    ell,tp,tm=calibration(m,q)
    E=sum(px*py*(M*h(x*y)+envelope(x*y,ell)) for x,px in one for y,py in two if px*py)
    cm=sum(p*common(x,tp,tm) for law in (one,two) for x,p in law)/2
    return Cell(m,ell)-beta*m*A0(q)+E+L*(k*m*m-tp*tp+cm)
def baseline(m,q):
    b=(m/q)**2
    e=m*A0(q); u=b*h(q*q)
    t0=2*m*q/(m+q);te=2*q*(1-q)
    alpha=(1-m*m)*h(2*m/(1+m))-b*(1-q*q)*h(2*q/(1+q))-(1-b)*h(t0)
    return ((B+L)*(u-e-d0)+(1-2*A)*(h(m)-e)+A*(h(m*m)-u+alpha)
        + sum(w*(b*h(q*q+2**-j*te)+(1-b)*h(2**-j*t0)-h(m)-h(s*s+2**(1-j)*s*(1-s))+h(s)) for j,w in weights.items())
        +L*(mix(m,m*m)-mix(s,s*s))+debit)
def B45(q,x):
    # Use the compact complement. At the contact the removable quotient is zero.
    m=s;p0=q*q
    ell,tp,tm=calibration(m,q)
    t0=2*m*q/(m+q)
    phi0=kernel(0,t0)-ell*t0
    te=edge(p0);v=te/(1-p0)
    G0=(kernel(p0,te)-ell*te-phi0)/p0
    b=1/q-2
    phip=sum(w*hp(p0+2**-j*te)*(1+2**-j*b) for j,w in weights.items())+A*(h(v)-hp(v)*(b+v))-ell*b
    G1=(phip-G0)/p0
    C=.25+6.5*(q-.629); lin=G1+2*C*p0
    def hh(p):return M*D(p)-lin*p+C*p*p
    def hh1(p):return M*dp(p)-lin+2*C*p
    Hpp=M*dpp(p0)+2*C
    rho=(2*q*(-M/p0-hh1(p0))+2*L*q*ap(p0))/ap(q)
    w=1/s-1/q
    intercept=baseline(s,q)/s**2-.000010*w
    if abs(x-q)<1e-7:return intercept
    z=(A0(x)-A0(q))/ap(q)
    R=1/x-1/q+z/q**2
    V=hh(x*x)-2*hh(q*x)+hh(p0)-2*z*(x*hh1(q*x)-q*hh1(p0))+z*z*(hh1(p0)+p0*Hpp)
    U=2*(-M*log(x/q)-hh(q*x)+hh(p0))+L*(common(x,tp,tm)/(s*x)-2*(tp/s)**2)-rho*(A0(x)-A0(q))
    return intercept+U-w*V/R+.000010*R
def arbitrary_law(m,q,lo,hi):
    # Fix moments using support {lo,m,hi}; interpolate the point mass at m
    # with the endpoint mixture of the same mean.
    lo=lo*m;hi=m+(1-m)*hi
    if hi==lo:return None
    pl=(hi-m)/(hi-lo); loss=h(m)-pl*h(lo)-(1-pl)*h(hi)
    if loss<=0:return None
    a=(h(m)-m*A0(q))/loss
    if a<0 or a>1:return None
    return [(lo,a*pl),(m,1-a),(hi,a*(1-pl))]
def adversarial():
    def trial(z):
        q,mu,l1,u1,l2,u2=z
        m=s+mu*(min(q,.640)-s)
        one=arbitrary_law(m,q,l1,u1);two=arbitrary_law(m,q,l2,u2)
        if one is None or two is None:return 1.
        return score(m,q,one,two)-.000000017-2.30*m*m*(m-s)
    ranges=[(.629,.800)]+[(0,1)]*5
    result=differential_evolution(trial,ranges,seed=1098,popsize=9,maxiter=70,tol=1e-10,polish=True)
    print('B.18(i) cross-law DE minimum slack',result.fun,'evaluations',result.nfev,'parameters',list(result.x))
    assert result.fun>0
    for q in (.629,.7,.8):
        for m in (s,min(q,.640)):
            law=[(0,1-m/q),(q,m/q)]
            assert abs(score(m,q,law,law)-baseline(m,q))<1e-12
    rr=minimize_scalar(lambda q:baseline(s,q),bounds=(.629,.8),method='bounded',options={'xatol':1e-14})
    print('B.42 minimum at s, including ends',min((baseline(s,q),q) for q in (.629,.8,rr.x)))
    # Search both closed components x outside the .012 contact band, including
    # logarithmically distributed rates down to the small-tail cutoff.
    for side in (0,1):
        def transform(z):
            q,t=z
            return q,(2**-28*exp(t*log((q-.012)*2**28)) if not side else q+.012+t*(1-q-.012))
        res=differential_evolution(lambda z:B45(*transform(z)),[(.629,.700),(0,1)],seed=1098+side,tol=1e-10)
        candidates=[transform(res.x)]+[transform((q,t)) for q in (.629,.7) for t in (0,1)]
        print('B.45 compact side',side,'minimum witness',min((B45(q,x),q,x) for q,x in candidates))
    print('B.45 contact intercept minimum on 501 fits', min(B45(.629+.071*i/500,.629+.071*i/500) for i in range(501)))

if __name__=='__main__':adversarial()
