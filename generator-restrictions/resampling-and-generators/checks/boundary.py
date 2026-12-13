"""Note 37. Rescue of both mixed cases for an equal pair and a singleton."""
from fractions import Fraction as Q
from pathlib import Path
from functools import cache
import runpy
m=runpy.run_path(str(Path(__file__).with_name('five.py')))
S,LL,F,lo,hi,need=[m[k] for k in ('S','LL','F','lower','upper','need')]
one=Q(1)
def equal_upper():
    # In q >= a 2^(-h_C) + b 2^(-h_A), a=2^(-1/8), b=2^(-3/4).
    a=Q('.917');b=Q('.594')
    need(2*a**8<1 and 8*b**4<1)
    need(lo(a/(Q(1,4)-b/16))>Q('2.09'))
    need(4*S>Q('5.7')*m['m']['LU'])
    h=Q('2.09');x=Q(3,7);w=h/6
    z=F(w,F(w,F(one,Q('5.7')*x)))+h*x-1
    need(z>Q('.0044'))
    print('upper equal pair, margin x 10^6 >=',int(z*10**6))
def axis(w,a,b,G):
    p=1/w
    def ge(x,y):need(x**p.numerator>=y**p.denominator)
    ge(Q(2),1+a)
    for k in range(16):ge(Q(k+2),b*(1+k*a))
    need(p*(1+15*a)>=a*17)
    need(w*(lo(a)/2+5*lo(b)/16)>G)
    need((w*lo(1/w)+(1-w)*lo(1/(1-w)))/2>G)
    need(lo(Q(3))/3>G)
    print('lower pair, coordinate weight <=',w,'gain >=',G)
def power(H):
    # lower bound on 2^(2-H) = 2^(7-H)/32
    need(2<=H<=7)
    t=(7-H)*LL/S
    v=r=one
    for n in range(1,22):
        r=r*t/n
        v+=r
    return v/32
def grid():
    best=one
    for i in range(118,150):
        L=Q(i,100);H=L/(L-1);u=power(H)
        f=F(L,F(L,Q('5.7')))
        vals=[]
        for j in range(30,91,5):
            y=Q(j,100);t=u*y
            k=H*t/(1-t)
            vals.append(lo(1/(1-t))-hi(1/(1-y))/8+F(k,f))
        delta=2+Q('.40')+max(vals)-2*(L+Q('.01'))
        need(delta>0,L,delta)
        best=min(best,delta)
    print('lower equal pair, 32 intervals; margin x 10^6 >=',int(best*10**6))
if __name__=='__main__':
    equal_upper()
    axis(Q('.75'),Q('1.519'),Q('1.535'),Q('.37'))
    axis(Q('.71'),Q('1.65'),Q('1.60'),Q('.40'))
    grid()
    print('PASS')
