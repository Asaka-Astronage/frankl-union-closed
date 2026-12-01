"""Numerical exploration for the reweighted nonempty projection (not a proof)."""
import numpy as np
from math import log
from scipy.optimize import minimize
from itertools import combinations_with_replacement
H=lambda x:0 if x in (0,1) else -x*log(x)-(1-x)*log(1-x)
i,j=np.array(list(combinations_with_replacement(range(4),2))).T
z=((i+1)*(j+1)-1)//4
def optimize(M,d,r):
    m=M-4;p=(1-r)*d/m;ell=H(2*p-p*p)/H(p) if p<.381966 else (1+5**.5)/2*(1-p)
    L=ell/(1+r);u=2*r/(1+r)
    def cons(x):
        w=x[1:5];g=x[5:].reshape(4,3)
        a=L*np.log(np.arange(1,5))+np.exp(w)/np.arange(1,5)-u*w
        return np.r_[np.diff(w),x[0]-(a[i]+a[j])/2+1+(1-u)*w[z]-(g[i]*g[j]).sum(axis=1)]
    s=minimize(lambda x:x[0],np.r_[1,np.log(np.arange(1,5)),np.random.default_rng(44).normal(0,.2,12)],constraints=[dict(type='ineq',fun=cons)],method='SLSQP',options=dict(ftol=1e-9,maxiter=100))
    return s.x[0]+(H(r*r)-ell*H(r))/(1-r*r)-(L-1)*log(m),s.x
if __name__=='__main__':
    for M in [20,30,40,50,60,70,80,90,100,120,150,200,300,500,1000,3000]:
        d=4*M/11
        v,r=min((optimize(M,d,r)[0],r) for r in np.arange(.03,.451,.02))
        print(M,round(v,5),round(r,3),flush=True)
