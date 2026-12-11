"""Full adaptive Decimal lower and upper early covers. A first-order form is used only for the fitted baseline."""
from scalar_checks import *
class Jet:
    def __init__(self,val,q=0,m=0):self.v,self.q,self.m=val,I(q) if not isinstance(q,I) else q,I(m) if not isinstance(m,I) else m
    def __add__(x,y):
        y=jet(y);return Jet(x.v+y.v,x.q+y.q,x.m+y.m)
    __radd__=__add__
    def __neg__(x):return Jet(-x.v,-x.q,-x.m)
    def __sub__(x,y):return x+-jet(y)
    def __rsub__(x,y):return jet(y)+-x
    def __mul__(x,y):
        y=jet(y);return Jet(x.v*y.v,x.q*y.v+x.v*y.q,x.m*y.v+x.v*y.m)
    __rmul__=__mul__
    def __truediv__(x,y):
        y=jet(y);v=x.v/y.v
        return Jet(v,(x.q-v*y.q)/y.v,(x.m-v*y.m)/y.v)
    def sq(x):return x*x
def jet(y):return y if isinstance(y,Jet) else Jet(y if isinstance(y,I) else I(y))
def entropy(x):return Jet(h(x.v),h1(x.v)*x.q,h1(x.v)*x.m)
def affine(q,m):
    density=m/q
    e=density*entropy(q);qq=q.sq()
    u=density.sq()*entropy(qq);t=entropy(m)-e
    om=m.sq();rk=entropy(m*theta+om*r)-entropy(m)*theta-entropy(om)*r
    pool=sum((density.sq()*entropy(qq+(q-qq)*(2*z))+2*density*(1-density)*entropy(q*z))*w for z,w in arms)
    return (u-e-delta)*B+(rk-rank(s))*L+t*(1-2*A+I('.01746'))-f0-entropy(m)+pool+(entropy(om)-u)*A+(1-density)*I('.045')+I('.000072')
def centered(q,m):
    cq=I((q.lo+q.hi)/2);cm=I((m.lo+m.hi)/2)
    v=affine(Jet(q,1,0),Jet(m,0,1))
    return affine(Jet(cq),Jet(cm)).v+v.q*(q-cq)+v.m*(m-cm)
def run(low,high,orient,goal):
    a,b=D(low),D(high)
    stack=[]
    for i in range(128):
        q=I(a+(b-a)*i/128,a+(b-a)*(i+1)/128)
        stack.append((q,I(s.lo,q.hi)))
    least=1;count=0
    while stack:
        q,m=stack.pop()
        lo=max(m.lo,(I('.30' if orient else '.295')/a0(I(q.lo))).lo)
        hi=min(q.hi,m.hi)
        if lo>hi:continue
        m=I(lo,hi)
        try:
            v=early(q,m,orient,centered).lo
        except AssertionError:v=-1
        if v>D(goal):
            count+=1;least=min(least,v);continue
        assert max(q.hi-q.lo,m.hi-m.lo)>D('1e-12')
        if q.hi-q.lo>=m.hi-m.lo:stack.extend((v,m) for v in halve(q))
        else:stack.extend((q,v) for v in halve(m))
    print(low,high,count,least,flush=True)
if __name__=='__main__':
    assert (s*a0(I('.8524'))).lo>D('.30') and h(I('.91324')).hi<D('.295')
    run('.61120','.8524',True,'.000000006269')
    run('.8524','.91324',False,'.000555851730')
