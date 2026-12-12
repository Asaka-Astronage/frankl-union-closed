"""Stand-alone outward intervals plus mean-value enclosures on all disclosed rows.
Python Decimal correctly rounds ln. Every primitive result is widened by at
least 1e-22, including exact rational divisions. abs values checked below 1e10.
No unproved numerical optimizer or float comparisons in accepted boxes.
"""
from decimal import Decimal as D, getcontext,ROUND_HALF_EVEN
from collections import Counter
getcontext().prec=40
getcontext().rounding=ROUND_HALF_EVEN
eps=D('1e-22')
class I:
    def __init__(self,x,y=None):
        self.l=D(x);self.h=self.l if y is None else D(y)
        assert -D('1e10')<=self.l<=self.h<=D('1e10')
    def __neg__(x):return I(-x.h,-x.l)
    def __add__(x,y):
        y=iv(y);return I(x.l+y.l-eps,x.h+y.h+eps)
    __radd__=__add__
    def __sub__(x,y):return x+(-iv(y))
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        y=iv(y);a=x.l*y.l,x.h*y.l,x.l*y.h,x.h*y.h
        return I(min(a)-eps,max(a)+eps)
    __rmul__=__mul__
    def inv(x):
        assert x.l>0
        return I(1/x.h-eps,1/x.l+eps)
    def __truediv__(x,y):return x*iv(y).inv()
    def __rtruediv__(x,y):return x.inv()*y
    def ln(x):
        assert x.l>0
        return I(x.l.ln()-eps,x.h.ln()+eps)
def iv(x):return x if isinstance(x,I) else I(x)
Z=I(0)
class V:
    def __init__(self,x,m=Z,q=Z):self.x,self.m,self.q=iv(x),iv(m),iv(q)
    def __neg__(v):return V(-v.x,-v.m,-v.q)
    def __add__(v,u):
        u=var(u);return V(v.x+u.x,v.m+u.m,v.q+u.q)
    __radd__=__add__
    def __sub__(v,u):return v+-var(u)
    def __rsub__(v,u):return -v+u
    def __mul__(v,u):
        u=var(u)
        return V(v.x*u.x,v.x*u.m+v.m*u.x,v.x*u.q+v.q*u.x)
    __rmul__=__mul__
    def inv(v):
        r=v.x.inv();return V(r,-v.m*r*r,-v.q*r*r)
    def __truediv__(v,u):return v*var(u).inv()
    def ln(v):return V(v.x.ln(),v.m/v.x,v.q/v.x)
def var(x):return x if isinstance(x,V) else V(x)
def h(x):return -x*x.ln()-(1-x)*(1-x).ln()
s=D('.610895'); top=D('.92')
g=V(2*s-1); T=V('4.57964'); B=T-1+V(s)/(8*g); L=T*g
t1=D('.537515');t2=D('.603835');r=D('.96129')
a=V(1)/16; A=h(a)/V(2).ln()
def scores(m,q):
    v=m/q*(m/q);e=m/q*h(q);u=v*h(q*q)
    t=2*m*q/(m+q)
    O=-2*e+2*m*(1-m)*V(2).ln()+u+v*(1-q*q)*h(2*q/(1+q))+(1-v)*h(t)
    F=v*h(q*q+2*a*q*(1-q))+(1-v)*h(a*t)-e-A*O
    b=u-e;d=h(m*m)-h(m);H=h(m*m+2*a*m*(1-m))-h(m)
    def hidden(t):
        J=h(t*m+(1-t)*m*m)-t*h(m)-(1-t)*h(m*m)
        return t*(B*d+H)+(1-t)*((B+L)*b+F)+L*J
    copy=B*b+F+L*(1-t2)*m*(1-q)*(q/(1-q)).ln()
    hom=B*d+H+L*(h(t1*m+(1-t1)*m*m)-h(m))
    return [hidden(t1),hidden(t2),copy,hom]
bounds=list(map(D,['-.00002298','-.00047875','.01868','.0007496']))
if __name__=='__main__':
    assert h(I(top)).h<D('.295')
    print('m threshold, cuts, probability',s,t1,t2,r,flush=True)
    print('B floor, pure-four receipt bill',B.x.l,3*(1+2*a.x.h),flush=True)
    queue=[(s,top,s,top,0)]
    stats=Counter()
    while queue:
        a0,a1,b0,b1,k=queue.pop()
        assert k<95
        if b1<a0 or (I(a1)/I(b0)*h(I(b0))).h<D('.295'):
            stats['domain']+=1;continue
        ac=(a1+a0)/2;bc=(b0+b1)/2
        # split first so all logarithms are safely inside their domains
        if k>=8:
            W=scores(V(I(a0,a1),1,0),V(I(b0,b1),0,1))
            if all(v.x.l>c for v,c in zip(W,bounds)):
                stats['natural']+=1;continue
            C=scores(V(ac),V(bc))
            lows=[(u.x+v.m*(I(a0,a1)-ac)+v.q*(I(b0,b1)-bc)).l for u,v in zip(C,W)]
            if all(l>c for l,c in zip(lows,bounds)):
                stats['mean value']+=1;continue
        if a1-a0>=b1-b0:queue.extend([(a0,ac,b0,b1,k+1),(ac,a1,b0,b1,k+1)])
        else:queue.extend([(a0,a1,b0,bc,k+1),(a0,a1,bc,b1,k+1)])
    print('accepted',stats,'bounds',bounds)
    l,u,c,h0=bounds
    free=r*l+(1-r)*u
    sep=min(r*h0+(1-r)*u,r*l+(1-r)*c)
    val=(I(free)+(t2-t1)*I(sep))/(1+t2-t1)
    print('free floor, separated floor, overall floor',free,sep,val.l)
    assert val.l>D('.00000550330')
    # Actual price check for scalar B.2, as in P11 C1 L54-59.
    q=I('.856')
    et=I(s)*h(q)/q
    gate=h(q*q);debit=2*q*h(q)-gate;J=2*(1-q)*h(q)
    slope=g.x*gate-debit
    floor=a.x*((1-g.x)*debit/g.x-J)/slope
    site=(I(s)/q)*(I(s)/q)*slope*(T.x-floor)
    print('exterior .856, e upper, scalar T lower, net upper',et.h,floor.l,site.h)
    assert et.h<D('.295') and et.l>D('.09') and site.h<D('-.00166626')
