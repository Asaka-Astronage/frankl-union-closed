"""Noncertifying, deterministic adversarial minimizations. No solver is trusted."""
import numpy as np
from scipy.optimize import differential_evolution
from numerical import h,chi,log2
from params import s,theta,B,L,a,A
s,t,B,L,a,A=[float(q.l) for q in [s,theta,B,L,a,A]]
def read(m,x,p):
 # all pairs touching zero pooled, positive pairs known
 z=1-p.sum();d=z*(2-z);u=2*m/(2-z)
 w=x[:,None]*x;v=x[:,None]+x-2*w
 S=h(w)+(1-w)*h(np.clip(v/(1-w),0,1))
 e=p@h(x)
 D=B*(p@h(w)@p-e)+p@h(w+a*v)@p+d*h(a*u)-e-A*(2*m*(1-m)*log2-2*e+p@S@p+d*h(u))
 return D,e
def rank(m,y,t):return h(t*m+(1-t)*y)-t*h(m)-(1-t)*h(y)
def evaluate(z,n,cut,bands=0,grad=False,detail=False):
 # n positive atoms or n bands, trace hides zero versus the first
 # atom/band. Later groups reveal their band. Vary the marginal too.
 m=z[0];x=np.sort(z[1:n+1]);w=np.r_[z[n+1:2*n],1]
 p=m*w/(w@x)
 if p.sum()>1:return 5*(p.sum()-1)+.1
 if bands:
  X=(x[:,None]+z[-n:,None]*nodes).reshape(-1)
  if X.max()>.999999 or X.min()<.000001:return 1
  P=(p[:,None]*weights).reshape(-1)
 else:X=x;P=p
 D,e=read(m,X,P);f=(P@chi(X))/m
 if e<cut or (cut==.295 and f>.103):return .1+max(cut-e,0)+max(f-.103,0)
 q=p.copy();q[0]+=1-p.sum()
 l=p*x/q
 y=q@l**2
 U=0
 for xx,pp,kk in zip(np.split(X,n),np.split(P,n),q):
  U+=pp@h(xx[:,None]*xx)@pp/kk
 D0=B*(h(m*m)-h(m))+h(m*m+2*a*m*(1-m))-h(m)
 J=rank(m,y,t)
 total=t*D0+(1-t)*D+L*(J+(1-t)*(U-e))
 if grad:
  # rank .28 reveals membership in last group, then trace
  # reveals all group labels, fine labels disclosed at .61.
  r=q[-1];j=l[-1]
  v=(m-r*j)/(1-r)
  early=read(m,np.array([v,j]),np.array([1-r,r]))[0]
  part=rank(v,(y-r*j*j)/(1-r),t)*(1-r)+r*rank(j,j*j,t)
  mid,em=read(m,l,q)
  total+=(t-.28)*(early-D0+L*(part-J)/t)+(.61-t)*(mid-D+L*(q@h(l*l)-em-U+e))
 if detail:
  print(n+1,'gradual' if grad else 'jump','bands' if bands else 'atomic',cut,'score %.10f'%total,'m,e,psi',np.round([m,e,f],8),'x,p',np.round(x,7),np.round(p,7),'width',z[-n:] if bands else '-',flush=True)
  assert total>.0000254
 return total
nodes,weights=np.polynomial.legendre.leggauss(24);weights/=2
for n,bands,grad in [(1,0,0),(2,0,0),(3,0,0),(3,0,1),(2,1,0)]:
 for cut in [.295,.330]:
  box=[(s,.72)]+[(.38,.993)]*n+[(.0001,9)]*(n-1)+[(.002,.06)]*(bands*n)
  f=lambda z:evaluate(z,n,cut,bands,grad)
  result=differential_evolution(f,box,seed=172+n,maxiter=80,popsize=8,tol=1.e-5,polish=False)
  assert result.fun<.1
  evaluate(result.x,n,cut,bands,grad,True)
