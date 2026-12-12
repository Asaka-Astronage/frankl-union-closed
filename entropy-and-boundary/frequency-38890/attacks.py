"""Historical constants and specific hostile rows at directed precision."""
from params import *
from ceiling import row,chi
def K(q,y,t):return h(t*q+(1-t)*y)-t*h(q)-(1-t)*h(y)
def partial(m,x,y,b,t,price,l):
 d,e,u,v,_,_,c,_,ent,psi=row(m,x,y,b*x if b else m,False)
 half=lambda z:price*z[0]+z[2]
 base=t*half(d)+(1-t)*half(e)
 W=K(m,u[1],t)+(1-t)*u[2]
 print('partial m x y',m,x,y,'b',b,'score',base+l*W,'entropy',ent,'feature',psi)
 if b:
  omt=b*dkl(x*x,x)+2*c*dkl(x*y,x)
  print('R lower if count cells isolated and support literal',b*omt)
  print('H_E lower',stock(m,b+c))
  mass=(b+c)**2
  assert (m*m/mass).u<x.l
  print('R any count',mass*dkl(m*m/mass,x))
 return base+l*W
def stock(m,w):return (I('.295')-2*(w-m)*I(2).log())/(I('1.5')*I('1.5').log()/I(2).log()-I('.5'))
def dkl(x,y):return x*(x/y).log()+(1-x)*((1-x)/(1-y)).log()
def main():
 for pp in ['.38880','.38885','.38890','.38895','.38900','.38905','.38910']:
  m=1-I(pp);t=I(6011117)/11603250;v=2*m-1
  price=I('8.55')+2*m*I('.12875')/v;l=v*I('9.55')
  q=I('.647')
  d,e,u,_,_,_,_,_,_,_=row(m,q,q,m)
  base=lambda z:price*z[0]+I('.03')*z[1]+I('.97')*z[2]
  hom=base(d)+l*(h(t*m+(1-t)*m*m)-h(m))
  rate=t*base(d)+(1-t)*base(e)+l*(K(m,m*m,t)+(1-t)*u[2])
  print('printed prices',pp,'homogeneous',hom,'q=.647',rate)
  if pp>'.38880':assert rate.u<0
 partial(s,I('.725'),I('.939'),I('.3546'),theta,B,L)
 assert partial(s,I('.78'),I('.92'),I('.3397869011')/I('.78'),theta,B,L).l>0
 for m in [s,I('.610895')]:print('stock .85545',m,stock(m,m/I('.85545')))
 assert stock(I('.610895'),I('.610895')/I('.85545')).l>D('.402438956928')
if __name__=='__main__':main()
