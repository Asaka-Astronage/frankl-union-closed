"""A 2e-8 bracket for the fixed-price ZERO/LIVE fine-entropy game only."""
from trajectory import V,ent,A,a,iv,D,I,h,dh
T=I('4.57795');t=I('.536');u=I('.604');r=I('.944')
s=I('.61088417');g=2*s-1;B=T-1+2*s*a/g;L=T*g
off=D('.000312')
def read(m,q):
 z=m/q;v=z*z;e=z*ent(q);U=v*ent(q*q);y=2*m*q/(m+q)
 O=-2*e+2*m*(1-m)*I(2).log()+U+v*(1-q*q)*ent(2*q/(1+q))+(1-v)*ent(y)
 return U-e,v*ent(q*q+2*q*(1-q)*a)+(1-v)*ent(y*a)-e-O*A
def logit(v):
 return V(dh(v.x),-v.m/(v.x*(1-v.x)),-v.q/(v.x*(1-v.x)))
def J(m,t,z):return ent(m*t+z*(1-t))-ent(m)*t-ent(z)*(1-t)
def test(m,q):
 b,f=read(m,q);d=f+b*B;F=d+b*L
 z=m*(m+off)
 k=logit(z)-logit(m*u+z*(1-u))
 rank=J(m,t,m*m)*r+(J(m,u,z)+k*(z-m*m)*(1-u))*(1-r)
 E=d*t+rank*L+(q-m)*r*D('.07')-(m-s)*D('.01')
 M=(d+b*L*r)*(u-t)
 return E,M+(q-m)*D('.006'),M+(q-m)*D('.0028796'),F*(1-u)
def trace():
 top=D('.914')
 p=s*s
 reserve=(B-A)*(2*h(p/2)-h(p))
 assert reserve.l>(A*((1+I(top))/(1-I(top))).log()).u
 assert (A*(1-p)*(-((1-a/A)*(1-I(top))).log())).u<reserve.l
 assert h(I(top)).u<D('.295')
 stack=[(s.l,top)];n=0
 while stack:
  l,b=stack.pop();m=I(l,b)
  lo,hi=D('.85'),top
  for _ in range(31):
   q=I((lo+hi)/2)
   if (m*h(q)/q).u<D('.295'):hi=q.l
   else:lo=q.l
  def c(t,delta,Q):
   z=m*(m+delta);k=dh(z)-dh(m*t+z*(1-t))
   return L*(1-t)*m*(h(Q*Q)/(Q*Q)-k)
  d=c(u,off,I(hi))*(1-r)+I('.03')*(m-s)
  f=c(u,off,I('.79'))*(1-r)+I('.03')*(m-s)
  if c(t,0,I(hi)).l>D('.07') and d.l>D('.0028796') and f.l>D('.006'):
   n+=1;continue
  assert b-l>D('1e-11')
  x=(b+l)/2;stack.extend([(l,x),(x,b)])
 print('trace and merge passed',n)
def lower():
 trace()
 goals=list(map(D,['.015628099','-.002168244','-.002171639','-.013459832','-.013456437']))
 stack=[(s.l,D('.914'),s.l,D('.914'),0)];n=0
 while stack:
  l,b,x,y,k=stack.pop()
  if y<l or (I(b)*h(I(x))/x).u<D('.295'):continue
  assert k<100,(l,b,x,y)
  if k>=10:
   m,q=I(l,b),I(x,y);mc=(l+b)/2;qc=(x+y)/2
   z=test(V(m,1),V(q,0,1))
   def good(v):return all(w>g0 for w,g0 in zip(v,goals[:4])) and (y<=D('.79') or v[3]>goals[4])
   if good([v.x.l for v in z]):n+=1;continue
   c=test(V(mc),V(qc))
   if good([(w.x+v.m*(m-mc)+v.q*(q-qc)).l for w,v in zip(c,z)]):n+=1;continue
  if b-l>=y-x:stack.extend([(l,(b+l)/2,x,y,k+1),((b+l)/2,b,x,y,k+1)])
  else:stack.extend([(l,b,x,(x+y)/2,k+1),(l,b,(x+y)/2,y,k+1)])
 margin=goals[0]+min(goals[1]+goals[3],goals[2]+goals[4])
 assert margin>0
 print('SHARP LOWER PASS',n,'p .38911583','goals',goals,'margin',margin)
def upper():
 m=V('.61088415');g=2*m.x-1;L=T*g;B=T-1+2*m.x*a/g
 x=V('.62166668');z=V('.85546564');y=V('.684512')
 assert (m.x*h(z.x)/z.x).l>D('.295')
 lam=I('.02894')
 def mix(a,b):return a*(1-lam)+b*lam
 def avg(i):
  X=read(m,m)[i]
  return (X*t+mix(X,read(m,x)[i])*(u-t)+mix(read(m,y)[i],read(m,z)[i])*(1-u)).x
 def arm(Q,Y):
  return (m*Q*ent(Y*Y)/(Y*Y)-m*ent(Y)/Y)
 w1=J(m,t,m*m)+mix(arm(m,m),arm(m,x))*(u-t)+mix(arm(m,y),arm(m,z))*(1-u)
 w2=J(m,u,m*mix(m,x))+mix(arm(m,y),arm(x,z))*(1-u)
 W=(w1*r+w2*(1-r)).x
 val=avg(0)*B+avg(1)+L*W
 print('SHARP UPPER p .38911585 base',avg(0),'common',W,'score',val)
 assert avg(0).u<0 and W.l>0 and val.u<0
if __name__=='__main__':upper();lower()
