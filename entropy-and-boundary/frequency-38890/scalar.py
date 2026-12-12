"""Recheck low tier, endpoint price, held and deletion scalars with 50-digit intervals."""
from params import *
from exterior import bands
def tier():
 s0=I('.61');d0=I('.09')/s0;u=I('.999')
 w,c,e,b,d,j,k=map(I,['.192','.18','.109','.706','.1203','.331','6'])
 assert s.l>s0.u
 assert (2*w*I(20).log()).l>1 and (2*I(20).log()-j*j).l>0 and (I(20).log()-d0).l>0
 assert (h(u*u)/u.sq()-d*d).u<0
 x=I('.9999')
 assert (b*b*w*(1+x)*(-(1-x*x).log()+x*x)-2*I(2).log()).l>0
 for high,l,r1 in [(False,D('.05'),u.l),(True,u.l,x.l)]:
  stack=[(l,r1)];n=0;floor=1
  while stack:
   l,r1=stack.pop();q=I(l,r1)
   v=I(r1);F=((1-I(l))*((1+v)*(1+v).log()+(1-v)*(1-v).log())/w).root()
   G=h(q.sq()).root()
   margins=[b*G-F] if high else [(1+e)*G-F,c*(h(q)-d0*q)+G-F,(1+k)*G-j*q-k*F]
   val=min(i.l for i in margins)
   if val>0:n+=1;floor=min(floor,val);continue
   assert r1-l>D('1e-14')
   mid=(l+r1)/2;stack.extend([(l,mid),(mid,r1)])
  print('S15 high?',high,'tiles',n,'floor',floor)
 y=e/(1-b)
 assert (b*(1+e)/(1-b*b)-y).l>0
 a0=1-1/((1+e+b*y).sq()-y*y)
 assert 0<a0.l<=a0.u<1
 assert (c*d0-(1-b)*d).u<0
 least=1
 for i in range(512):
  t=I(i,i+1)*a0/512
  for zz in [I(0),c*d0]:
   v=(j*(s0-t)+k*t*zz)/((1-t).root()*(1+(1-t).root()))-zz/(1-b)
   least=min(least,v.l)
 assert least>0
 print('S15 scalar',a0,least)
def endpoint():
 cuts=[v for v,_ in bands]+[D('.99')]
 n=0;floor=100
 for i,(a,wa) in enumerate(bands):
  for j,(b,wb) in enumerate(bands[i:],i):
   stack=[(a,cuts[i+1],b,cuts[j+1])]
   while stack:
    l,r,v,w=stack.pop();x=I(l,r);y=I(v,w);p=I(l)*v
    if p.l>=D('.5'):continue
    val=(1-I(wa)*wb)*((1-x)*h(y)+(1-y)*h(x))-(p.sq()+3*(1-p).sq()).log()
    if val.l>0:n+=1;floor=min(floor,val.l);continue
    assert max(r-l,w-v)>D('1e-14')
    if r-l>w-v:
     m=(l+r)/2;stack.extend([(l,m,v,w),(m,r,v,w)])
    else:
     m=(v+w)/2;stack.extend([(l,r,v,m),(l,r,m,w)])
 assert (I('.8')*(1-I('.5')/I('.99'))*I(100).log()).l>D('1.01')
 print('endpoint compact sign',n,floor)
def extra():
 assert (8*h(a)/I(8).log()-I(8)/7).l>0 and (8*h(a)/I(8).log()).u<2
 assert (I(8)/5*((I(9)/5).log()-I(5).log()/5)).l>D('.42')
 assert (I(9)/5).root().l>(I(4)/3).u and (I(22)/3).log().u<2 and (I(9)/22).u<D('.42')
 print('held ratio, fit monotonicity, receipt slack',B-I('2.5')-I('5.6'))
 # exact-price single-cut extension, same independent scores and common late entropy
 # D and h(U)-e magnitude are bounded using entropy. rank channel derivative on [m²,m].
 assert h(I('.914')).u<D('.295') and s.sq().l>D('.37')
 assert dh(I('.914')).l>-3 and dh(I('.37')).u<3
 cost=2*(B+1+A)*I(2).log()+L*(2*I(2).log()+3)
 assert cost.u<24
 print('two-cut robustness',cost,'floor at shift 1e-6 with half mass',I('.0000254')-I('.0000005')*cost)
if __name__=='__main__':tier();endpoint();extra()
