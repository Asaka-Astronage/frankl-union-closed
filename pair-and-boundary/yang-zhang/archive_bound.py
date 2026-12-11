"""Directed marginal-only lower bound from (8.8), Lemmas 8.20 and 8.23."""
from decimal import Decimal as D
from functools import lru_cache
from math import sqrt
from scipy.optimize import brentq
from archive import data
from directed import I, h, hp, root, k, fs, L, s, theta, r, d0, lam, delta, A, M, B, ln, w, Da
from scalar import slope
from final_row import hh,mixI
ell=I('.62');tp=I('.57');dh=I('.50')*theta/(r*L);tm=root(tp*tp-I('.09')*dh)
m=1-I(data['p'])
const=-(B+L)*d0+L*(mixI(m,m*m)-mixI(s,s*s))-fs+delta+2*m*(1-m)*(ell-A*ln(2))
beta=B+L-(2*A-1)
@lru_cache(maxsize=None)
def phi(pt):
    if pt==1:return I(0)
    p=I(pt)
    def G(v):return sum(wj*a*hp(p+a*(1-p)*v) for wj,a in w)-A*hp(v)-ell
    def W(v):return sum(wj*hh(p+a*(1-p)*v) for wj,a in w)-(1-p)*(A*hh(v)+ell*v)
    if pt!=0:
        edge=2*root(p)/(1+root(p))
        if G(edge).lo>=0:return W(edge)
    trial=I(str(brentq(lambda v:slope(float(pt),v)-.62,1e-12,1-1e-12)))
    grad=G(trial);return W(trial)-(1-p)*grad*grad/(8*Da)
def exact_product(x,y):
    if x.lo==x.hi==0 or y.lo==y.hi==0:return I(0)
    if x.lo==x.hi==1:return y
    if y.lo==y.hi==1:return x
    return x*y
def common_lower(x):
    F=hh(exact_product(x,x))-k*exact_product(x,x)
    def arm(t):
        if x.lo==x.hi==1:return F+t*t
        if x.lo==x.hi==0:return I(0)
        assert F.lo>0
        # On the upper branch F+t² is at least this root.
        return 2*t*root(F)
    return I(min(arm(tp).lo,(arm(tm)+dh*x).lo))
def lower(law):
    total=const+L*(k*m*m-tp*tp)
    for x,p in law:
        total+=p*(L*common_lower(x)-beta*hh(x))
        for y,z in law:
            prod=exact_product(x,y)
            floor=min(phi(prod.lo).lo,phi(prod.hi).lo)
            total+=p*z*(M*hh(prod)+I(floor))
    return total.lo
def run():
    assert (h('.4')-k*I('.4')).lo>(tp*tp).hi and tm.lo>0
    scale=data['value_scale'];rows=data['phases'];worst=(D(1),None)
    for start in range(0,len(rows),32):
        block=rows[start:start+32]
        def band(col):
            vals=[z[col] for z in block]
            return I(D(min(vals))/scale,D(max(vals))/scale)
        a=band(0);b=band(1);x=(m-b)/(a-b)
        val=lower([(I(0),1-a),(x,a-b),(I(1),b)])
        worst=min(worst,(val,start))
    live=I(data['middle_live'])
    medium=lower([(I(0),1-m/live),(live,m/live)])
    print('global law-dependent part of paired lower bound, fixed slope .62 and t+ .57')
    print('all',len(rows),'high phases in blocks of 32: floor, start index',worst)
    print('middle lower endpoint',medium)
    assert worst[0]>D('.01') and medium>D('.004')
if __name__=='__main__':run()
