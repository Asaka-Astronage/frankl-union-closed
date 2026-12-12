"""Untrusted dual proposals. No solver output is trusted by the verifier."""
from search import *
import params as c
from pathlib import Path
def num(t):return float(t.l)
def dec(x):return '%.14f'%x
def savegrid():
 setup(num(c.p),num(c.T),0,0,num(c.theta))
 g.hinge=num(c.hinge);g.rho=num(c.rho)
 grid=np.sin(np.arange(1,801)*np.pi/1600)**2
 grid=np.unique(np.r_[grid,.09,1-grid[:15][::-1]/2,grid[:15]/2,1.])
 grid=np.round(grid,13)
 u.prep(len(grid),[.57,.605,.68,.78],grid)
 u.projection([(.72,.942),(.5,1),(.18,.88)])
 init(0,1)
 data={'x':list(map(dec,grid)),'axes':[list(map(dec,row)) for row in u.F],'kernel':[]}
 print('grid',len(grid),flush=True)
 for (l,p0,diag,d),cf in zip(u.matrices,u.cf):
  rem=d-sum(a*(f[:,None]-f)**2 for a,f in zip(cf,u.F))
  loss=np.maximum(0,-rem.min(axis=0))/2
  data['kernel'].append([dec(l),dec(p0-1.e-12),list(map(dec,cf)),list(map(dec,diag-loss-7e-6))])
 Path('grid.json').write_text(json.dumps(data))
def cover(early,ft,goal):
 init(early)
 s=z.s;m=s;L=z.L;theta=z.theta;r=z.r
 F=u.F
 d=num(c.eps)
 cons0=[s*u.R-1,(.295 if ft else .330)-d-s*u.A0]+([chi(u.x)/u.x-num(c.feature)-d/s] if ft else [])
 vals0=np.array(u.costs)-7.1e-6*m*m-(z.B+1-2*z.A+(g.rho if early else L))*d
 cms={};stats=[0,0,100]
 def add(y,t):
  pair=(dec(y),dec(t))
  if pair not in cms:cms[pair]=common(float(pair[0]),float(pair[1]))
 for y,t in u.menu:add(y,t)
 def solve(box):
  cons=cons0.copy()
  for f,(a,b) in zip(F,box):cons.extend([a-f,f-b])
  k=len(cons)
  vals=[v+s*s*sum(c*(f-lo)*(f-hi) for c,f,(lo,hi) in zip(cf,F,box)) for v,cf in zip(vals0,u.cf)]
  for it in range(4):
   nt=1 if early else 2
   size=k+len(vals)+len(cms)
   T=np.zeros((size,nt))
   T[k:k+len(vals),0]=-1
   if not early:T[k+len(vals):,1]=-1
   lim=np.array([20,1.5]+([10] if ft else [])+[20]*6)
   res=linprog(np.r_[np.zeros(len(u.x)),np.ones(nt),lim],A_ub=np.c_[np.vstack([cons,vals+list(cms.values())]),T,-np.eye(size,k)],b_ub=np.zeros(size),A_eq=np.r_[np.ones(len(u.x)),np.zeros(nt+k)][None,:],b_eq=[1],bounds=[(0,None)]*len(u.x)+[(None,None)]*nt+[(0,None)]*k,method='highs',options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
   assert res.success,res
   w=res.x[:len(u.x)];f=w>1.e-9
   weights=-res.ineqlin.marginals
   avg=F@w;gap=s*s*(avg-box[:,0])*(box[:,1]-avg)
   if early or res.fun>goal or it==3 or (res.fun+gap.sum()>.001 and gap.sum()>.001):break
   mu=weights[k+len(vals):]
   pt=np.array(list(cms)[mu.argmax()],float)
   rv=minimize(lambda v:-common(*v)[f]@w[f],pt,bounds=[(m*m,m),(.2,.695)],method='Nelder-Mead',options={'xatol':1e-7})
   if -rv.fun-res.x[len(u.x)+1]<1e-8:break
   add(*rv.x)
  def scale(w):
   return [max(0,round(float(v)*1e12)) for v in w]
  pair=[[y,t,h] for (y,t),h in zip(cms,scale(weights[k+len(vals):])) if h]
  record=[scale(weights[:k]),scale(weights[k:k+len(vals)]),pair]
  return res.fun,gap,record,w
 def dfs(box):
  stats[0]+=1
  v,gap,row,w=solve(box)
  if v>goal:
   stats[1]+=1;stats[2]=min(stats[2],v)
   return row
  if max(gap)<1e-8 or stats[0]>2000:
   f=w>1e-5
   print('weak point',box,v,gap,u.x[f],w[f],row,flush=True)
   raise ValueError('not enough slack')
  k=int(np.argmax(gap));a,b=box[k];mid=(a+b)/2
  b0=box.copy();b0[k,1]=mid
  b1=box.copy();b1[k,0]=mid
  return [k,dfs(b0),dfs(b1)]
 box=np.array([[-1.3,1.9],[-.4,.6],[-1.5,.3]])
 assert np.all(F.min(axis=1)>box[:,0]) and np.all(F.max(axis=1)<box[:,1])
 tree=dfs(box)
 Path('tree%d%d.json'%(early,ft)).write_text(json.dumps(tree))
 print('early',early,'feature',ft,'nodes, leaves, weakest',stats,flush=True)
if __name__=='__main__':
 savegrid()
 for ear in [1,0]:
  for ft in [0,1]:cover(ear,ft,-.000275 if ear else .000357)
