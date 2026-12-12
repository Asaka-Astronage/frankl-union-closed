"""Uniform lower bounds on the three integrated segments of every zero/live
martingale chain, arbitrary coarse counts and nonnegative receiving charges."""
from directed import *
from exterior import s,B,L,a
t,u,r=I('.537515'),I('.603835'),I('.96129')
A=h(a)/I(2).log()
class V:
 def __init__(self,x,m=0,q=0):self.x,self.m,self.q=iv(x),iv(m),iv(q)
 def __neg__(v):return V(-v.x,-v.m,-v.q)
 def __add__(v,w):
  w=var(w);return V(v.x+w.x,v.m+w.m,v.q+w.q)
 __radd__=__add__
 def __sub__(v,w):return v+-var(w)
 def __rsub__(v,w):return -v+w
 def __mul__(v,w):
  w=var(w);return V(v.x*w.x,v.x*w.m+v.m*w.x,v.x*w.q+v.q*w.x)
 __rmul__=__mul__
 def inv(v):
  b=v.x.inv();return V(b,-v.m*b*b,-v.q*b*b)
 def __truediv__(v,w):return v*var(w).inv()
def var(w):return w if isinstance(w,V) else V(w)
def ent(v):
 s1=dh(v.x)
 return V(h(v.x),s1*v.m,s1*v.q)
def scores(m,q):
 z=m/q;v=z*z;ee=z*ent(q);U=v*ent(q*q)
 y=2*m*q/(m+q)
 O=-2*ee+2*m*(1-m)*I(2).log()+U+v*(1-q*q)*ent(2*q/(1+q))+(1-v)*ent(y)
 f=v*ent(q*q+2*q*(1-q)*a)+(1-v)*ent(y*a)-ee-O*A
 d=(U-ee)*B+f;F=d+(U-ee)*L
 def rank(t):return ent(m*t+m*m*(1-t))-ent(m)*t-ent(m*m)*(1-t)
 R=(rank(t)*r+rank(u)*(1-r))*L
 return [d*t+(q-m)*r*D('.07')+R,(F*r+d*(1-r))*(u-t)+(q-m)*(1-r)*D('.05'),F*(1-u)]
def verify():
 top=D('.914')
 assert h(I(top)).u<D('.295')
 # coarse-label merging
 p=s*s
 reserve=(B-A)*(2*h(p/2)-h(p))
 charge=A*((1+I(top))/(1-I(top))).log()
 assert reserve.l>charge.u
 assert (A*(1-p)*(-((1-a/A)*(1-I(top))).log())).u<reserve.l
 print('coarse merge credit, worst charge',reserve.l,charge.u)
 cmin=[1,1]
 for i in range(2000):
  m=I(s.l+(top-s.l)*i/2000,s.l+(top-s.l)*(i+1)/2000)
  lo,hi=D('.84'),top
  for _ in range(13):
   q=I((lo+hi)/2)
   if (m*h(q)/q).u<D('.295'):hi=q.l
   else:lo=q.l
  for j,z in enumerate([t,u]):
   k=dh(m*m)-dh(z*m+(1-z)*m*m)
   cmin[j]=min(cmin[j],(L*(1-z)*m*(h(I(hi)**2)/I(hi)**2-k)).l)
 print('trace credits',cmin)
 assert cmin[0]>D('.07') and cmin[1]>D('.05')
 goals=list(map(D,values))
 stack=[(s.l,top,s.l,top,0)];n=0
 while stack:
  l,b,x,y,k=stack.pop()
  if y<l or (I(b)*h(I(x))/x).u<D('.295'):continue
  assert k<100,(l,b,x,y)
  if k>=10:
   m,q=I(l,b),I(x,y)
   v=scores(V(m,1,0),V(q,0,1))
   if all(z.x.l>g for z,g in zip(v,goals)):n+=1;continue
   mc,qc=(l+b)/2,(x+y)/2
   c=scores(V(mc),V(qc))
   if all((w.x+z.m*(m-mc)+z.q*(q-qc)).l>g for w,z,g in zip(c,v,goals)):n+=1;continue
  if b-l>=y-x:stack.extend([(l,(b+l)/2,x,y,k+1),((b+l)/2,b,x,y,k+1)])
  else:stack.extend([(l,b,x,(x+y)/2,k+1),(l,b,(x+y)/2,y,k+1)])
 print('TRAJECTORY PASS',n,'segment lower bounds',goals,'sum',sum(goals))
 assert sum(goals)>0
if __name__=='__main__':
 for p,T0,t0,u0,r0,values in [
  ('.389105','4.57964','.537515','.603835','.96129',['.015625','-.002148','-.013453']),
  ('.389112','4.57795','.536','.604','.944',['.015636','-.002176','-.013455'])]:
  print('threshold and cuts',p,T0,t0,u0,r0,flush=True)
  s=1-I(p);g=2*s-1;B=I(T0)-1+2*s*a/g;L=g*T0
  t,u,r=map(I,(t0,u0,r0))
  verify()
