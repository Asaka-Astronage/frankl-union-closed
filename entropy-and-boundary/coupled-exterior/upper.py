"""Stand-alone all-cut, all-arity upper checks. Two different score menus."""
from directed import *
import json
def data(m,q,j):
 a=I(1)/2**j
 z=m/q;v=z*z;e=z*h(q);u=v*h(q*q);t=2*m*q/(m+q);ln2=I(2).log()
 assert e.l>D('.295')
 o=-2*e+2*m*(1-m)*ln2+u+v*(1-q*q)*h(2*q/(1+q))+(1-v)*h(t)
 f=v*h(q*q+2*a*q*(1-q))+(1-v)*h(a*t)-e-h(a)*o/ln2
 if j==2:
  f+=(1-v)*((1-t/4)*h((I('.5')-t/4)/(1-t/4))-3*t/4*h(I(1)/3)-(1-t)*ln2)
 return u-e,f
def run(mode,P,goal):
 m=1-I(P);g=2*m-1;d=h(m*m)-h(m)
 rows=json.load(open(mode+'.json'))
 total=sum(n for _,_,n in rows)
 assert total>0 and all(0<x<=1000 and n>0 for q,x,n in rows)
 table={q:[data(m,I(q),j) for j in range(2,32)] for q,x,n in rows}
 assert all(I(q).l>=m.u for q in table)
 cuts=sorted({D(0),D(1),*(D(x)/1000 for _,x,_ in rows)})
 # In each open panel all thresholds have a fixed side. Include both limits.
 nodes=0;peak=D(-1)
 for l,r in zip(cuts,cuts[1:]):
  # aggregate terms with identical q and side
  post={q:0 for q in table};other={q:0 for q in table}
  before=0;base=I(0)
  for q,x,n in rows:
   z=I(x)/1000
   if D(x)/1000>=r:
    before+=n;base+=n*((1-z)*table[q][0][0]+z*d)
   else:post[q]+=n;other[q]+=n*x
  stack=[(l,r)]
  while stack:
   a,b=stack.pop();c=I((a+b)/2);t=I(a,b)
   def J(y):
    z=c*m+(1-c)*y
    return h(z)-c*h(m)-(1-c)*h(y),(m-y)*dh(z)-h(m)+h(y)
   R,H=J(m*m);V=before*(R-c*d)+base;sl=before*(H-d)
   for qs,n in post.items():
    if not n:continue
    q=I(qs);w=table[qs][0][0]
    if mode=='chain':
     W,H1=J(m*q);gain=m/q*(h(q*q)-h(q))
     V+=n*(W+(1-c)*gain);sl+=n*(H1-gain)
    else:
     # tangent to J, then upper bound the reciprocal remainder
     cost=m*(1-q)*(q/(1-q)).log();s=I(other[qs])/1000
     k=R-c*H+w-cost
     V+=n*(1-c)*cost+s*(k/c+H-w+cost)
     sl-=n*cost+s*k/(c*t)
   ub=((V+sl*(t-c))/total).u
   if ub<=D(goal):
    nodes+=1;peak=max(ub,peak);continue
   assert b-a>D('1e-12'),(mode,l,r,a,b,ub)
   stack.extend([(a,c.l),(c.l,b)])
 W=I(peak);assert W.l>0
 mean=sum(n*((I(x)/1000)*d+(1-I(x)/1000)*table[q][0][0]) for q,x,n in rows)/total
 slope=mean+g*W
 assert slope.u<0,(mean,W,slope)
 scores=[]
 for j in range(2,33):
  if j<32:
   a=I(1)/2**j;bill=(j-1)*(1+2*a)
   H=h(m*m+2*a*m*(1-m))-h(m)
   F=sum(n*(I(x)/1000*H+(1-I(x)/1000)*table[q][j-2][1]) for q,x,n in rows)/total
  else:
   # entropy continuity, no charge at arity >=32
   a=I(0,D(2)**-32);bill=I(31);F=mean+h(a)
  scores.append((F+(g-2*m*a)*W+bill*slope).u)
 print('ALL CUTS',mode,'p >=',P,'dual paths',len(rows),'tiles',nodes,'W upper',peak,'slope',slope.u,'max',max(scores),'at',2+scores.index(max(scores)),'tail',scores[-1])
 assert max(scores)<0
if __name__=='__main__':
 run('disclosed','.38916','.026648')
 run('chain','.38930','.026737')
