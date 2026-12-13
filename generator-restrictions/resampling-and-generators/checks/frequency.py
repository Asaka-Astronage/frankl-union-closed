"""Exact rational verification of the scalar part of the linear-cutoff note.

No floats are used.  The only nonrational function is ln; after reducing its
argument to [1,2], sum the positive terms of the atanh series and bound the
tail geometrically.  The information inequality R is a separate hypothesis.
Run with python3 -IB frequency.py, no dependencies.
"""
from fractions import Fraction as Q
from functools import lru_cache

c=Q(40111,100000)
a=Q(5,7)
scale=10**18
def check(x):
    if not x: raise ValueError('failed inequality')

def reduced_log(x):
    check(1<=x<=2)
    # atanh u, u in [0,1/3]. Use fixed point rounding down at each step.
    u=(x-1)/(x+1)
    n,d=u.numerator,u.denominator
    v=n*scale//d
    low=0
    for j in range(20):
        low+=2*v//(2*j+1)
        v=v*n*n//(d*d)
    # Each v loses <=1+1/9+...<2 scaled units.  Each term loses
    # <5 units. Remaining tail <=2*scale*(1/3)^41*9/(41*8)<1.
    check(18*scale<41*8*3**41)
    return low,low+101

two=reduced_log(Q(2))

@lru_cache(maxsize=20000)
def log_interval(x):
    x=Q(x)
    check(x>0)
    if x<1:
        lo,hi=log_interval(1/x)
        return -hi,-lo
    k=max(0,x.numerator.bit_length()-x.denominator.bit_length()-1)
    y=x/(1<<k)
    if y>2:
        k+=1
        y/=2
    lo,hi=reduced_log(y)
    return Q(lo+k*two[0],scale),Q(hi+k*two[1],scale)
def L(x): return log_interval(x)[0]
def U(x): return log_interval(x)[1]
def upper_entropy(p): return -p*L(p)-(1-p)*L(1-p)

def dplus(f,b):
    check(0<=f<1 and 0<b<1)
    if f<=b:return Q(0)
    return f*L(f/b)+(1-f)*L((1-f)/(1-b))

def verify_cut(low,high,P,T):
    """All H in [low,high]. Split z at c, then bisect only if needed."""
    check(c<P<Q(1,2) and P<T<=1)
    B0=min(2*T,1)
    intervals=[(Q(0),c),(c,P)]
    count=0
    mindiff=Q(1000)
    while intervals:
        l,r=intervals.pop()
        check(r>l)
        # f increasing and b decreasing in z on this interval.
        f=l*(1-l)/(B0-l)
        b=(P-l)/(B0-l)
        d=U((T-l)/(T-P))
        if r<=c:
            main=a*low*(c-r)/(1-c)-(1-l)/(1-c)*d
        else:
            check(l>=c)
            main=a*high*(c-r)/c-(1+a*(c-l)/c)*d
        ans=main
        if ans<=0: ans+=(3*dplus(f,b)+4*dplus(f/2,b))/7
        if ans>0:
            count+=1
            mindiff=min(ans,mindiff)
        else:
            if r-l<Q(1,10**14):
                raise ArithmeticError('undecided',low,high,P,T,l,r,ans)
            mid=(l+r)/2
            intervals.extend([(l,mid),(mid,r)])
    return count,mindiff

# (H upper, P, T-P). A dash means T=1.
table=[
 (30,'0.4215','-'),(45,'0.4168','0.036'),
 (60,'0.4143','0.029'), (90,'0.4112','0.0215'),
 (100,'0.4105','0.02'),(150,'0.4081','0.015'),
 (200,'0.4068','0.0125'),(231,'0.4062','0.0113'),
 (300,'0.4053','0.0095'), (500,'0.4039','0.007'),
 (1000,'0.4027','0.0045'),(2000,'0.40199','0.003'),
 (3000,'0.40173','0.0023')]
def finite():
    for M,p,t in table:
        P=Q(p)
        T=Q(1) if t=='-' else P+Q(t)
        n,diff=verify_cut(Q(M,2),M,P,T)
        print('H <=',M,'P',p,'T-P',T-P,'leaves',n,'floor_margin_1e12',int(diff*10**12))
        check(diff>Q(1,10**12))
    check(100*U(10)<231)

def logarithmic():
    # Cover [90,130] with unit intervals and P at least the desired curve.
    n=0
    for j in range(90,130):
        p=c+U(j)/(5*j)
        P=Q(-(-10**7*p//1),10**7)
        check(P>=p)
        size,diff=verify_cut(j,j+1,P,P+Q(2,j+1))
        n+=size
        check(diff>Q(1,10**12))
    print('H in [90,130], K=1/5, 40 intervals, leaves',n)
    # The remaining half-lines are verified using a fixed lower bound s.
    for m,k,t in [(130,'0.20','2'),(230,'0.21','2.4'),(500,'0.22','3'),
                  (1500,'0.23','4'),(3500,'0.235','6')]:
        K,C=Q(k),Q(t)
        delta=K*U(m)/m
        T=c+delta+C/m
        check(T<Q(1,2))
        for side in ['high','low']:
            if side=='high':
                A,R=a/c,a/c-1/C
                zlo=c
            else:
                A,R=a/(1-c),(a-1/C)/(1-c)
                zlo=c-(A/R-1)*delta
            check(R>0 and 0<zlo<=c)
            s0=zlo*(1-zlo)/(2*T-zlo)
            s=Q(s0*10**7//1,10**7)
            u=a*s
            check(0<s<1 and s<=s0 and u>A*K)
            err=(u-A*K)*L(m)+u*(1+L(c*R/u))-(3*upper_entropy(s)+4*upper_entropy(s/2))/7
            check(err>Q(1,10000))
            print('H >=',m,'K',k,'C',t,side,'s',s,'floor_margin_1e6',int(err*10**6))
    print('All interval and half-line comparisons passed.')
if __name__=='__main__':
    finite()
    logarithmic()
