import numpy as np
from scipy.special import entr
from scipy.optimize import minimize_scalar, minimize, brentq
def h(x):return entr(x)+entr(1-x)
def dh(x):return np.log((1-x)/x)
log2=np.log(2.)
def chi(x):return h(.91*x)/.91-h(x)+x*np.log(.91)
def setup(p=.38885,T=9.55,w2=.03,w4=0,t=.51805459677):
 global m,g,arms,a,A,B,L,k,theta,r,M,H,s,rank
 s=m=1-p;g=2*s-1;arms=[(z,w) for z,w in [(.25,w2),(.125,1-w2-w4),(.0625,w4)] if w>0]
 a=sum(z*w for z,w in arms);A=sum(w*h(z) for z,w in arms)/log2;B=T-1+2*s*a/g;L=T*g
 theta=t;r=1-t;M=B-A;k=dh(s*s)-dh(t*s+r*s*s);rank=J(s,s*s)
 H=B*(h(m*m)-h(m))+sum(w*h(m*m+2*z*m*(1-m)) for z,w in arms)-h(m)+L*(h(theta*m+r*m*m)-h(m))
def J(x,y):return h(theta*x+r*y)-theta*h(x)-r*h(y)
def read(x,y,b):
 c=(m-b*x)/y;d=1-b-c;z=2*m/(2-d);dead=d*(2-d)
 e=b*h(x)+c*h(y);v=0;Hk=dead*h(z);Hu=sum(w*dead*h(z*a) for a,w in arms)
 for X,wt in [(x,b),(y,c)]:
  for Y,w2 in [(x,b),(y,c)]:
   P=X*Y;S=X+Y-2*P
   v+=wt*w2*h(P);Hk+=wt*w2*(h(P)+(1-P)*h(S/(1-P)))
   Hu+=wt*w2*sum(w*h(P+a*S) for a,w in arms)
 O=2*m*(1-m)*log2-2*e+Hk
 return B*(v-e)+Hu-e-A*O,v,e
