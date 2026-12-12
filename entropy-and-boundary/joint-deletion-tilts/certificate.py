"""Outward-rounded scalar checks. Fixed decimal inputs are exact."""
from decimal import Decimal as D, getcontext, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as Rational
getcontext().prec = 74

def bounds(a,b,op):
    with localcontext() as c:
        c.rounding=ROUND_FLOOR
        lo=op(a,b)
        c.rounding=ROUND_CEILING
        hi=op(a,b)
    return lo,hi

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):
            self.l,self.u=a.l,a.u
        else:
            assert not isinstance(a,float)
            self.l=D(a)
            self.u=D(b) if b is not None else self.l
        assert self.l<=self.u
    def __neg__(self): return I(self.u.copy_negate(),self.l.copy_negate())
    def __add__(self,y):
        y=I(y)
        return I(bounds(self.l,y.l,D.__add__)[0],bounds(self.u,y.u,D.__add__)[1])
    __radd__=__add__
    def __sub__(self,y): return self+(-I(y))
    def __rsub__(self,y): return -self+y
    def __mul__(self,y):
        y=I(y)
        w=[bounds(a,b,D.__mul__) for a in (self.l,self.u) for b in (y.l,y.u)]
        return I(min(a for a,b in w),max(b for a,b in w))
    __rmul__=__mul__
    def inv(self):
        assert self.l>0
        return I(bounds(D(1),self.u,D.__truediv__)[0],bounds(D(1),self.l,D.__truediv__)[1])
    def __truediv__(self,y): return self*I(y).inv()
    def __rtruediv__(self,y): return self.inv()*y
    def ln(self):
        assert self.l>0
        return I(self.l.ln().next_minus(),self.u.ln().next_plus())
    def sqrt(self):
        assert self.l>0
        return I(self.l.sqrt().next_minus(),self.u.sqrt().next_plus())
    def box(self,n=12):
        d=D(1).scaleb(-n)
        return '[%s,%s]'%(self.l.quantize(d,rounding=ROUND_FLOOR), self.u.quantize(d,rounding=ROUND_CEILING))

def h(x):
    x=I(x)
    return -x*x.ln()-(1-x)*(1-x).ln()

ln2=I(2).ln()
def ys(p,q,T,t):
    m=1-p
    gam=2*m-1
    a=I(1)/16
    B=T-1+2*m*a/gam
    L=T*gam
    v=(m/q)*(m/q)
    z=2*m*q/(m+q)
    e=m/q*h(q)
    u=v*h(q*q)
    d=h(m*m)-h(m)
    J=h(t*m+(1-t)*m*m)-t*h(m)-(1-t)*h(m*m)
    O=-2*e+2*m*(1-m)*ln2+u+v*(1-q*q)*h(2*q/(1+q))+(1-v)*h(z)
    F=v*h(q*q+2*a*q*(1-q))+(1-v)*h(a*z)-e-h(a)*O/ln2
    H=h(m*m+2*a*m*(1-m))-h(m)
    U=t*(B*d+H)+(1-t)*((B+L)*(u-e)+F)+L*J
    C=B*(u-e)+F+L*(1-t)*m*(1-q)*(q/(1-q)).ln()
    return U,C,e

if __name__=='__main__':
    gold=(3-I(5).sqrt())/2
    print('gold threshold, entropy',gold.box(17),h(gold).box())
    # Sharp loss factor for hiding a minority branch in a monotone UC fibre
    c=I('1.5')*I('1.5').ln()/ln2-I('.5')
    assert c.l>D(1)/3 and c.u<D('.377444')
    assert (2*c-I('1.3333333333333334').ln()).l>0
    print('hiding constant',c.box(16))
    p=I('.389105')
    m=1-p
    print('q, U, copied C, late e, upper after full visible refinement without exterior, required exterior entropy')
    for Q in ('.6845','.85545','.8554','.85236','.856'):
        q=I(Q)
        U,C,e=ys(p,q,I('4.58066'),I('.540733'))
        mx=2*m/q*(1-q)*ln2
        need=(I('.295')-mx)/c
        print(Q,U.box(),C.box(),e.box(),mx.box(),need.box())
        if Q in ('.6845','.85545'):
            assert U.u<0 and U.l>D('-.005') and e.l>D('.295')
        if Q=='.85545':
            assert need.l>D('.40243')
            assert ((I('.295')-2*I('.61120')/q*(1-q)*ln2)/c).l>D('.402')
    for Q in ('.85','.85545'):
        print('prior price cross-check',Q,ys(p,I(Q),I('4.5483'),I('.5411'))[0].box())
    print('max late q at m=.610895, H_E=0', (2*m*ln2/(I('.295')+2*m*ln2)).box())
    # Old scalar test without 3-return mark, not an actual physical exterior.
    x=I('.856')
    gate=h(x*x)
    debit=2*x*h(x)-gate
    endpoint=2*(1-x)*h(x)
    g=2*m-1
    a=I(1)/16
    required=a*((1-g)*debit/g-endpoint)/(g*gate-debit)
    site=(m/x)*(m/x)*(I('4.58066')*(g*gate-debit)-a*((1-g)*debit/g-endpoint))
    print('old scalar T lower, site including live mass squared',required.box(),site.box())
    assert site.u<0 and required.l>D('5.47449')
    # D(x,x) / h(2x^2) envelope on (0,.5]
    rho=I('.196')
    print('diagonal end slack',(4*rho*ln2-I(13)/24).box())
    assert (4*rho*ln2-I(13)/24).l>0 and (8*rho-1).l>0
    for P in ('.38880','.389105','.390','.395'):
        p=I(P)
        for a,T,arity in ((I(1)/16,I('4.58066'),4),(I('.12875'),I('9.55'),3)):
            g=1-2*p
            L=g*T
            M=T+a/g
            B=M-1+a
            print('p, arity, B, L, L/M, single-bit slack',P,arity,B.box(),L.box(),(L/M).box(),(L-rho*M).box())
            assert (L-rho*M).l>0 and (B-(arity-1)).l>0
            if P=='.389105':
                print('first tier L-.192M',(L-I('.192')*M).box())
    # Both coefficient identities, rational end points and the analytic identity in REPORT.
    for P in ['.38880','.389105','.395']:
        for a,T in [(Rational(1,16),Rational('4.58066')),(Rational('.12875'),Rational('9.55'))]:
            s=1-Rational(P)
            g=2*s-1
            M=T+a/g
            B=T-1+2*s*a/g
            assert B+1-a==M and B+1+g*T==2*s*M
    print('all scalar assertions passed')
    print('top-cube block comparison at .389105')
    s=I('.610895')
    g=2*s-1
    for T,ws in [(I('4.58066'),{4:I(1)}),(I('9.55'),{2:I('.03'),3:I('.97')})]:
        a=sum(w/2**j for j,w in ws.items())
        B=T-1+2*s*a/g
        kappa=sum(w*h(I(1)/2**j) for j,w in ws.items())/I('.59')
        slope=B*s-kappa
        rho=B*(1-h(I('.75'))/ln2)+sum(w*(1-h(I('.75')*(1-I(1)/3**j))/ln2) for j,w in ws.items())
        assert (slope-2*a).l>D('1.87') and (2*a/slope).u<D('.063')
        print('T, kappa, Bs-kappa, Bs-kappa-2a, rho, 2a/(Bs-kappa)',
              *[x.box() for x in (T,kappa,slope,slope-2*a,rho,2*a/slope)])
        eps=I(1)/129
        abs0=-(B+1-2*a)*eps*(1-eps)*ln2
        ceiling=abs0+rho*eps*eps*ln2
        print('fair diagnostic baseline, recovery, limit',abs0.box(),(ceiling-abs0).box(),ceiling.box())
        assert ceiling.u<0
    for r,d in [(30,1),(34,2),(38,3),(45,5),(56,8),(72,16)]:
        M=2**d
        # Worst j=2 top probability lower at least (5/2)^r/N^2.
        surplus=5**r-2**r*M*(2*2**r+M*M)
        assert surplus>0
        print('OFF CAP exact uniform floor test r,d,numerator slack',r,d,surplus)
    print('block checks passed')
