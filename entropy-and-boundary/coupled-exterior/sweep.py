"""Search only. Common prices, m=s. Separation by disclosure pattern.
Finite Q grids, continuous uniform band in the constant last-block regime."""
import numpy as np
from scipy.optimize import linprog,differential_evolution,minimize,OptimizeWarning,brentq
import warnings
warnings.filterwarnings('ignore',category=OptimizeWarning)
from explore import h,row
from anchors import anchors,threes,twos
np.set_printoptions(precision=9,suppress=True)
class Game:
 def __init__(self,P,n=601):
  p=float(P);s=1-p;g=1-2*p
  a=2.**(-np.arange(2,13))
  f=.218*a*(1-g)/g/(g-.218)
  f[2]=float(dict(anchors)[P])
  f[1]=float(dict(threes)[P])
  if p==.39:f[0]=6
  if P in dict(twos):f[0]=float(dict(twos)[P])
  bill=np.arange(1,12)*(1+2*a)+np.r_[1.750972,4.5,.54,np.zeros(8)]
  floors=np.maximum(f,bill+1-2*s*a/g)
  q=np.linspace(s,brentq(lambda q:s*h(q)/q-.295,s,.99),n)
  b,F=row(s,q,a[:,None],True)
  self.q=q;self.s=s;self.g=g;self.a=a;self.floors=floors
  self.pr=np.c_[np.eye(len(a)),floors]
  self.d=np.vstack([F+b*(2*s*a/g-1)[:,None],b])
  self.b=b;self.c=s*(1-q)*np.log(q/(1-q))
  self.L=np.r_[np.zeros(len(a)),g]
 def tables(self,X,weights,need=False):
  # X = ordered cut positions, weights = w2,...,w12,T
  m=self.s;J=h(m*m+X*(m-m*m))-X*h(m)-(1-X)*h(m*m)
  L=self.L@weights; D=weights@self.d; l=D+L*self.b
  C=D[None,:]+L*(1-X[:,None])*self.c
  H=D[0]+L*(J+(1-X)*self.b[0])
  benefit=l[0]-min(l)
  U=H-(1-X)*benefit
  if not need:return H,U,C.min(axis=1)
  Hm=self.d[:,0][None,:]+(J+(1-X)*self.b[0])[:,None]*self.L
  i=l.argmin()
  Um=Hm+(1-X)[:,None]*(self.d[:,i]-self.d[:,0]+(self.b[i]-self.b[0])*self.L)
  idx=C.argmin(axis=1)
  Cm=self.d[:,idx].T+((1-X)*self.c[idx])[:,None]*self.L
  return Hm,Um,Cm
 def payoff(self,X,R,w,cont,need=False):
  if cont:
   t,b=X;d=b-t
   # uniform cut on [t,b]. Quadrature only on smooth rank
   H,U,C=self.tables(np.array([b]),w)
   G=(H-U)/(1-b)
   # sufficient to force terminal hidden interval
   if C[0] < max(self.tables(np.linspace(t,b,21),w)[0])+G[0]*(1-t)+.0002:
    if not need:return -1.
    raise ValueError('terminal test')
   mids=t+d*(nodes+1)/2
   H1=self.tables(mids,w,need)[0]
   hb=quad@H1
   H2,U2,_=self.tables(np.array([b]),w,need)
   return hb-(H2[0]-U2[0])/(1-b)*(1-b*np.log1p(d)/d)
  n=len(X);H,U,C=self.tables(X,w,need)
  if need:R=R[:,None]
  pre=lambda Z:np.cumsum(Z*R,axis=0)
  # first i homogeneous, hidden from i through j-1 then copied
  base=pre(C)[-1]
  zero=0*base
  P=[zero,*pre(H-U)];Q=[zero,*pre(U-C)]
  pats=[(0 if i==j else X[j-1]-X[i],base+P[i]+Q[j]) for j in range(n+1) for i in range(j+1)]
  pats.sort(key=lambda x:x[0])
  ans=zero;cost=np.inf
  for i,(width,v) in enumerate(pats):
   z=v@w if need else v
   if z<cost:cost=z;low=v
   ans=ans+low*(1/(1+width)-(1/(1+pats[i+1][0]) if i+1<len(pats) else 0))
  return ans
 def lp(self,X,R,cont,start):
  w=start;cuts=[]
  for it in range(60):
   d=self.payoff(X,R,w,cont,True)
   if cuts and d@w>=res.x[-1]-1e-9:break
   cuts.append(d)
   eq=np.r_[np.ones(len(self.a)),0,0]
   res=linprog(-np.r_[np.zeros(len(w)),1],A_ub=[np.r_[self.floors,-1,0]]+[np.r_[-v,1] for v in cuts],b_ub=np.zeros(1+len(cuts)),A_eq=[eq],b_eq=[1],bounds=[(0,None)]*len(self.a)+[(0,30),(None,None)],options={'threads':1,'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
   assert res.success
   cand=res.x[:-1]
   if cont and self.payoff(X,R,cand,True)<-.5:
    # constrain to the tested terminal branch via extra linear cuts
    HH=self.tables(np.linspace(X[0],X[1],21),cand,True)[0]
    H,U,C=self.tables(X[-1:],cand,True)
    guard=C[0]-HH[1:]-((H-U)[0]/(1-X[1]))*(1-X[0])-.0003*eq[:-1]
    # diagnostic fallback. Avoid treating a change of branch as a solution.
    return w
   w=cand
  return w
 def search(self,n,seed):
  cont=n==0
  def unpack(y):
   if cont:return np.array([y[0],y[0]+y[1]]),None
   X=np.r_[y[0],y[0]+np.cumsum(y[1:n])]
   R=np.r_[1-sum(y[n:]),y[n:]]
   return X,R
  bounds=[(.46,.58)]+([(.0001,.12)] if cont else [(.00005,.10)]*(n-1)+[(.0001,.49)]*(n-1))
  best=(-1,None)
  for k in [2,1,0] if self.s==.61 else [2,1]:
   w=self.pr[k].copy()
   def objective(y):
    X,R=unpack(y)
    if X[-1]>.73:return 1
    return -self.payoff(X,R,w,cont)
   for step in range(2):
    opt=differential_evolution(objective,bounds,seed=seed+step,popsize=6,maxiter=32,tol=1e-5,polish=False)
    sol=minimize(objective,opt.x,bounds=bounds,method='Nelder-Mead',options={'maxiter':300,'xatol':1e-7,'fatol':1e-11})
    y=sol.x if sol.fun<opt.fun else opt.x
    X,R=unpack(y)
    if objective(y)>.5:break
    w1=self.lp(X,R,cont,w.copy())
    if self.payoff(X,R,w1,cont)>self.payoff(X,R,w,cont):w=w1
    v=self.payoff(X,R,w,cont)
    if v>best[0]:best=(v,(X,R,w))
    if step or np.max(abs(w-self.pr[k]))<1e-8:break
  return best
nodes,quad=np.polynomial.legendre.leggauss(10);quad/=2
def run():
 for j,(P,T) in enumerate(threes):
  game=Game(P,401);fine=Game(P,12001)
  s=game.s;g=game.g
  q=brentq(lambda q:s*h(q)/q-.295,s,.99)
  # only unmarked zero/live diagnostic
  grid=np.linspace(q,.999999,5001);G=h(grid*grid);D=2*grid*h(grid)-G
  rat=((1-g)*D/g-2*(1-grid)*h(grid))/(g*G-D)
  print('cap',P,'unmarked scan T/a, q',max(rat),grid[rat.argmax()],'rays',game.floors,flush=True)
  for n in [2,3,0]:
   val,(x,r,w)=game.search(n,71+j)
   v=fine.payoff(x,r,w,n==0)
   prices=[w[-1],w[-1]-1+2*s*(w[:-1]@game.a)/g,g*w[-1]]
   print(n,'value %.11f'%v,'TBL',np.array(prices),'weights',[(i+2,round(float(a),8)) for i,a in enumerate(w[:-1]) if a>1e-8],'cuts',x,'mass',r,flush=True)
if __name__=='__main__':run()
