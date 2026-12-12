"""Heuristic common-price search. Finite attack menu, never a certificate."""
import numpy as np
from proposals import upperfit as u
from proposals.extra import enhance
from numerical import h,chi,log2
from scipy.optimize import differential_evolution,linprog
def add_atoms():
 m=u.m;a=u.aa
 rng=np.random.default_rng(1691)
 x=np.sort(rng.uniform(.45,.99,size=(5600,3)),axis=1)
 p=rng.dirichlet(np.ones(3),len(x))*m/x
 e=np.sum(p*h(x),axis=1);psi=np.sum(p*chi(x),axis=1)/m
 ids=(p.sum(axis=1)<1)&(e>.295)&((e>.330)|(psi<.103))
 x=x[ids][:384];p=p[ids][:384];e=e[ids][:384]
 o=1-p.sum(axis=1);dead=o*(2-o);z=2*m/(2-o)
 S=dead*h(z);v=0;F=dead[:,None]*h(z[:,None]*a)
 for i,wi in zip(x.T,p.T):
  for j,wj in zip(x.T,p.T):
   q=i*j;l=i+j-2*q
   v+=wi*wj*h(q);S+=wi*wj*(h(q)+(1-q)*h(l/(1-q)))
   F+=(wi*wj)[:,None]*h(q[:,None]+a*l[:,None])
 O=2*m*(1-m)*log2-2*e+S
 D1=np.c_[v-e,F-e[:,None]-O[:,None]*h(a)/log2]
 k=p.copy();k[:,0]+=o
 coarse=np.sum((p*x)**2/k,axis=1);fine=np.sum(p*x*x,axis=1)
 coarseU=np.sum(p*p/k*h(x*x),axis=1)-e;fineU=np.sum(p*h(x*x),axis=1)-e
 old=u.prepost
 def J(t,x,y):return h(t*x+(1-t)*y)-t*h(x)-(1-t)*h(y)
 def combined(t,b,mode):
  d,C=old(t,b,mode)
  W=lambda c:J(c,m,coarse)+(1-c)*coarseU
  post=t/b*J(b,m,fine)+(1-t/b)*np.sum(p*J(b,x,x*x),axis=1)+(1-b)*fineU
  pre=J(t,m,m*m)+(b-t)*u.D0[0]+(1-b)*D1[:,0]
  return np.vstack([d,t*u.D0+(1-t)*D1,b*u.D0+(1-b)*D1]),np.hstack([C,np.array([np.r_[W(t),pre],np.r_[post,W(b)]])])
 u.prepost=combined
def run(p,t3,high=False):
 u.make(p)
 enhance();add_atoms()
 base=np.array([17.,t3,4.57964])
 u.bill=base-1+2*u.m*u.aa/u.g
 def obj(pair,verbose=False):
  t,v=sorted(pair[:2]);r=pair[2]
  d,C=u.prepost(t,v,2)
  w=r*C[0]+(1-r)*C[1]
  slope=d[:,0]+u.g*w
  vals=np.c_[d[:,1:]+(u.g-2*u.m*u.aa)*w[:,None]+u.bill*slope[:,None],slope]
  mat=np.c_[-vals,np.ones(len(vals))]
  rhs=np.zeros(len(vals))
  if high:
   mat=np.vstack([mat,np.r_[-base,-1,0],np.r_[base,1,0]])
   rhs=np.r_[rhs,-7,11]
  sol=linprog([0,0,0,0,-1],A_ub=mat,b_ub=rhs,A_eq=[[1,1,1,0,0]],b_eq=[1],bounds=[(0,None)]*4+[(None,None)],method='highs')
  assert sol.success
  if verbose:print('high' if high else 'all','cap',p,'rows',len(d),'cuts and first mass',np.round([t,v,r],7),'weights',sol.x[:3].round(7),'T',round(base@sol.x[:3]+sol.x[3],7),'min',round(-sol.fun,10),flush=True)
  return sol.fun
 rv=differential_evolution(obj,[(.47,.58),(.56,.68),(.78,.999)],seed=96,maxiter=20,popsize=5,polish=False,tol=.001)
 obj(rv.x,True)
for high in (False,True):
 for p,t3 in [(.38885,8.2),(.38890,8.3),(.38895,8.6),(.389,8.6),(.38905,8.9),(.3891,8.9)]:run(p,t3,high)
