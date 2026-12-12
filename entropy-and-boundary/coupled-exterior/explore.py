import numpy as np
from scipy.special import entr
from scipy.optimize import brentq
def h(x):return entr(x)+entr(1-x)
def row(m,q,a,charge=False):
 b=m/q; v=b*b;t=2*m*q/(m+q)
 e=b*h(q);u=v*h(q*q)
 O=-2*e+2*m*(1-m)*np.log(2)+u+v*(1-q*q)*h(2*q/(1+q))+(1-v)*h(t)
 pay=(1-v)*((1-t/4)*h((.5-t/4)/(1-t/4))-.75*t*h(1/3)-(1-t)*np.log(2))
 return u-e,v*h(q*q+2*a*q*(1-q))+(1-v)*h(a*t)-e-h(a)/np.log(2)*O+charge*(a==.25)*pay
