import warnings
from scipy.optimize import OptimizeWarning
warnings.filterwarnings('ignore',category=OptimizeWarning)
from explore import *
from scipy.optimize import linprog
from types import SimpleNamespace
def setup(p=.389105,T=4.57964,a=.0625,cut=.295,M=1,U=.9,step=1000,menus=None,jret=4):
 s=1-p;g=2*s-1;L=T*g;sig=a*(1-g)/g
 if menus is None:menus=[(.005,4,.68),(.01,2,.62),(.02,2,.61),(.04,1,.523)]
 if jret==3:menus=[(.005,4,.68),(.01,2,.615),(.02,2,.61),(.04,1,.51)]
 if jret==2:menus=[(.005,8,.445),(.01,4,.416),(.02,2,.37),(.04,1,.309)]
 edge=[.50,.55,.59,.62,.66,.69,.708]
 fine=step!=-1
 if not fine:step=1000
 X=np.unique(np.r_[np.linspace(0,1,step+1),np.linspace(.97,1,800 if fine else 0),np.linspace(.999,1,300 if fine else 0),np.geomspace(1e-8,.1,140 if fine else 50),1-np.geomspace(1e-8,.1,140 if fine else 50),np.array(edge)-1e-10, U,U+1e-10,.02,.02+1e-10,[e+1e-10 for e,_,_ in menus]])
 hh=h(X);gg=np.sqrt(h(X*X));F=np.sqrt(np.maximum(0,2*X*hh-h(X*X)))
 J=np.sqrt((1-X)*hh)*np.array([0,.2,.32,.43,.5,.75,.9,1])[np.searchsorted(edge,X,side='right')]
 Q=X*((X>.02)&(X<=U))
 load=2*(T+sig+a)*.09
 def d(x,y):return x*h(y)+y*h(x)-h(x*y)
 P1,P2=.94,.76
 norm=np.sqrt(2-2*d(P1,P2)/np.sqrt(d(P1,P1)*d(P2,P2)))
 Z=(d(X,P1)/np.sqrt(d(P1,P1))-d(X,P2)/np.sqrt(d(P2,P2)))/norm+.055*F
 R=np.divide(Z*Z,F,out=np.zeros_like(F),where=F>0)
 return SimpleNamespace(**locals())
def solve(o,f0,f1,q0=0,q1=1,dbg=False,goal=1e-5,iters=8,z0=None,z1=None):
 X,L,T,a,s,load,F,hh,gg,J,Q,sig,M,cut,menus=[getattr(o,k) for k in 'X L T a s load F hh gg J Q sig M cut menus'.split()]
 D=F*(f0+f1)-f0*f1
 if z0!=None:D=D-f0*o.R+(z0+z1)*o.Z-z0*z1
 obj=load*(X-s)-(T+sig)*D
 A=[-X,X,-hh,hh,-F,F,-Q,Q]; b=[-s,M,-.09,cut,-f0,f1,-q0,q1]
 if z0!=None:A+=[-o.Z,o.Z]; b+=[-z0,z1]
 lo=[]; ids=[]
 for i in range(iters):
  mat=np.array([np.r_[r,0.,0.,0.] for r in A]+[]+lo)
  k=len(A)
  res=linprog(np.r_[obj,L,a,1.,np.ones(k)*15],A_ub=np.c_[mat,-np.eye(len(mat),k)],b_ub=b+[0.]*(len(lo)),A_eq=np.r_[np.ones_like(X),np.zeros(3+k)][None,:],b_eq=[1.],method='highs',options={'threads':1,'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
  if not res.success:
   if res.status==2:
    return np.inf,None
   raise ValueError(res.message)
  res.x=res.x[:-k]
  w=res.x[:-3];G=gg@w;j=J@w
  v=np.cumsum(gg*w);u=np.cumsum(X*w)
  profit=(G-v)**2+v*v/(1-X@w+u)
  if res.fun>goal or i==iters-1:break
  for l in np.unique(np.r_[profit.argmax(),np.searchsorted(X,[.65,.75,.8,.85,.89,.92,.94,.96,.98,.99,.995,.999,1])]):
   t=(X[l]+X[l+1])/2 if l<len(X)-1 else 1.01;d=v[l]/max(1e-8,1-X@w+u[l]);r=G-v[l]
   lo.append(np.r_[np.where(X>t,2*r*gg+d*d*X,2*d*gg)-r*r-d*d,-1,0,0]);ids.append(('g',t,r,d))
  lo.append(np.r_[4*j*J-2*j*j,0,-1,0]);ids.append(('j',j))
  for idx,(eps,n,b0) in enumerate(menus):
   left=max(0,q0-(eps if eps>.02 else 0)); right=min(M,q1+(.02 if eps<.02 else 0))
   arity=o.jret;k=b0*left**arity/(1-s*s)**(arity-1)
   dn=sum(2/(2*h0-1) for h0 in range(1,n+1))
   S=X<=eps;r=(1-X)@ (w*S)
   lo.append(np.r_[k*(arity*r**(arity-1)*(1-X)*S-(arity-1)*r**arity)-dn/(2**(arity-1))*right*X*S,0,0,-1]);ids.append(('m',idx,r))
 if dbg:print(round(f0,5),q0,q1,round(res.fun,8),i, 'Z',round(w@o.Z,5),'F Q',round(F@w,5),round(Q@w,4),'G J Mark',res.x[-3:].round(6),'active',list(zip(X[w>1e-5].round(5).tolist(),w[w>1e-5].round(4).tolist())))
 return res.fun,(res,ids)
def build(p,T,path,jret=4):
 import json
 o=setup(p=p,T=T,a=2.**(-jret),jret=jret)
 coarse=setup(p=p,T=T,a=2.**(-jret),jret=jret,step=-1)
 count=0
 def box(fl,fr,ql,qr,zl=None,zr=None):
  nonlocal count
  count+=1
  v,pro=solve(o if ((jret==4 and p>=.3895) or (fl<.225 and (jret==3 or p not in (.389105,.389112)))) else coarse,fl,fr,ql,qr,z0=zl,z1=zr,goal=.000045,iters=6)
  if v>.00003:
   res,ids=pro
   lm=-res.ineqlin.marginals
   n=8+2*(zl!=None)
   floor=lambda x: int(max(0,x-1e-10)*1e12)
   digits=lambda x:round(x*1e12)
   if count%25==0:print(count,fl,fr,ql,qr,zl,zr,v,flush=True)
   return [[floor(x) for x in lm[:n]],[[key[0],*[digits(x) for x in key[1:]],floor(w)] for w,key in zip(lm[n:],ids) if w>1e-9]]
  choices=[(fr-fl)*1.4,(qr-ql)*.07,(zr-zl if zl!=None else 0)]
  if zl==None and fr-fl<.055:
   return ['Z',box(fl,fr,ql,qr,-2,2)]
  if max(choices)<.0005:
   solve(o,fl,fr,ql,qr,True,z0=zl,z1=zr)
   raise ValueError((fl,fr,ql,qr,zl,zr,v))
  k=int(np.argmax(choices))
  ls=[fl,fr,ql,qr,zl,zr];m=(ls[2*k]+ls[2*k+1])/2
  # split z at zero then isolate central strip
  if k==2 and max(abs(zl),abs(zr))>.05:
   m=0 if zl<0<zr else (max(zl,-.1) if zr==0 and zl<-.1 else min(zr,.1) if zl==0 and zr>.1 else m)
  return [k,format(m,'.15g'),box(*[m if i==2*k+1 else a0 for i,a0 in enumerate(ls)]),box(*[m if i==2*k else a0 for i,a0 in enumerate(ls)])]
 tree=box(0,1,0,1)
 with open(path,'w') as f:json.dump(tree,f)
 print('search nodes',count)
# Grid masters use these independently verified anchors
from anchors import anchors,threes,twos
if __name__=='__main__':
 import sys
 for j,menu in [(4,anchors),(3,threes),(2,twos)]:
  for p,T in menu:
   if len(sys.argv)>1 and str(j)+p not in sys.argv[1:]:continue
   print('CASE',p,T,j,flush=True)
   build(float(p),float(T),{4:'planes',3:'tri',2:'pair'}[j]+p+'.json',j)
