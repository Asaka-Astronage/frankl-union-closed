"""Rational certificate on continuous intervals of row counts for 27..63 points."""
from fractions import Fraction as F
from math import isqrt
from collections import Counter

import check_coefficient_range as logs
from check_or_constants import exp_bounds
log2lo = F(logs.log_bounds(2)[0], logs.SCALE)


def q(x):
    return F(str(x))


def scalar_checks():
    # Bounds for the marginals after the blank has been added.
    eps = F(1,62)
    delta = 4*(1+eps)/(23*(1-4*eps/23))
    m = (1+F(2,23)+delta/(1-eps))*eps
    assert (1+m)/2 < q(.511)
    assert exp_bounds(q(.303))[0]*(1-q(.511)**2)>1
    assert exp_bounds(q(.692))[1] < 2
    assert q(.303)/q(.692)+q(.511) < q(.95)
    assert 3*q(.511)**2 < q(.95)
    for h in (2,3,4):
        coeff = h*h*q(.511)**(2*h-2)*2**h/(8*(1-q(.511)**h))-F(1,2)
        assert coeff < F(1,4)
    assert F(25,16)*2*q(.511)**2<1


def margins(n, lo, hi):
    t=n-4
    eta=F(t,lo)
    J=1+F(2,t)
    delta=4*(1+eta)/(t*(1-F(4,lo)))
    th=delta/(1-eta)
    m=J+th
    ell=F(logs.log_bounds(hi)[1], logs.SCALE)
    def cost(k):
        bracket=ell-k*log2lo+k*m*eta
        assert bracket>0
        return th*bracket + F(4**k,1)*th**2*eta/(8*q(.05)) + k*m*m*eta/4

    U=(1+eta)*delta+eta
    K=max(U,4*(cost(2)-1))
    E=2*J+K
    e=E*eta
    if e>=1:
        return None
    p=J*eta
    c=K*eta
    dx=p+q(.398)*(2*p*p+c)+q(.332)*(p+c*p)
    dy=c+q(.398)*2*p*(1+c)+q(.332)*c*c
    positive=1-(q(.398)+dx)**2-max(2*U,K*(q(.15)+4*dx+dy))-E**2*eta/(1-e)
    # Minimise 3 a - A a^2 - B a^3 on 1/2 <= a <= 1.
    A=U+J*e+(2+e)*delta/q(.995)
    B=delta/q(.995)
    assert A>=0 and B>=0
    lower=min(F(3,2)-A/4-B/8,3-A-B)
    return positive,lower-cost(3),1-U


def main():
    scalar_checks()
    stats=Counter()
    worst=[(F(1),None)]*3
    for n in range(27,64):
        start=62*n+4
        end=1<<((n+3)//2-1)
        pending=[(start,end)]
        while pending:
            lo,hi=pending.pop()
            ms=margins(n,lo,hi)
            if ms is not None and min(ms)>0:
                stats["intervals"]+=1
                stats["integer sizes covered"]+=hi-lo+1
                for j,bound in enumerate(ms):
                    if bound<worst[j][0]:
                        worst[j]=(bound,(n,lo,hi))
                continue
            assert lo<hi,(n,lo,hi,ms)
            mid=isqrt(lo*hi)
            assert lo<=mid<hi
            pending.extend(((lo,mid),(mid+1,hi)))
    print(dict(stats))
    for name,(value,where) in zip(("tilted two", "blanked three","cell ordering"),worst):
        print(name, ">=", (1000000*value).__floor__(), "/ 1000000 at",where)


if __name__ == "__main__":
    main()
