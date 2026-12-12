"""Upper tests for the integrated (9) without receivers + (17) comparison.
Generate with --make (HiGHS proposals), replay with no arguments."""
from directed import *
import sys,json
aa=[I(1)/j for j in (4,8,16)]
bill=[j*(1+2*a) for j,a in enumerate(aa,1)]
def chi(x):return h(I('.91')*x)/I('.91')-h(x)+x*I('.91').log()
def row(m,x,y,d,check=True):
 b=d/x;c=I(0) if d.l==m.l else (m-d)/y;o=1-b-c;k=1-c
 assert b.l>0 and c.l>=0 and o.l>0
 e=b*h(x)+c*h(y);f=(b*chi(x)+c*chi(y))/m
 if check:assert e.l>D('.295') and (e.l>D('.330') or f.u<D('.103')),(e,f)
 dead=o*(2-o);z=2*m/(2-o)
 S=dead*h(z);u=0
 F=[dead*h(z*a) for a in aa]
 for i,wi in [(x,b),(y,c)]:
  for j,wj in [(x,b),(y,c)]:
   p=i*j;t=i+j-2*p
   u+=wi*wj*h(p);S+=wi*wj*(h(p)+(1-p)*h(t/(1-p)))
   F=[v+wi*wj*h(p+a*t) for v,a in zip(F,aa)]
 O=2*m*(1-m)*I(2).log()-2*e+S
 D1=[u-e]+[v-e-O*h(a)/I(2).log() for v,a in zip(F,aa)]
 D0=[h(m*m)-h(m)]+[h(m*m+2*m*(1-m)*a)-h(m) for a in aa]
 return (D0,D1,(m,d*d/k+c*y*y,b*b/k*h(x*x)+c*h(y*y)-e),(m,b*x*x+c*y*y,b*h(x*x)+c*h(y*y)-e),b,x,c,y,e,f)
def tangent(t,m,y):
 z=t*m+(1-t)*y
 v=dh(z)*(m-y)-h(m)+h(y)
 return h(z)-t*h(m)-(1-t)*h(y)-v*t,v
def combine(t,A,B):return [t*a+(1-t)*b for a,b in zip(A,B)]
def at(t,line):return line[0]+t*line[1]
def rectangle(m,rows,box,high=False):
 g=2*m-1
 t0,t1=box[:2];t=I((t0+t1)/2)
 two=len(box)>2
 if two:
  u0,u1=box[2:];u=I((u0+u1)/2);alpha=I(t0)/u1
 pre=tangent(t,m,m*m)
 if high:
  base=[I(17),I('8.6'),I('4.57964')]
  lo=[x-1+2*m*a/g for x,a in zip(base,aa)]
  mix=[(high-base[2])/(x-base[2]) for x in base[:2]]
 def cols(d,w):
  # include W=0 to cover any smaller L at the same B.
  if high:
   def part(w):
    out=[u+c*d[0]+(g*(1+c)-2*m*a)*w for u,c,a in zip(d[1:],lo,aa)]
    return [7*(d[0]+g*w),*out[:2],out[2]+(high-base[2])*(d[0]+g*w)]+[z*u+(1-z)*out[2] for z,u in zip(mix,out[:2])]
   return part(w)+part(I(0))
  v=[7*d[0]]+[u+c*d[0] for u,c in zip(d[1:],bill)]
  return v+[7*(d[0]+g*w)]+[u+c*d[0]+(g*(1+c)-2*m*a)*w for u,c,a in zip(d[1:],bill,aa)]
 for rank in ([0,1,2] if two else [0,2]):
  for D0,D1,A,Y,b,x,c,y,e,f in rows:
   if rank==2:
    if c.u>0:continue
    low=tangent(t,x,x*x)
    if two:upperline=tangent(u,x,x*x)
   elif rank==0:
    low=tangent(t,*A[:2])
    if two:
     post=combine(alpha,tangent(u,*Y[:2]),[b*z+c*w for z,w in zip(tangent(u,x,x*x),tangent(u,y,y*y))])
   else:upperline=tangent(u,*A[:2])
   vec=[]
   for l in map(I,[t0,t1]):
    for r in (list(map(I,[u0,u1])) if two else [l]):
     d=combine(r if rank else l,D0,D1)
     if rank==2:
      d=D1
      wl=b*at(l,low)+(1-l)*Y[2]
      if two:wh=b*at(r,upperline)+(1-r)*Y[2]
     elif rank:
      wl=at(l,pre)+(r-l)*D0[0]+(1-r)*D1[0]
      wh=at(r,upperline)+(1-r)*A[2]
     else:
      wl=at(l,low)+(1-l)*A[2]
      if two:wh=at(r,post)+(1-r)*Y[2]
     vec.extend(cols(d,wl))
     if two:vec.extend(cols(d,wh))
   yield [z.u for z in vec]
def check(two,build,high=False):
 if high:
  pp,Q,a0,a1={7:('.38900','.664','.3397312986','.3567197937'),
              6:('.38905','.668','.3397034973','.3566906022'),
              5:('.38910','.676','.3396756961','.3566614108')}[high]
  p=D(pp);pars=[(q,q,None) for q in [Q,'.70','.704','.8554']]+[('.78','.92',a0),('.79','.92',a1)]
 elif two:
  p=D('.38914');pars=[(q,q,None) for q in ['.664','.70','.704','.8554']]+[('.78','.92','.3396534551'),('.79','.92','.3566380576')]
 else:
  p=D('.38895');pars=[('.664','.664',None),('.70','.70',None),('.8554','.8554',None),('.78','.92','.3397590998')]
 m=I(1-p);rows=[row(m,I(x),I(y),I(d) if d else m) for x,y,d in pars]
 for p0,r in zip(pars,rows):print(p,p0,'e,psi',r[-2:])
 count=0;maximum=-1
 def walk(box,tree=None):
  nonlocal count,maximum
  if two and box[0]>box[3]:
   assert tree is None
   return None
  if build or isinstance(tree,list):
   mat=list(rectangle(m,rows,box,high))
   if build:
    from scipy.optimize import linprog
    import numpy as np
    k=len(mat)
    a=np.array(mat,float).T
    sol=linprog(np.r_[np.zeros(k),1.],A_ub=np.c_[a,-np.ones(len(a))],b_ub=np.zeros(len(a)),A_eq=[np.r_[np.ones(k),0]],b_eq=[1.],bounds=[(0,None)]*k+[(None,None)],method="highs",options={"primal_feasibility_tolerance":1e-9,"dual_feasibility_tolerance":1e-9})
    assert sol.success
    if sol.fun< -1e-8:tree=[max(0,round(x*1e12)) for x in sol.x[:-1]]
    elif max(box[i+1]-box[i] for i in range(0,len(box),2))<D('1e-6'):raise ValueError((box,sol.fun))
   if isinstance(tree,list):
    assert len(mat)==len(tree) and all(type(w)==int and w>=0 for w in tree) and sum(tree)>0
    # At cut zero the trace is empty. Only permit a lower jump
    # there if the proposed trace was constant.
    if box[0]==0:assert not any(tree[i] for i,rr in enumerate(rows) if rr[6].u>0)
    # exact Decimal upper endpoints, then integer weights with directed rounding
    upper=max((sum(I(w)*v for w,v in zip(tree,vs) if w)/sum(tree)).u for vs in zip(*mat))
    assert upper<0
    count+=1;maximum=max(maximum,upper)
    return tree
  if not build:assert set(tree)=={'l','r'}
  i=2 if two and box[3]-box[2]>box[1]-box[0] else 0
  mid=(box[i]+box[i+1])/2
  ans={}
  for k,j in [('l',1),('r',0)]:
   sub=box.copy();sub[i+j]=mid
   ans[k]=walk(sub,None if build else tree[k])
  return ans
 f='high%d.json'%high if high else 'cap%d.json'%(1+two)
 result=walk([D(0),D(1)]*(1+two),None if build else json.load(open(f)))
 if build:json.dump(result,open(f,'w'))
 print('comparison upper',p,'high',high,'cuts',1+two,'cells',count,'max',maximum,flush=True)
if __name__=='__main__':
 if '--high' not in sys.argv:
  for two in [False,True]:check(two,'--make' in sys.argv)
 for level in (7,6,5):check(True,'--make' in sys.argv,level)
