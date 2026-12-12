"""Standalone certificate on [0,1], arbitrary deleted forecast laws.
The JSON contains only nonnegative dual multipliers and calibration points.
No optimization or imports from other projects."""
from directed import *
import json
from collections import Counter

s=I('.610895'); g=2*s-1;a=I(1)/16;T=I('4.57964')
L=T*g;B=T-1+2*s*a/g;sig=a*(1-g)/g;M=T+sig
jret=4
tar=I('.54')
menus=[(D(e),n,I(b)) for e,n,b in [('.005',4,'.68'),('.01',2,'.62'),('.02',2,'.61'),('.04',1,'.523')]]
def dn(n):return sum(I(2)/(2*k-1) for k in range(1,n+1))
def markcheck():
 # check even the largest reference, single cap .901
 r=I('.901'); U=I('.9')
 for e,n,b in menus:
  assert ((U+e-2*U*e)/(1-U*e)).u<r.l
  def ent(z):
   return sum((1-(1-2*z)**(2*i))/(2*i*(2*i-1)) for i in range(1,n+1))
  assert (ent(r**jret)-b*r**jret).l>0
  stack=[(r.l,D(1))];low=1;count=0
  while stack:
   l,u=stack.pop();z=I(l,u)**jret
   kl=-h(I(l))-l*r.log()-(1-I(l))*(1-r).log()
   v=ent(z)-b*z+(2**jret)*tar*kl
   if v.l>0:
    low=min(low,v.l);count+=1;continue
   assert u-l>D('1e-10')
   m=(l+u)/2;stack.extend([(l,m),(m,u)])
  print('mark',e,n,b,'cells',count,'floor on [.901,1]',low)
def deficit(x,y):return x*h(y)+y*h(x)-h(x*y)
p1=I('.94');p2=I('.76')
f1=deficit(p1,p1).root();f2=deficit(p2,p2).root()
norm=(2-2*deficit(p1,p2)/(f1*f2)).root()
def component(x,y,der):
 return h(y)+y*dh(x)-y*dh(x*y) if der else deficit(x,y)
@lru_cache(maxsize=200000)
def feat(l,u,der=False):
 x=I(l,u);hh=h(x);xx=x.sq();f=(2*x*hh-h(xx)).root()
 gate=h(xx).root();j=((1-x)*hh).root()
 z=(component(x,p1,False)/f1-component(x,p2,False)/f2)/norm+I('.055')*f
 if der:
  df=(hh+x*(x/(1+x)).log())/f
  dz=(component(x,p1,True)/f1-component(x,p2,True)/f2)/norm+I('.055')*df
  dr=2*z*dz/f-(z/f).sq()*df
  return (I(0),I(1),dh(x),df,x*dh(xx)/gate,((1-x)*dh(x)-hh)/(2*j),dz,dr)
 r=z.sq()/f if f.l>0 else I(0,(I('1.055').sq()*f).u)
 return (I(1),x,hh,f,gate,j,z,r)
bands=list(zip(map(D,'.50 .55 .59 .62 .66 .69 .708'.split()),map(D,'.2 .32 .43 .5 .75 .9 1'.split())))
def decode(k):
 assert type(k)==int and k>=0
 return D(k).scaleb(-12)
def check(row,box):
 fl,fr,ql,qr,zl,zr=box
 mul,extra=row
 assert len(mul)==(8 if zl is None else 10)
 lm=list(map(decode,mul))+[D(0)]*2
 weights={'g':I(0),'j':I(0),'m':I(0)}
 cuts={D(0),D(1),D('.02'),D('.9'),*(x for x,y in bands),*(e for e,n,b in menus)}
 used=[]
 for tag,*data,w in extra:
  w=I(decode(w))*I('.9999999')
  data=list(map(decode,data))
  if tag=='g':
   t,b,d=data
   # improve LP gate to the crossing of its two tangent branches
   if b>=d:t=D(0)
   else:
    l0,u0=D(0),D(1)
    for _ in range(55):
     t=(l0+u0)/2
     if (I(d).sq()*t+2*(I(b)-d)*h(I(t).sq()).root()).l>0:u0=t
     else:l0=t
   data=[t,b,d]
   if t<=1:cuts.add(t)
   assert t<=D('1.01')
  elif tag=='m':
   idx,r=data
   assert int(idx)==idx and 0<=idx<len(menus)
  else:assert tag=='j' and len(data)==1
  used.append((tag,data,w));weights[tag]+=w
 for key,price in [('g',L),('j',a),('m',I(1))]:
  assert weights[key].u<=price.l,(weights,price)
 # form the linear combination at a representative of each continuity cell
 def coeff(x):
  cost=2*(M+a)*D('.09')
  const=M*fl*fr-cost*s+I(lm[0])*s-lm[1]+I(lm[2])*D('.09')-I(lm[3])*D('.295')+I(lm[4])*fl-I(lm[5])*fr+I(lm[6])*ql-I(lm[7])*qr
  c=[const,cost-lm[0]+lm[1],I(lm[3])-lm[2],I(lm[5])-lm[4]-M*(I(fl)+fr),I(0),I(0),I(0),I(0)]
  if zl!=None:
   c[0]+=M*zl*zr+I(lm[8])*zl-I(lm[9])*zr
   c[6]=I(lm[9])-lm[8]-M*(I(zl)+zr)
   c[7]=M*fl
  if D('.02')<x<=D('.9'):c[1]+=I(lm[7])-lm[6]
  for tag,data,w in used:
   if tag=='g':
    t,b,d=data
    c[0]-=w*(I(b).sq()+I(d).sq())
    c[4]+=2*w*(b if x>t else d)
    if x>t:c[1]+=w*I(d).sq()
   elif tag=='j':
    r=data[0]
    c[0]-=2*w*r*r
    c[5]+=4*w*r*max((v for t,v in bands if x>=t),default=D(0))
   else:
    idx,r=data;ep,n,b=menus[int(idx)]
    left=max(0,(I(ql)-ep).l) if ep>D('.02') else ql
    right=min(1,(I(qr)+D('.02')).u) if ep<D('.02') else qr
    k=w*b*I(left)**jret/(1-s.sq())**(jret-1)
    c[0]-=(jret-1)*k*I(r)**jret
    if x<=ep:
     c[0]+=jret*k*I(r)**(jret-1)
     c[1]-=jret*k*I(r)**(jret-1)+w*dn(n)*right/(2**(jret-1))
  return c
 def dot(c,f):return sum(a*b for a,b in zip(c,f))
 goal=D('.000001')
 cuts=sorted(cuts);floors=[]
 for t in cuts:
  v=dot(coeff(t),feat(t,t)).l
  assert v>goal,(box,t,v)
  floors.append(v)
 for l,u in zip(cuts,cuts[1:]):
  c=coeff((l+u)/2)
  stack=[(l,u)]
  while stack:
   l,u=stack.pop();m=(l+u)/2
   v=dot(c,feat(l,u)).l
   if v<=goal and 0<l<u<1:
    try:df=feat(l,u,True)
    except AssertionError:pass
    else:
     r=dot(c,df)
     if r.l>=0:v=max(v,dot(c,feat(l,l)).l)
     elif r.u<=0:v=max(v,dot(c,feat(u,u)).l)
     else:v=max(v,(dot(c,feat(m,m))+r*(I(l,u)-m)).l)
   if v>goal:floors.append(v);continue
   assert u-l>D('1e-18'),(box,l,u,v)
   stack.extend([(l,m),(m,u)])
 return len(floors),min(floors)
def walk(tree,box):
 if tree[0]=='Z':
  assert box[4]==None
  yield from walk(tree[1],box[:4]+[D(-2),D(2)])
 elif type(tree[0])==int:
  k,t,lo,hi=tree;t=D(t)
  assert k in (0,1,2) and box[2*k]<t<box[2*k+1]
  for i,child in enumerate([lo,hi]):
   b=box.copy();b[2*k+1-i]=t
   yield from walk(child,b)
 else:yield check(tree,box)
def prices():
 print('B L sigma',B,L,sig)
 assert (B-(jret-1)*(1+2*a)-tar).l>0
 assert (L-M*D('.192')).l>0
 # sharp product fit on .295
 q=I('.855')
 assert (h(q)*s/q).l>D('.295') and (s*h(q*q)/(q*h(q))).l>1
 assert ((1-s)*I(2).log()).u<D('.295')
 print('low tier coefficient',L-M*D('.192'),'product ratio',s*h(q*q)/(q*h(q)))
 for x in ['.856','.92501']:
  q=I(x);e=s*h(q)/q;P=h(q*q);d=2*q*h(q)-P;j=2*(1-q)*h(q)
  slope=g*P-d
  old=(s/q)**2*(T*slope-sig*d+a*j)
  print('two-rate',x,'e',e,'unmarked T need',(sig*d-a*j)/slope,'old',old)
  if x=='.856' and T.l==D('4.57964'):
   b=menus[0][2];score=old+b*(s*(1-s/q))**4/(1-s*s)**3
   assert score.l>D('.0008')
   print('marked lower',score)
def check_case(p,T0):
 global s,g,B,L,T,sig,M
 s=1-I(p);g=2*s-1;T=I(T0)
 L=T*g;B=T-1+2*s*a/g;sig=a*(1-g)/g;M=T+sig
 print('CASE',p,T0,flush=True)
 prices()
 tree=json.load(open({4:'planes',3:'tri',2:'pair'}[jret]+p+'.json'))
 vals=list(walk(tree,[D(0),D(1),D(0),D(1),None,None]))
 print('EXTERIOR PASS planes',len(vals),'rate cells + points',sum(x for x,y in vals),'least floor',min(y for x,y in vals))

if __name__=='__main__':
 from anchors import anchors,threes,twos
 import sys
 for jret,menu in [(4,anchors),(3,threes),(2,twos)]:
  a=I(1)/(2**jret)
  if jret==2:
   tar=I('1.750972')
   menus=[(D(e),n,I(b)) for e,n,b in [('.005',8,'.445'),('.01',4,'.416'),('.02',2,'.37'),('.04',1,'.309')]]
  if jret==3:
   tar=I('4.5')
   menus=[(D(e),n,I(b)) for e,n,b in [('.005',4,'.68'),('.01',2,'.615'),('.02',2,'.61'),('.04',1,'.51')]]
  print('arity',jret)
  markcheck()
  for params in menu:
   if len(sys.argv)==1 or str(jret)+params[0] in sys.argv[1:]:check_case(*params)
