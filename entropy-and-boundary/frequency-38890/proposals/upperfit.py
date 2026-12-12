"""Price dual search. No proof status."""
import numpy as np
from scipy.optimize import linprog,differential_evolution
from numerical import h,chi,log2
def make(P,cap=.103,ce=.33):
 global m,g,aa,bill,pars,D0,D1,prepost,n
 m=1-P;g=2*m-1
 aa=np.array([.25,.125,.0625]);bill=np.arange(1,4)*(1+2*aa)
 pars=[]
 for q in np.r_[np.arange(.62,.851,.004),.8554]:
  pars.append((q,q,m))
 for y in [.90,.91,.92,.924,.928,.934,.94,.95,.96,.97,.98]:
  for x in np.arange(.68,.841,.01):
   a=min(.99999,max(.00001,(cap-.000001-chi(y)/y)/(chi(x)/x-chi(y)/y)))
   for a1 in [a,(ce+.000001-m*h(y)/y)/(m*h(x)/x-m*h(y)/y),(.295001-m*h(y)/y)/(m*h(x)/x-m*h(y)/y)]:
    b=m*a1/x;c=m*(1-a1)/y;e=b*h(x)+c*h(y)
    if b+c<1 and 0<a1<1 and e>.295 and (e>ce or (b*chi(x)+c*chi(y))/m<cap):
     pars.append((round(x,4),y,round(a1*m,10)))
 x,y,d=np.array(pars).T
 b=d/x;c=(m-d)/y;o=1-b-c;k=1-c
 n=len(x);e=b*h(x)+c*h(y);dead=o*(2-o);z=2*m/(2-o)
 S=dead*h(z);u=0
 F=dead[:,None]*h(z[:,None]*aa)
 for i,wi in [(x,b),(y,c)]:
  for j,wj in [(x,b),(y,c)]:
   p=i*j;t=i+j-2*p
   u+=wi*wj*h(p);S+=wi*wj*(h(p)+(1-p)*h(t/(1-p)))
   F+=(wi*wj)[:,None]*h(p[:,None]+aa*t[:,None])
 O=2*m*(1-m)*log2-2*e+S
 f=F-e[:,None]-O[:,None]*h(aa)/log2
 D1=np.c_[u-e,f];D0=np.r_[h(m*m)-h(m),h(m*m+2*m*(1-m)*aa)-h(m)]
 def J(t,v,w):return h(t*v+(1-t)*w)-t*h(v)-(1-t)*h(w)
 def prepost(t,u,mode):
  def W(a):return J(a,m,d*d/k+c*y*y)+(1-a)*(b*b/k*h(x*x)+c*h(y*y)-e)
  # Pattern t is the jump or u is the jump. Equal cuts use only the first column.
  if mode==1:return t*D0+(1-t)*D1,np.array([W(t)])
  def post():
   return (t/u)*J(u,m,b*x*x+c*y*y)+(1-t/u)*(b*J(u,x,x*x)+c*J(u,y,y*y))+(1-u)*(b*h(x*x)+c*h(y*y)-e)
  pre=J(t,m,m*m)+(u-t)*D0[0]+(1-u)*(u0-e)
  return np.vstack([t*D0+(1-t)*D1,u*D0+(1-u)*D1]),np.stack([np.r_[W(t),pre],np.r_[post(),W(u)]])
 u0=u
def payoff(cuts,separate=False,allowed=None):
 t=cuts[0];u=cuts[-1]
 d,C=prepost(t,u,len(cuts))
 # two independently selected price columns with common w, or mix at fixed r
 if allowed!=None:C=allowed*C[0:1]+(1-allowed)*C[1:]
 d0=d[:,0];f=d[:,1:];G=d0+g*C
 scores=f+(g-2*m*aa)*C[:,:,None]+bill*G[:,:,None]
 if separate:
  scores=np.concatenate([scores,G[:,:,None]*7],axis=2)
 else:scores=np.concatenate([scores,G[:,:,None]*9+scores],axis=2)
 return np.hstack(list(scores))
def dual(cuts,verbose=False):
 scores=payoff(cuts,True)
 k=scores.shape[1]
 sol=linprog(np.r_[np.zeros(k),-1.],A_ub=np.c_[-scores,np.ones(len(scores))],b_ub=np.zeros(len(scores)),A_eq=[np.r_[np.ones(k),0]],b_eq=[1.],bounds=[(0,None)]*k+[(None,None)],method='highs')
 w=-sol.ineqlin.marginals
 if verbose:
  print(cuts,-sol.fun,'prices',np.round(sol.x,6),'active',[(i//n,pars[i%n],round(w[i],6)) for i in np.flatnonzero(w>1e-6)])
 return -sol.fun,w
if __name__=='__main__':
 for P in [.38890,.38895,.38900,.38905,.38910,.38915,.38920]:
  make(P)
  print('CAP',P,n,flush=True)
  for k in [1,2]:
   rv=differential_evolution(lambda x:-dual(sorted(x))[0],[(.36,.72)]*k,popsize=6,tol=.002,maxiter=18,seed=1)
   dual(sorted(rv.x),True)
