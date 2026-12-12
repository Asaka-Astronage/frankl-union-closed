"""Propose a distribution of one-jump martingale paths against every cut."""
from sweep import *
def dual(P,mode):
 m=1-float(P);g=2*m-1;a=2.**(-np.arange(2,13))
 t=np.linspace(0,1,1001)
 R=h(m*t+(1-t)*m*m)-t*h(m)-(1-t)*h(m*m)
 floors=np.arange(1,12)*(1+2*a)+1-2*m*a/g
 q0=np.array([m,.65,.667,.675,.685,.695,.71,.74,.8,.83,.852,.8551])
 b,f=row(m,q0,a[:,None],True);E=(floors-1+2*m*a/g)[:,None]*b+f
 eq=[];W=[];labs=[]
 for i,q in enumerate(q0):
  for x in np.arange(500,901,5) if i else [1000]:
   z=x/1000
   post=z/np.maximum(t,.0001)*(R+(1-t)*b[i])+(1-z/np.maximum(t,.0001))*(1-t)*m*(1-q)*np.log(q/(1-q))
   if mode=="tangent":post=R+(1-t)*(b[i]+m*(q-m)*(h(q*q)/(q*q)-np.log((1/m**2-1)/(1/(m*t+m*m*(1-t))-1))))
   if mode=="chain":post=h(m*t+(1-t)*m*q)-t*h(m)-(1-t)*h(m*q)+(1-t)*(m/q*h(q*q)-m/q*h(q))
   W.append(np.where(t<z,R+(1-z)*b[i]+(z-t)*b[0],post))
   eq.append(np.r_[z*E[:,0]+(1-z)*E[:,i],z*b[0]+(1-z)*b[i]])
   labs.append((q,x))
 A=np.block([[np.array(W).T,-np.ones((len(t),1)),np.zeros((len(t),1))],[np.array(eq).T,np.r_[g*floors,g][:,None],np.r_[-np.ones(len(floors)),0][:,None]]])
 opt=linprog(np.r_[np.zeros(len(W)+1),1],A_ub=A,b_ub=np.r_[np.zeros(len(A)-1),-2e-5],A_eq=[np.r_[np.ones(len(W)),0,0]],b_eq=[1],bounds=[(0,None)]*len(W)+[(None,None)]*2,options={'threads':1})
 rows=[(*labs[i],x) for i,x in enumerate(opt.x[:-2]) if x>1e-8]
 print(mode,P,opt.fun,'count',len(rows),'W',opt.x[-2])
 return rows
if __name__=='__main__':
 import json
 for mode,p in [('disclosed','.38916'),('chain','.38930')]:
  rows=dual(p,mode)
  with open(mode+'.json','w') as f:
   json.dump([[str(round(float(q),8)),int(x),round(w*1e13)] for q,x,w in rows],f)
