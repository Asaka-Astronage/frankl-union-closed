"""Asymmetric continuous entropy interpolation envelopes on a fixed grid."""
from fractions import Fraction as F
from math import isqrt
UNIT=10**11

def verify(grid,grid_unit,profile):
    assert type(profile)is list and len(profile)==len(grid) and all(type(k)is int and k>=0 for k in profile)
    a=[F(k,UNIT) for k in profile];x=[F(k,grid_unit) for k in grid]
    for i,(l,r) in enumerate(zip(x,x[1:])):
        gap=r-l
        if min(a[i],a[i+1])**2>=2*gap:continue
        assert 0<l<r<1
        assert (a[i]+a[i+1])**2*2*min(l*(1-l),r*(1-r))>=gap*gap
    return [v*v for v in a]

def coupled_cost(x,errors):
    """Upper error for h(qr)-(h(q)+h(r))/2, indexed by rounded vertices."""
    n=len(x);out=[]
    def loss(i,j):
        hi=x[min(i+1,n-1)];lo=x[max(0,j-1)]
        alpha=lo*(1-hi)/(1-hi*lo) if hi*lo!=1 else 0
        return max(F(0),F(1,2)-alpha)*errors[i]
    for i in range(n):
        for j in range(i,n):out.append(loss(i,j)+loss(j,i))
    return out
