import grid as g
from grid import *
def prep(n,levels,X=None):
 global x,A0,R,base,m,F,matrices
 g.prepare(n,[levels[-1]],X)
 m=z.s;x=g.x;A0=g.A0;R=g.R
 pp=x[:,None]*x
 grid=np.sin(np.arange(15001)*(np.pi/30000))**2
 matrices=[]
 for l in levels:
  p0=phi(0.,l);gg=(phi(grid[1:],l)-p0)/grid[1:]
  mat=z.M*(1-np.log(pp)-D(pp))+np.interp(pp,grid[1:],gg)
  diag=mat.diagonal().copy()
  d=2*mat-diag-diag[:,None]
  matrices.append((l,p0,diag,d))
 base=z.read(z.s,z.s,0)[0]
def projection(pivots,idx=-1):
 global F
 d=matrices[idx][-1].copy();axes=[]
 for u,v in pivots:
  i,j=[abs(x-a).argmin() for a in [u,v]]
  assert d[i,j]>0
  Z=(d[i]-d[j])/(2*np.sqrt(d[i,j]))
  Z-=np.interp(.65,x,Z)
  d=d-(Z[:,None]-Z)**2
  axes.append(Z)
 F=np.array(axes)
def makecost(early,debug=0,coefs=None):
 global costs,cf,menu,cons,pts
 costs=[];cf=[];menu=[]
 for l,p0,diag,d in matrices:
  if coefs is None:
   coef=np.ones(len(F))
  else:coef=np.array(coefs[l])
  rem=d-sum(c*(f[:,None]-f)**2 for c,f in zip(coef,F))
  loss=np.maximum(0,-rem.min(axis=0))/2
  cost=p0+2*m*(1-m)*(l-z.A*log2)+m*m*(diag-loss)-(z.B+1-2*z.A+(0 if early else z.L))*m*A0
  if early:cost+=g.rho*(h(m)-m*A0)+.09*g.hinge-g.hinge*m*np.minimum(1,.09*R)-base
  else:cost+=z.theta/z.r*base
  costs.append(cost);cf.append(coef)
  if debug:print(l,'loss',np.interp([.05,.3,.45,.611,.65,.68,.74,.8,.85,.9,.94,1],x,loss).round(6))
 if not early:
  for y,t in [(m*m,t) for t in np.arange(.56,.707,.005)]+[(y,t) for y in [.40,.43,.46,.49,.52,.55] for t in [.36,.4,.44,.48,.52]]:
   menu.append((y,t))
