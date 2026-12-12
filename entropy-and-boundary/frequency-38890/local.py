"""50-digit dual verification. No LP solver and no numerical feasibility pruning."""
from kernel import *
from functools import lru_cache
Efloor=I('-.000276'); Yfloor=I('.000356')
D0=B*(h(s*s)-h(s))+h(s*s+2*a*s*(1-s))-h(s)
root=[(D('-1.3'),D('1.9')),(D('-.4'),D('.6')),(D('-1.5'),D('.3'))]
def stop():
 # endpoint bounds for the two three-outcome divergence ratios
 u=I('.08676');t=I(theta.l,D('.523001'));d=(1-t)*u*(1-u)
 assert h(u).u<D('.295') and (s-r*(1-s*s)).l>0
 lo=1
 for j in range(611,914):
  m=I(D(j)/1000,D(j+1)/1000)
  assert (m-d).l>0
  for den in [((1-m+d).sq()*(-(1-m).log())),(m-d).sq()*(-m.log())]:
   lo=min(lo,(L*2*t*d*d/den).l)
 assert lo>rho.u
 print('early rank coefficient',lo,'used',rho)
def gridcheck():
 assert D(".09") in X
 readcheck()
 for f,(l,b) in zip(Z,root):assert min(f)>=l and max(f)<=b
 # h(x)-chord <= h(width-weighted endpoint) - chord.
 # On endpoint intervals bound by width*ln(2) via a mixture of
 # an unchanged bit and a variable bit.
 gap=max((I(X[0])*I(2).log()).u,((1-I(X[-2]))*I(2).log()).u)
 for l,u in zip(X,X[1:-1]):
  d=min((I(l)*(1-I(l))).l,(I(u)*(1-I(u))).l)
  gap=max(gap,((I(u)-l).sq()/(8*I(d))).u)
 assert gap<eps.l
 print('rates including zero',len(X)+1,'max rounding loss',gap,'budget',eps)
def channel(y,t):
 z=theta*s+r*y
 k=dh(y)-dh(z);alpha=theta*(dh(z)-dh(s))
 ct=h(z)-theta*h(s)-r*h(y)-alpha*s+r*k*y
 delta=theta*hinge/(r*L)
 assert k.l>0 and (s-y).l>0 and y.l>0 and (t*t-I('.09')*delta).l>0
 assert (h(I('.37'))-I('.37')*k-t*t).l>0
 return k,alpha,ct,delta
@lru_cache(None)
def cm(y0,t0):
 y,t=I(y0),I(t0)
 k,alpha,ct,delta=channel(y,t)
 v=(t*t-I('.09')*delta).root()
 def arm(b,x,F):
  # Beyond the larger crossing use F+b². If the larger side
  # cannot be proved, min of the two, provided F is nonnegative.
  if x.l==1 or (F-b*b).u<0 and x.l>D('.708'):
   return F+b*b
  assert F.l>=0
  return 2*b*F.root()
 def value(x):
  F=h(x*x)-k*x*x
  # Freeze this lower ordinate. Both the derivative and value refer to it.
  return I(min(arm(t,x,F).l,(arm(v,x,F)+delta*x).l))
 return L*(ct/r-t*t),L*alpha/r,[L*value(i)/i for i in xx]
xx=[I(x) for x in X]
one=I(1)
def norm(vals):
 assert all(type(i)==int and i>=0 for i in vals) and sum(vals)>0
 return [I(i)/sum(vals) for i in vals]
def run(early,ft):
 tree=json.load(open('tree%d%d.json'%(early,ft)))
 U=[h(x)/x for x in xx];R=[s/x-1 for x in xx]
 psi=[(h(I('.91')*x)/I('.91')-h(x))/x+I('.91').log()-feature-eps/s for x in xx]
 budget=Efloor if early else Yfloor
 floor=1;der=-100;leaves=0
 cutoff=I('.295' if ft else '.330')-eps
 beta=B+1-2*A+(rho if early else L)
 slope=[-hinge*I(min(D(1),(I('.09')/x).u)) for x in xx]
 def leaf(item,box):
  nonlocal floor,leaves,der
  leaves+=1
  lm,kw,cw=item
  assert len(lm)==8+ft and all(type(c)==int and c>=0 for c in lm) and len(kw)==4
  assert bool(cw)==(not early)
  u,v,*mu=[I(i)/10**12 for i in lm]
  fe=mu.pop(0) if ft else I(0)
  kk=[(w,c) for w,c in zip(norm(kw),rows) if w.u>0 and w.l>0]
  # zero weights are exactly zero; nonzero rational weights enclose positive values
  assert len(kk)==sum(int(i>0) for i in kw)
  C=sum(w*c for w,(l,c,cf,diag) in kk)-budget-beta*eps+v*cutoff
  P=2*(sum(w*l for w,(l,c,cf,diag) in kk)-A*I(2).log())
  channels=[]
  if early:C+=hinge*I('.09')-D0
  else:
   C+=theta/r*D0
   for (y,t,amt),w in zip(cw,norm([c[2] for c in cw])):
    c,b,J=cm(y,t)
    C+=w*c;P+=w*b
    channels.append((w,J))
  # Derivative wrt z=1/m of normalized row, holding the grid law fixed.
  # U >= (.295-eps)/m_original >= .295-eps.
  dz=2*C*I(1,(1/s).u)+P
  if early:dz-=(beta+v)*(I('.295')-eps)
  else:
   # Full positive channel term. Reserve four units for the entropy bound.
   dz+=I(max((sum(w*J[i] for w,J in channels)-(beta+v-4)*U[i]).u for i in range(len(X))))-4*(I('.295')-eps)
  if early:
   dz+=rho*(2*I(2).log()/s-dh(I('.914')))
  assert dz.u<0,(dz,item)
  der=max(der,dz.u)
  start=C+P*s-2*s*s*(sum(w*l for w,(l,c,cf,diag) in kk)-A*I(2).log())+(rho*h(s) if early else 0)
  for i,x in enumerate(xx):
   line=start-(beta+v)*s*U[i]+u*R[i]+fe*psi[i]
   if early:line+=s*slope[i]
   else:line+=s*sum(w*J[i] for w,J in channels)
   products=[]
   for f,(lo,hi),a1,a2 in zip(Z,box,mu[::2],mu[1::2]):
    y=I(f[i])
    line+=a1*(I(lo)-y)+a2*(y-hi)
    products.append((y-lo)*(y-hi))
   line+=s*s*sum(w*(I(diag[i])+sum(z*b for z,b in zip(products,cf))) for w,(_,_,cf,diag) in kk)
   assert line.l>0,(i,x,box,line,item)
   floor=min(floor,line.l)
 def walk(item,box):
  assert len(item)==3
  k,left,right=item
  if type(k)!=int:return leaf(item,box)
  assert 0<=k<3
  l,r=box[k];mid=(l+r)/2
  assert l<mid<r
  for node,b in [(left,(l,mid)),(right,(mid,r))]:
   sub=box.copy();sub[k]=b;walk(node,sub)
 walk(tree,root)
 print('LOCAL PASS early',early,'feature',ft,'leaves',leaves,'tests',len(X)*leaves,'least excess',floor,'derivative upper',der,flush=True)
if __name__=='__main__':
 gridcheck();stop()
 for case in sys.argv[1:] or ['10','11','00','01']:run(*map(int,case))
 v=theta*Efloor+r*Yfloor
 print('D0',D0,'homogeneous',D0+L*(h(theta*s+r*s*s)-h(s)),'integrated floor',v)
 assert v.l>D('.0000254')
