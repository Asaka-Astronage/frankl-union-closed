"""Homogeneous endpoint at the original return mixture and T range, free common arity and cuts."""
from games import brentq
from certify_records import I,Dec,h,ln2
def value(p):
    s=1-I(p);g=2*s-1
    aa=[I(1)/4,I(1)/8];w=[I('.03'),I('.97')]
    d0=h(s*s)-h(s);D=ln2-h(s);T=I('9.55')
    B=T-1+sum(2*s*x*y/g for x,y in zip(aa,w))
    return B*d0+T*g*D+sum(y*(h(s*s+2*x*s*(1-s))-h(s)) for x,y in zip(aa,w))
if __name__=='__main__':
    approx=brentq(lambda p:float(value(str(p)).lo),.3888,.3891)
    k=int(approx*1e11)
    for q in (Dec(k)/10**11,Dec(k+1)/10**11,Dec('.389105')):
        s=1-I(q);d=h(s*s)-h(s);slope=d+(2*s-1)*(ln2-h(s))
        print(q,value(q),'T slope',slope)
        assert slope.hi<0 and d.hi<0
    assert value(Dec(k)/10**11).lo>0 and value(Dec(k+1)/10**11).hi<0
