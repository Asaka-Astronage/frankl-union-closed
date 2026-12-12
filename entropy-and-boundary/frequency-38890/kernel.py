"""Interval verification of the four independent-product kernel minorants.
Knots are chosen freely. Only concavity, not an interpolation accuracy
assumption, is needed. All subdivisions include both endpoints."""
from params import *
import bisect,json,math,sys
data=json.load(open('grid.json'))
X=list(map(D,data['x']))
Z=[list(map(D,col)) for col in data['axes']]
rows=[(D(l),D(c),list(map(D,w)),list(map(D,v))) for l,c,w,v in data['kernel']]
M=B-A
def readcheck():
 assert len(Z)==3 and all(len(f)==len(X) for f in Z)
 assert X[-1]==1 and X[0]>0 and all(u<v for u,v in zip(X,X[1:]))
 assert len(rows)==4
 for l,c,coef,diag in rows:
  assert D('.57')<=l<=D('.78') and len(coef)==3 and min(coef)>=0 and len(diag)==len(X)
  assert max(abs(v) for v in diag)<1000
 for v in X+sum(Z,[]):
  assert v.is_finite() and v.as_tuple().exponent>=-15
def regularity():
 def edge(u):return a*dh(u*u+2*a*u*(1-u))-A*dh(2*u/(1+u))
 assert (A-2*a).l>0 and A.u<D('.544') and M.l>7
 assert (A*I(2).log()+a*I(4).log()).u<D('.57')
 assert edge(I('.55')).u<D('.57') and edge(I('.7')).l>D('.78')
 u=I('.55')
 assert (I('.75').sq()*2*u/(1+u)-A*(1-u)/(2*u)).l>0
 # YZ count reserve step 5, numerator of f'' increases after .55.
 assert ((1-3*u/4)*(-(1-u).log())-(1+u).log()).l>0
 assert (I('.75')*(1-u).log()+(1-3*u/4)/(1-u)-1/(1+u)).l>D('.06')
 assert (9*u*u+16*u-9).l>0
 # Direct scalar check of u*(-ln(1-u)) / (-ln(1-u^2)) <= 1.5
 # on [.55,.9], then use ln(1+u) <= ln 2.
 for i in range(550,900):
  x=I(D(i)/1000,D(i+1)/1000)
  assert (x*(-(1-x).log())+I('1.5')*(1-x*x).log()).u<0
 assert (I(10).log()-3*I(2).log()).l>0 and (M-I('1.5')*(A-a)).l>0
 print('count curvature, edge join and displacement PASS',flush=True)
def phi(p,l):
 if p==1:return I(0)
 # Floating v is a proposal, its first-order error is subtracted below.
 z=float(p);lo=.1;hi=.95
 for _ in range(45):
  b=(lo+hi)/2
  y=z+.125*(1-z)*b
  if y>=1 or .125*math.log((1-y)/y)-float(A.l)*math.log((1-b)/b)>float(l):hi=b
  else:lo=b
 P=I(p);U=1-P
 if p>=D('.3025'):
  x=P.root();v=2*x/(1+x);q=P+a*U*v
  if (a*dh(q)-A*dh(v)-l).l>=0:
   return h(q)-U*(A*h(v)+l*v)
 v=I(str(lo));q=P+a*U*v
 assert 0<v.l<=v.u<1
 return h(q)-U*(A*h(v)+l*v+(a*dh(q)-A*dh(v)-l).sq()/(8*(A-a)))
def knots():
 # Concave chords on [min product,1]. Rounded breakpoints are exact
 # partition points, not lower bounds.
 low=X[0]*X[0]
 k=[low]
 while k[-1]<D('.5'):k.append(min(D('.5'),k[-1]*D('1.00165')))
 k+= [1-D(i*i)/10**7 for i in range(2236,-1,-1)]
 assert all(a<b for a,b in zip(k,k[1:])) and k[-1]==1
 return k
def check(idx):
 readcheck()
 l,c,w,diag=rows[idx]
 assert phi(D(0),l).l>c
 k=knots();values=[];small=D('1e-8')
 thin=(phi(small,l)-c)/small
 assert thin.l>0
 for p in k:
  part=phi(p,l)-c if p>small else I(p)*thin
  values.append((part+M*h(I(p))).l)
 slopes=[((I(b)-a)/(I(v)-u)).l for a,b,u,v in zip(values,values[1:],k,k[1:])]
 print('slope',l,'knots',len(k),'c',c,flush=True)
 # Use directed contexts to form lower chords and upper RHS.
 from decimal import Context,ROUND_FLOOR,ROUND_CEILING
 dn=Context(prec=50,rounding=ROUND_FLOOR);up=Context(prec=50,rounding=ROUND_CEILING)
 plus=up.add;mul=up.multiply;times=dn.multiply;add=dn.add
 floor=100;count=0
 for i,x in enumerate(X):
  for j in range(i+1):
   p=x*X[j] # exact by readcheck
   t=min(bisect.bisect_right(k,p)-1,len(k)-2)
   assert k[t]<=p<=k[t+1]
   sub=(dn.subtract if slopes[t]>=0 else up.subtract)
   lhs=dn.divide(times(2,add(values[t],times(slopes[t],sub(p,k[t])))),p)
   rhs=plus(diag[i],diag[j])
   for r,f in zip(w,Z):
    delta=f[i]-f[j] # exact
    rhs=plus(rhs,mul(r,mul(delta,delta)))
   margin=dn.subtract(lhs,rhs)
   assert margin>0,(i,j,p,l,rhs,lhs,margin)
   floor=min(floor,margin);count+=1
 print('kernel PASS',l,'unordered pairs including diagonal',count,'minimum distance slack',floor,flush=True)
if __name__=='__main__':
 regularity()
 for idx in map(int,sys.argv[1:] or range(4)):check(idx)
