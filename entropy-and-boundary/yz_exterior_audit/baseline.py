"""Independent mean value evaluation of (B.42) at the fixed lowest mean."""
from early_full import Jet,entropy,jet
from scalar_checks import I,D,L,B,A,s,h,arms,delta
from functools import lru_cache
def value(q):
    m=jet(s)
    b=(m/q).sq();p=q.sq();td=2*m*q/(m+q);te=2*q*(1-q)
    e=m/q*entropy(q);u=b*entropy(p)
    alpha=(1-m.sq())*entropy(2*m/(1+m))-b*(1-p)*entropy(2*q/(1+q))-(1-b)*entropy(td)
    total=(u-e-delta)*(B+L)+(entropy(m)-e)*(1-2*A)+(entropy(m.sq())-u+alpha)*A
    for z,weight in arms:
        total+=(b*entropy(p+te*z)+(1-b)*entropy(td*z)-h(s.sq()+2*z*s*(1-s)))*weight
    return total+I('.00145')
@lru_cache(maxsize=30000)
def reserve(l,r):
    q=I(l,r);mid=I((l+r)/2)
    v=(value(Jet(mid)).v+value(Jet(q,1)).q*(q-mid))/s.sq()-I('.000010')*(1/s-1/q)
    return I(max(v.lo,D('.000075')))
