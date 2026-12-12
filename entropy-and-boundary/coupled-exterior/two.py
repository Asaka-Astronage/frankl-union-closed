"""Directed two-return tests and a direct .856 mixed payment."""
from directed import *
from exterior import dn

def evaluate(p,T,a,x):
 m=1-I(p);g=2*m-1;q=I(x)
 P=h(q*q);d=2*q*h(q)-P;j=2*(1-q)*h(q);sig=a*(1-g)/g
 need=(sig*d-a*j)/(g*P-d)
 base=(m/q)**2*(T*(g*P-d)-sig*d+a*j)
 return need,base,(1-m/q)*m,1-m*m
def slope_test(j,n,b,price):
 r=I('.857')
 def H(z):return sum((1-(1-2*z)**(2*i))/(2*i*(2*i-1)) for i in range(1,n+1))
 assert (H(r**j)-b*r**j).l>0
 stack=[(r.l,D(1))];cells=0
 while stack:
  l,u=stack.pop();z=I(l,u)**j
  kl=-h(I(l))-l*r.log()-(1-I(l))*(1-r).log()
  v=H(z)-b*z+(2**j)*price*kl
  if v.l>0:cells+=1;continue
  assert u-l>D('1e-11')
  m=(l+u)/2;stack.extend([(l,m),(m,u)])
 return cells
if __name__=='__main__':
 print('S22 .39, T=6 B',I(281)/44,'bill',I('3.250972'))
 print('S22 low',I('.22')*6-I('.192')*(6+I(39)/44)+I('.012')/I('.724'))
 k=I(215)/44-1-h(I('.25'))/I(2).log()
 assert k.l>D('3.07508551')
 for q in ['.8553','.856','.92501']:
  print('unmarked .390 pure 2, required T',q,evaluate('.390',I(6),I('.25'),q)[0])
 T=I('4.57964');s=I('.610895');g=2*s-1
 scores={}
 for j,n,b,price in [(2,8,I('.62'),I('1.750972')),(4,4,I('.97'),I('.54'))]:
  cells=slope_test(j,n,b,price)
  a=I(1)/2**j
  need,base,mass,den=evaluate('.389105',T,a,'.856')
  gain=b*mass**j/den**(j-1)
  scores[j]=base+gain
  print('arity',j,'cells',cells,'required unmarked',need,'row',base,'stock',gain,'final',scores[j])
 r=I('.25');a=r/4+(1-r)/16
 reserve=T-1+2*s*a/g-r*D('3.250972')-(1-r)*D('3.915')
 score=r*scores[2]+(1-r)*scores[4]
 print('mixed .25 two .75 four, receipt reserve',reserve,'score .856',score)
 assert score.l>0 and reserve.l>0

def active():
 from upper import data
 s=I('.610895');a=I(1)/16;T=I('4.57964');g=2*s-1;B=T-1+2*s*a/g;L=T*g
 t=I('.537515');u=I('.603835');r=I('.96129')
 d0,f0=data(s,s,4)
 for q0 in ['.68446366804','.6845','.6873','.8500','.85236','.8554','.85545']:
  q=I(q0)
  d,f=data(s,q,4)
  def U(t):
   J=h(t*s+(1-t)*s*s)-t*h(s)-(1-t)*h(s*s)
   return t*(B*d0+f0)+(1-t)*((B+L)*d+f)+L*J
  P=q*q
  literal=(s/q)**2*(-h(P)-P*q.log()-(1-P)*(1-q).log())
  print('control',q0,'literal R',literal.l,'unexposed t,u',U(t).l,U(u).l)
  assert literal.l>0
 s=I('.6112');g=2*s-1;t=I('6011117')/11603250;T=I('9.55')
 a=I('.12875'); B=T-1+2*s*a/g;L=T*g
 intercept=B*(h(s*s)-h(s))+L*(h(t*s+(1-t)*s*s)-h(s))
 for j,w in [(2,'.03'),(3,'.97')]:
  _,f=data(s,s,j);intercept+=f*I(w)
 print('historical YZ homogeneous intercept',intercept)
 assert intercept.l>0
if __name__=='__main__':active()
