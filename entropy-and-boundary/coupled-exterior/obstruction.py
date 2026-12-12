"""Two positive live rates. Directed limiting public-record calculation.
The integrated counter-test uses the MI + fine entropy relaxation only."""
from directed import *
x=I('.725');y=I('.939');b=I('.3546')
a=I(1)/16;A=h(a)/I(2).log()
def attack(p,T,t,u,r,show=True):
 m=1-I(p);g=2*m-1;T=I(T);B=T-1+2*m*a/g;L=T*g
 t,u,r=map(I,(t,u,r))
 c=(m-b*x)/y;d=1-b-c;k=1-c;l=b*x/k;e=b*h(x)+c*h(y)
 assert d.l>0 and e.l>D('.295')
 dead=d*(2-d);z=2*m/(2-d);ln2=I(2).log()
 v=I(0);Hk=dead*h(z);Hu=dead*h(a*z)
 for X,w in [(x,b),(y,c)]:
  for Y,w2 in [(x,b),(y,c)]:
   P=X*Y;S=X+Y-2*P
   v+=w*w2*h(P);Hk+=w*w2*(h(P)+(1-P)*h(S/(1-P)))
   Hu+=w*w2*h(P+a*S)
 O=2*m*(1-m)*ln2-2*e+Hk
 if p=='.38880':
  # Historical two/three prices. Drop the nonnegative two-return receiver.
  z0=I(0);u0=I(0)
  for alpha,wt in [(I(1)/4,I('.03')),(I(1)/8,I('.97'))]:
   hu=dead*h(alpha*z)
   for X,w in [(x,b),(y,c)]:
    for Y,w2 in [(x,b),(y,c)]:
     hu+=w*w2*h(X*Y+alpha*(X+Y-2*X*Y))
   z0+=wt*(hu-e-h(alpha)/ln2*O)
   u0+=wt*(h(m*m+2*alpha*m*(1-m))-h(m))
  t=I(6011117)/11603250
  y0=k*l*l+c*y*y
  common=h(t*m+(1-t)*y0)-t*h(m)-(1-t)*h(y0)+(1-t)*(b*b/k*h(x*x)+c*h(y*y)-e)
  B=T-1+2*m*I('.12875')/g
  score=t*(B*(h(m*m)-h(m))+u0)+(1-t)*(B*(v-e)+z0)+L*common
  print('historical controls .38880 two-positive comparison',score)
  assert score.l>D('.00209456')
  return
 read=B*(v-e)+Hu-e-A*O
 init=B*(h(m*m)-h(m))+h(m*m+2*a*m*(1-m))-h(m)
 J=lambda t,M:h(m*t+M*(1-t))-t*h(m)-(1-t)*h(M)
 C1=J(t,k*l*l+c*y*y)+(1-t)*(b*b/k*h(x*x)+c*h(y*y)-e)
 C2=J(u,b*x*x+c*y*y)+(1-u)*(b*h(x*x)+c*h(y*y)-e)
 C3=(1-u)*(b*(x-x*x)*(x/(1-x)).log()+c*(y-y*y)*(y/(1-y)).log())
 low=t*init+(1-t)*read+L*C1
 hi=read+L*C3
 integrated=t*init+(1-t)*read+L*(r*C1+(1-r)*C2)
 # Rank obtained by exposing earlier mask bits and using their copied values.
 # Abstract jump chain, no ancillary early signal. Full prior mask knowledge
 # is a diagnostic only, since these conditional informations do not sum.
 def know(t,z):
  return h(t*z+(1-t)*z*z)-t*h(z)-(1-t)*h(z*z)
 gap_t=k*know(t,l)+c*know(t,y)-J(t,k*l*l+c*y*y)
 gap_u=b*know(u,x)+c*know(u,y)-J(u,b*x*x+c*y*y)
 gain=L*(1-r)*(1-t/u)*gap_u
 need=-(integrated+gain)/(L*r*gap_t)
 assert gain.l>0 and (integrated+gain).u<0 and need.l>0 and need.u<1
 dual=r*low+(1-r)*hi
 # On the unseparated population use two partial copies, on the separated
 # population use partial low and all-copied high.
 C4=J(u,k*l*l+c*y*y)+(1-u)*(b*b/k*h(x*x)+c*h(y*y)-e)
 high2=u*init+(1-u)*read+L*C4
 sep=(u-t)/(1+u-t)
 loose=r*low+(1-r)*(sep*hi+(1-sep)*high2)
 if show:
  print('cap, e, c, d, coarse, fine, type conditional',p,e,c,d,h(m),e,k*h(l)+c*h(y))
  print('initial, informative, rank+common 1,2,copied',init,read,C1,C2,C3)
  print('low, high, sep combo, loose game, integrated relaxation',low,hi,dual,loose,integrated)
  print('earlier-mask gain, corrected integrated, fraction of remaining lower-cut gap needed',gain,integrated+gain,need)
 return low,dual,loose,integrated
if __name__=='__main__':
 attack('.38880','9.55','0','0','0')
 for args in [('.389105','4.57964','.537515','.603835','.96129'),('.389112','4.57795','.536','.604','.944'),('.38911583','4.57795','.536','.604','.944'),('.38885','4.57964','.537515','.603835','.96129')]:
  values=attack(*args)
  assert all(z.u<0 for z in values)
