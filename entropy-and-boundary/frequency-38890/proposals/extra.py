from proposals import upperfit as u
from numerical import h
import numpy as np
def enhance():
 old=u.prepost
 m=u.m
 def J(t,x,y):return h(t*x+(1-t)*y)-t*h(x)-(1-t)*h(y)
 q=np.array([s[0] for s in u.pars if s[0]==s[1]])
 n=len(q)
 x=q[:,None];y=q
 ids=np.where(x<=y)
 r=x[ids[0],0];s=y[ids[1]]
 dr=u.D1[ids[0]];ds=u.D1[ids[1]]
 def gain(t,v,k):
  d,C=old(t,v,k)
  Z=t*u.D0+(v-t)*dr+(1-v)*ds
  w1=J(t,m,m*m)+(v-t)*dr[:,0]+(1-v)*ds[:,0]
  w2=t/v*J(v,m,m*r)+(1-t/v)*m/r*J(v,r,r*r)+(1-v)*(m*r*h(s*s)/(s*s)-m*h(s)/s)
  return np.vstack([d,Z]),np.hstack([C,np.vstack([w1,w2])])
 u.prepost=gain
 return r,s
if __name__=='__main__':
 from scipy.optimize import differential_evolution
 for p in [.38895,.389,.38905,.3891]:
  u.make(p);r,s=enhance()
  rv=differential_evolution(lambda x:-u.dual(sorted(x))[0],[(.45,.68)]*2,seed=1,popsize=5,tol=.005,maxiter=14)
  v,w=u.dual(sorted(rv.x))
  print(p,sorted(rv.x),v,[(u.pars[i%u.n] if i<2*u.n else (r[i-2*u.n],s[i-2*u.n]),round(w[i],6)) for i in np.flatnonzero(w>1e-6)])
