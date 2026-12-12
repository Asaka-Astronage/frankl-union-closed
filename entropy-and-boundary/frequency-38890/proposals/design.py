from numerical import *
import numerical as z
from scipy.optimize import linprog
def phi(p,l):
 p=np.asarray(p)
 q=np.sqrt(p);u=1-p;lo=2*q/(1+q);hi=np.ones_like(p)
 for _ in range(42):
  v=(lo+hi)/2
  with np.errstate(divide='ignore',invalid='ignore'):
   pos=sum(w*a*dh(p+a*u*v) for a,w in z.arms)-z.A*dh(v)>l
  hi=np.where(pos,v,hi);lo=np.where(pos,lo,v)
 v=lo
 return sum(w*h(p+a*u*v) for a,w in z.arms)-z.A*u*h(v)-l*u*v
def D(x):return 1+(1-x)*np.log1p(-np.minimum(x,1-1e-16))/x
