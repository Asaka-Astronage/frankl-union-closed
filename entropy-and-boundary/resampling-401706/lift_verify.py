"""Rational parameters for the two types, tag distributions and strict lift."""
from fractions import Fraction as R
from decimal import Decimal, localcontext
def check(x):
    if not x:raise ArithmeticError('lift')
q=R(1196589,2000000)
c=1-q
k,j,s,eps=R(191,250),R(17,20),R(1,40),R(26550632383127709,10400000000000000000000)
D=1+k+s*(1+j)
A=R(1,2)+k+s*(R(1,2)+j)
delta=eps/A
r=1-delta
check((D,A,delta)==(R(7241,4000),R(5191,4000),R(26550632383127709,13496600000000000000000)))
check(0<delta<c<r<1)
for b in (1,0):
    t=11*(c-b*delta)/r
    check(4<t<5 and r*((5-t)*4+(t-4)*5)/11+b*delta==c)
    print('Normal tag mean',t,'probability of five',t-4)
check(2*5<11 and 4>0)
check(1-delta**2==r*(1+delta))
check(1-(delta+delta**2)/2==r*(1+delta/2))
check((1+s)*(1-(delta+delta**2)/2)+(k+s*j)*(1-delta**2)==r*(D+eps))
p=c/r
long=R(20083,50000)*R(360941,360940)
astra=R(259813771,646847500)
old=R(20083,50000)
w=R(11,500)
budget=1+k+w*(1+j)
price=budget-(1+w)/2
gain=R(1,200000)
d= gain/price
check(long==old*(1+gain/budget) and d==R(1,258740))
check(astra==old/(1-d))
for b in (1,0):
    check(4<11*(old-b*d)/(1-d)<5)
check(p==R(5421658451300000000000,13496573449367616872291) and p>R(4017,10000)>astra>long)
with localcontext() as ctx:
    ctx.prec=23
    for label,z in [('PASS p >',p),('gain vs Long',p-long),('gain vs Note 42',p-astra),('gain vs quoted 0.40166111',p-R(40166111,10**8))]:
        print(label,z,'~',Decimal(z.numerator)/z.denominator)
