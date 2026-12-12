from design import *
import sys
def makegrid(n):
 x=np.sin(np.arange(1,n+1)*(np.pi/2/n))**2
 return x
def prepare(n,levels,X=None,ab=(.746,.936),mode=0):
 global x,A0,R
 x=makegrid(n) if X is None else X
 A0=h(x)/x;R=1/x
def common(y,t):
 m=z.m;r=z.r;L=z.L;theta=z.theta
 k=dh(y)-dh(m*theta+r*y)
 assert k>=-1e-10
 F=h(x*x)-k*x*x
 def f(b):
  return np.where((F<b*b)&(x*x>1/(1+np.exp(k))),F+b*b,2*b*np.sqrt(np.maximum(F,0)))
 delta=hinge*theta/(r*L)
 if t*t<=.09*delta or t*t>=np.log1p(np.exp(-k)):return np.ones_like(x)*(-1e5)
 return L*(np.minimum(f(t),f(np.sqrt(t*t-.09*delta))+delta*x)*m*R-t*t+k*y+z.J(m,y)/r)
