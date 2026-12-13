"""Rational verification of the scalar inequalities in FRANKL.md, sections 2-4.
This script assumes Note 55 (1) and the stated resampling properties.
It does not check the local two-experiment inequality or the analytic reduction.
Python 3.10+, standard library, no numeric dependencies. No -O.
"""
from fractions import Fraction as Q
from functools import lru_cache
import sys
if not __debug__: sys.exit('Use Python without -O')
c=Q('.40170652')
w=((Q('.764'),Q(1)),(Q(1),Q('.5')),(Q('.02125'),Q('.775')),(Q('.025'),Q('.3875')))
D=sum(a for a,l in w)
A=D-Q('1.025')/2
B=sum(a*l for a,l in w)
assert (D,A,B)==(Q('1.81025'),Q('1.29775'),Q('1.29015625'))
# Drop the nonnegative epsilon from the local hypothesis.
unit=10**24
J=30
# On [1,2] the tail of 2*atanh(t), 0<=t<=1/3, is <1/unit.
assert 2*unit*9<8*(2*J+1)*3**(2*J+1)

def local_log(x):
    assert 1<=x<=2
    t=(x-1)/(x+1)
    # Each of the J terms individually rounded down to a multiple of 1/unit.
    a,b=t.numerator,t.denominator
    a2,b2=a*a,b*b
    v=0
    for j in range(J):
        v+=(2*unit*a)//((2*j+1)*b)
        a*=a2;b*=b2
    return Q(v,unit),Q(v+J+1,unit)

l2,h2=local_log(Q(2))
@lru_cache(maxsize=32000)
def log_interval(x):
    x=Q(x)
    assert x>0
    if x<1:
        a,b=log_interval(1/x)
        return -b,-a
    k=x.numerator.bit_length()-x.denominator.bit_length()
    if x<1<<k:k-=1
    lo,hi=local_log(x/(1<<k))
    return lo+k*l2,hi+k*h2

def lo(x):return log_interval(x)[0]
def hi(x):return log_interval(x)[1]
def ent_up(x):return -x*lo(x)-(1-x)*lo(1-x)
def divergence_lower(u,b):
    assert 0<=u<1 and 0<b<1
    if u<=b:return Q()
    return max(Q(),u*lo(u/b)+(1-u)*lo((1-u)/(1-b)))

def one_cut(M,P,T):
    assert c<P<min(T,Q('.5')) and T<=1
    H=Q(M)
    left=[(Q(),c,0),(c,P,0)]
    n=0;depth=0;worst=1
    while left:
        x,y,d=left.pop()
        assert 0<=x<y<=P and (y<=c or x>=c)
        base=min(2*T,1)-x
        f=x*(1-x)/base
        b=(P-x)/base
        J0=sum(t*divergence_lower(l*f,b) for t,l in w)
        loss=hi((T-x)/(T-P))
        if y<=c:
            slope=B*(c-y)/(1-c)
            gain=slope*H/2
            inv=(1-x)/(1-c)
        else:
            slope=A*(c-y)/c
            gain=slope*H
            inv=y/c
        margin=J0+gain-D*inv*loss
        if margin>0:
            depth=max(depth,d);n+=1;worst=min(worst,margin)
        else:
            assert d<64,(x,y,margin)
            mid=(x+y)/2
            left.extend([(x,mid,d+1),(mid,y,d+1)])
    assert worst>0
    print(f'{M:6d}   {float(P):.8f}  {float(T):.7f}   {n:5d} {depth:3d}   {float(worst):.4g}',flush=True)

def ray(m,K,C):
    delta=K*hi(m)/m
    P=c+delta; T=P+C/m
    assert m>3 and T<Q('0.5')
    out=[]
    for upper in (False,True):
        a=A/c if upper else B/(1-c)
        R=a-(D*P/c if upper else D/(1-c))/C
        assert R>0
        z=c if upper else c-(a/R-1)*delta
        assert z>0
        s=z*(1-z)/(2*T-z)
        u=B*s
        h=sum(t*ent_up(l*s) for t,l in w)
        slope=u-a*K
        margin=slope*lo(m)+u*(1+lo(c*R/u))-h
        assert slope>0 and margin>0, (m,upper,float(slope),float(margin))
        out.append(margin)
    print(f'{m:7d} {float(K):.5f} {float(C):5.1f}  {float(min(out)):.6g}')

cuts=[
(30,'.4221','1'),(35,'.4198','1'),(45,'.4173','.4542'),
(60,'.4148','.4444'),(90,'.4117','.4337'),(100,'.4110','.4314'),
(150,'.4087','.424'),(231,'.40682','.4182'),(500,'.4045','.4114'),
(694,'.40385','.40947'),(1000,'.40329','.40778'),(2000,'.40259','.40555'),
(5000,'.402108','.40384'),(10000,'.401924','.40309'),
(20000,'.401824','.40261'),(25000,'.401802','.40250'),
(29806,'.40178880','.40242'),(30000,'.40178830','.40242')]
rays=[(50,'.16','2.4'),(90,'.189','2.1'),(130,'.199','2.2'),
      (230,'.21','2.6'),(500,'.22','3.3'),(1000,'.227','4.3'),(1500,'.23','5.1'),
      (3500,'.234','7.2'),(5000,'.235','8.3'),(10000,'.236','11.2'),
      (20000,'.237','15.1'),(30000,'.2379','18.1'),(100000,'.2385','25')]
def main():
    assert 100*hi(10)<231 and 1000*h2<694 and 43000*h2<29806
    assert Q('.40178880')>Q('.4017887627')
    print('   M       P           T        leaves depth min_interval_lower_bound')
    for m,p,t in cuts:one_cut(m,Q(p),Q(t))
    print('      m     K      C     min_margin_at_m')
    for m,k,x in rays:ray(m,Q(k),Q(x))
    print('PASS. Strict signs by rational arithmetic. Decimal margins for display only.')
if __name__=='__main__':main()
