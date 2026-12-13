"""Continuous two-law upper bound in REPORT.md. Independent of the theorem."""
from fractions import Fraction as F
from math import isqrt, factorial
from obstruction import logmid, need

S=10**20
def down(z):return F((z*S).__floor__(),S)
def up(z):return -down(-z)
class I:
    def __init__(self,l,r=None):
        l=F(l)
        self.l=down(l)
        self.r=up(l if r is None else F(r))
        need(self.l<=self.r)
    def __neg__(x):return I(-x.r,-x.l)
    def __add__(x,y):
        y=cast(y)
        return I(x.l+y.l,x.r+y.r)
    __radd__=__add__
    def __sub__(x,y):return x+-cast(y)
    def __rsub__(x,y):return cast(y)+-x
    def __mul__(x,y):
        y=cast(y)
        vals=[i*j for i in (x.l,x.r) for j in (y.l,y.r)]
        return I(min(vals),max(vals))
    __rmul__=__mul__
    def inv(x):
        need(x.l>0)
        return I(1/x.r,1/x.l)
    def __truediv__(x,y):return x*cast(y).inv()
    def __rtruediv__(x,y):return x.inv()*y
    def __pow__(x,k):
        need(k==2)
        return x*x
def cast(y):return y if isinstance(y,I) else I(y)
def ln(z):
    z=cast(z)
    return I(logmid(z.l)-F(1,10**18),logmid(z.r)+F(1,10**18))
def sqrt(z):
    def root(x):return F(isqrt((x*S*S).__floor__()),S)
    return I(root(z.l),root(z.r)+F(1,S))
def exp(z):
    need(0<=z.l<=z.r<=1)
    v=I(1)
    for j in range(28,0,-1):v=1+z*v/j
    return v+I(0,F(3,factorial(29)))
def H(x):return -x*ln(x)-(1-x)*ln(1-x)
def neg(label,v):
    need(v.r<0)
    print(label,'upper numerator at scale 10^20',int(v.r*S))
q=I('.5982112373')
x=I('.64365873431')
w=I('.00796013319176')
L=ln(2)
p=q/x
P=p*p
v=(1-p)**2
W=P+v
e=p*H(x)
M=L/(2*H(x))
need((4*H(x)/(7*x)).l>F(57,100) and H(x).r<F(674,1000))
ends=[I(1),I(4)/3]
def budget(y,ind):return (1+w)*(1+y)-ind*w*2*q*(1+I('.75')*y)
def tangent(ind,y,t):
    X=exp(L*y)
    T=X+2*t+t*t-1
    if ind:
        g=x*x
        a=P*g
        u=P-a
        need((a*(1+T)-W).l>0)
        val=2*P*H(g)+(u+v)*ln(T/(u+v)**2)+2*u*ln(u)+2*v*ln(v/t)
        der=(u+v)*X*L/T
        # Unclipped z branch at y=1.
        Y=2+2*t+t*t
        need((a*Y-W).r<0)
        val1=2*P*H(g)+a*ln(a*Y/W)+(u+v)*ln(Y/(W*(u+v)))+2*u*ln(u)+2*v*ln(v/t)
        neg('Independent y=1',val1/e+(1-p)*M-budget(1,ind))
    else:
        need((1-2*t-t*t).l>F(9,10) and exp(4*L/3).r<3)
        r=sqrt(T)
        val=2*W*ln((1+r)/W)+2*P*ln(P)+2*v*ln(v/t)
        der=W*X*L/(r*(1+r))
    for z in ends:
        neg(('Independent' if ind else 'PSD')+' tangent',(val+(z-y)*der)/e+(1-p)*M*z-budget(z,ind))
tangent(1,I('1.30615134922'),I('.0144473973393'))
tangent(0,I('1.02279538925'),I('.0118143846458'))
for y in ends:
    need((budget(y,1)-M*y).l>0)
    neg('Diagonal-only tangent',(1+y)*L/H(x)-(budget(y,1)-(1-p)*M*y)/p-I('.021')*y)
    neg('Slope',(budget(y,0)-M*y)/q+I('.042')*y/(x-q)+w*2*(1+I('.75')*y)-(1+y/2)/(1-q))
print('PASS two-law relaxation cap 4017887627/10000000000 on the specified parameter range')

# A feasible point of the *relaxation* for all its two-point laws.
Q=I('.5982112375')
d=I('.62')
right=I('.81')
need((Q*H(right)/right).r<F(366,1000))
costs=[(I('.765608059585'),I('.0144473973393'),I(1),I(0)),
       (I('.977712659355'),I('.0118143846458'),I('.024118511659'),I('.394758272642'))]
k0,_,_,_=costs[0]
k1,_,s,_=costs[1]
neg('Tiny reserve',1+k0+s*(1+k1)-2*Q*(k0+I('.75')))
trials=[]
for k,t,c,r in costs:
    X=exp(L/k)
    norm=sqrt(X-1+2*t+t*t)
    trials.append((k,ln((X-1+t)/norm),ln((1+t)/norm),c,r))
def hp(x):return ln((1-x)/x)
def values(z,left,second=False):
    total=I(0)
    slope=I(0)
    for k,B,O,c,r in trials:
        a=r*(1-d)/d if left else r*d/(1-d)
        h0=z if left else z-1
        g=z*z+a*h0*h0
        dg=2*(z+a*h0)
        if second:
            total+=c*(2*k*Q*Q*(2*(1+a)*(hp(g)-B)-dg*dg/(g*(1-g)))+
                4*k*O-(1+k)*Q*(2*hp(z)-1/(1-z)))
            # Optional PSD condition for the relaxed three pair scores
            if (2*k*(H(g)+(1-g)*B+O)-L/2).l<=0:return I(0),I(0)
        else:
            total+=c*(2*k*(Q*Q*(H(g)+(1-g)*B)+(z-Q)**2*O)+Q*(z-Q)*L/2-(1+k)*Q*z*H(z))
            slope+=c*(2*k*(Q*Q*dg*(hp(g)-B)+2*(z-Q)*O)+Q*L/2-(1+k)*Q*(H(z)+z*hp(z)))
    return total,slope
def curvature(l,r,left):
    v=values(I(l,r),left,True)[0]
    if (v.r<0 if left else v.l>0):return 1
    need(r-l>F(1,10**6))
    m=(l+r)/2
    return curvature(l,m,left)+curvature(m,r,left)
print('Curvature intervals',curvature(Q.l,d.r,True),curvature(d.l,right.r,False))
for z in [Q,d]:neg('Lower left endpoint',-values(z,True)[0])
val,slope=values(x,False)
neg('Lower tangent throughout right',-val-slope*(I(d.l,right.r)-x))
print('PASS relaxed value >= 4017887625/10000000000')
