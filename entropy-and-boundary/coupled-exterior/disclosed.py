"""Independent continuous check of (15). Arity two receiving cost dropped.
Uses only this directory's standard-library Decimal interval primitives."""
from trajectory import V,ent,dh,D,I,h
from sharp import J
from anchors import anchors,twos
t,u,r=I('.537515'),I('.603835'),I('.96129')
def check(p,w2,target):
 s=1-I(p);w=I(w2);g=2*s-1
 T=(1-w)*I(dict(anchors)[p])+w*I(dict(twos)['.389105'])
 a4=I(1)/16;a2=I(1)/4
 a=(1-w)*a4+w*a2
 B=T-1+2*s*a/g;L=T*g
 ln2=I(2).log();A=((1-w)*h(a4)+w*h(a2))/ln2
 assert (B-((1-w)*D('3.915')+w*D('3.250972'))).l>0
 goals=list(map(D,target.split()))
 def calc(m,q):
  v=m/q*m/q;e=m/q*ent(q)
  P=q*q;S=2*q*(1-q)
  b=v*ent(P)-e;z=2*m*q/(m+q)
  O=-2*e+2*m*(1-m)*ln2+v*(ent(P)+(1-P)*ent(2*q/(1+q)))+(1-v)*ent(z)
  def pool(a):return v*ent(P+S*a)+(1-v)*ent(z*a)
  def const(a):return ent(m*m+2*m*(1-m)*a)
  d=b*B+pool(a4)*(1-w)-e-O*A
  base=ent(m*m)-ent(m)
  d0=base*B+const(a4)*(1-w)-ent(m)
  if w.u:
   d=d+pool(a2)*w;d0=d0+const(a2)*w
  def hidden(t):return d0*t+(d+b*L)*(1-t)+J(m,t,m*m)*L
  odds=V(-dh(q.x),q.m/(q.x*(1-q.x)),q.q/(q.x*(1-q.x)))
  return hidden(t),hidden(u),d+m*(1-q)*odds*L*(1-u),d0+(base*(1-t)+J(m,t,m*m))*L
 top=D('.914')
 assert h(I(top)).u<D('.295')
 stack=[(s.l,top,s.l,top,0)];cells=0
 while stack:
  l,b,x,y,k=stack.pop()
  if y<l or (I(b)*h(I(x))/x).u<D('.295'):continue
  assert k<100,(l,b,x,y)
  if k>=10:
   m,q=I(l,b),I(x,y);mc=(l+b)/2;qc=(x+y)/2
   f=calc(V(m,1),V(q,0,1))
   if all(v.x.l>g0 for v,g0 in zip(f,goals)):cells+=1;continue
   c=calc(V(mc),V(qc))
   if all((v.x+z.m*(m-mc)+z.q*(q-qc)).l>g0 for v,z,g0 in zip(c,f,goals)):cells+=1;continue
  if b-l>=y-x:stack.extend([(l,(b+l)/2,x,y,k+1),((b+l)/2,b,x,y,k+1)])
  else:stack.extend([(l,b,x,(x+y)/2,k+1),(l,b,(x+y)/2,y,k+1)])
 U1,U2,C,H=map(I,goals)
 assert C.l>max(U1.u,U2.u) and H.l>U1.u
 free=U1*r+U2*(1-r)
 sep=min((H*r+U2*(1-r)).l,(U1*r+C*(1-r)).l)
 floor=(free+(u-t)*sep)/(1+u-t)
 print('DISCLOSED PASS',p,w2,'cells',cells,'T B L',T.l,B.l,L.l,'goals',goals,'floor',floor.l)
 assert floor.l>0
if __name__=='__main__':
 for p,w,goals in [
  ('.389105','0','-.00002298 -.00047875 .01868 .0007496'),
  ('.389105','.0002','-.0000258 -.000482 .01868 .000745'),
  ('.38885','0','.00106 .00061 .0201 .0021'),
  ('.38890','0','.00083 .00040 .0198 .0019'),
  ('.38900','0','.00040 -.00004 .0192 .0013')]:
  check(p,w,goals)
