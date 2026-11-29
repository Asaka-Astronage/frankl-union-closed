"""Rational certificate using a second union inside a fixed prefix fiber."""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt
from fixed_width_exponent import HALF, ONE, entropy, log, verify_lines, envelope_segments, active_line
from fixed_width_refined import EXTENDED, C

EXTRA = [(Q(x,1000),Q(s,10**6),Q(t,10**6)) for x,s,t in [
    (840,141306,182910), (870,52589,258844), (910,-141400,431900),
    (930,-306155,583592), (950,-577312,838737),
    (970,-1132757,1372764), (985,-2293170,2508772),
]]
ALL_LINES = EXTENDED+EXTRA
ELL = [Q(2,100), Q(4,100),Q(8,100),Q(16,100),Q(3,10),Q(4,10)]
V = Q(1911,1000)
NU = -Q(6,1000)
CUTS = [(Q(64,100),Q(18,1000)),(Q(665,1000),Q(18,1000)),(Q(69,100),Q(18,1000))]
BETA = Q(267,100)
PHI_LOW = Q(809,500)
LOG2_HI = Q(693148,10**6)
SCALE = 10**7


def up(x):
    return Q(-((-x*SCALE).__floor__()),SCALE)


def down(x):
    return Q((x*SCALE).__floor__(),SCALE)


def root(x, upper=False):
    k = isqrt((x*SCALE*SCALE).__floor__())
    return Q(k+int(upper),SCALE)


@lru_cache(None)
def coeffs():
    knots = {HALF,ONE}
    for a,b,i in envelope_segments(ALL_LINES):
        knots.update((a,b))
    result = []
    for ell in ELL:
        minimum = Q(0)
        for q in knots:
            _,s,t = ALL_LINES[active_line(q,ALL_LINES)]
            minimum=max(minimum,(s*q+t-ell*entropy(q).lo)/q)
        result.append((up(minimum),ell))
    return result


@lru_cache(None)
def linear_upper(a):
    _, s, t = ALL_LINES[active_line(a,ALL_LINES)]
    return s,t


@lru_cache(None)
def h_tangent(a):
    return up(-log(a).lo), up(-log(1-a).lo)


@lru_cache(None)
def h_high(a):
    return up(entropy(a).hi)


@lru_cache(None)
def h_low(a):
    return max(Q(0),down(entropy(a).lo))


def eta_bound(alo, direction):
    return sum(v for cut,v in CUTS if alo>=cut) if direction==0 else Q(0)


def fiber_low(alo,ahi,rlo,tlo,reverse):
    mass = tlo*(rlo if reverse else 1)
    e = mass*h_low(ahi)
    if not e:
        return Q(-1)
    sigma = root((1/mass-1)*(LOG2_HI-e)/2, True)
    m = max(Q(0),alo-sigma,1-LOG2_HI*(1-alo)/e, HALF-Q(192,1000)*(1-alo)/e, Q(3,4)-Q(402,1000)*(1-alo)/e)
    old = PHI_LOW*m-1
    # Data processing on the pair of bits. Both marginal bits have entropy h(a).
    if ahi==1:
        vfrac=ONE
    else:
        hlo_up=h_high(alo)
        vfrac=min(ONE,(1-mass)*hlo_up/(2*ahi*(1-ahi)))
    gain=max(Q(0), PHI_LOW*alo-1)
    if PHI_LOW*alo<1:
        return old
    return max(old,1+(gain*(1-vfrac)-1)/mass)


@lru_cache(None)
def local_data(alo,ahi):
    a=(alo+ahi)/2
    slope,off=linear_upper(a)
    u,v=h_tangent(a)
    return slope,off,u,v


def box_gap(alo,ahi,rlo,rhi,tlo,thi,direction,reverse,certificate=None):
    # Normalization is by the larger entropy. The two weights are 1,r or r,1.
    a,r,t=(alo+ahi)/2,(rlo+rhi)/2,(tlo+thi)/2
    slope,off,u,v=local_data(alo,ahi)
    hmid=u*a+v*(1-a)
    j,k=(r,ONE) if reverse else (ONE,r)
    ca=[(slope,off,Q(0))]+[(q,Q(0),l) for q,l in coeffs()]
    cb=[(-C,C,Q(0))]+[(-q,q,l) for q,l in coeffs()]
    aa,ab,ac=min(ca,key=lambda p:p[0]*a+p[1]+p[2]*t*j*hmid)
    ba,bb,bc=min(cb,key=lambda p:p[0]*a+p[1]+p[2]*t*k*hmid)
    A=aa*a+ab+ac*t*j*hmid
    B=ba*a+bb+bc*t*k*hmid
    y=max(Q(1,SCALE),root(k*B/(j*A)))
    sign=1 if direction==0 else -1
    if certificate is None:
        inv_w,nu,beta=V,NU,BETA
        eta=eta_bound(alo,direction)
        lower_fiber=fiber_low
        shift_a,shift_b=Q(0),Q(0)
    else:
        inv_w,nu,beta=certificate.V,certificate.NU,certificate.BETA
        eta=certificate.eta(alo) if direction==0 else Q(0)
        lower_fiber=certificate.fiber
        shift_a,shift_b=certificate.shift(alo)
    plus=inv_w-1+y
    minus=inv_w-1+1/y
    fiber=eta*lower_fiber(alo,ahi,rlo,tlo,reverse) if eta else Q(0)
    gap=ONE
    for x in (alo,ahi):
        H=u*x+v*(1-x)
        d=nu*sign-(2-inv_w)*(2*x-1)
        for z in (rlo,rhi):
            j,k=(z,ONE) if reverse else (ONE,z)
            A=aa*x+ab+ac*thi*j*H
            B=ba*x+bb+bc*thi*k*H
            base=(1+z)/beta+d*(j-k)-minus*k*B+sign*(shift_a*j+shift_b*k)
            val=base+fiber*j-plus*j*A
            gap=min(gap,val)
    return gap


def check_fiber_planes():
    for t,k in [(HALF,Q(192,1000)),(Q(3,4),Q(402,1000))]:
        for i in range(int(400*t)):
            low,high=Q(i,400),Q(i+1,400)
            peak=max(low,min(HALF,high))
            assert (t-low)*entropy(peak).hi <= k*(1-low)

def check(certificate=None):
    starts=[HALF]+[c for c,_ in CUTS]+[ONE] if certificate is None else certificate.BREAKS
    count=0
    for direction in (1,0):
        for reverse in (True,False):
            pending=[(a,b,Q(0),ONE,Q(0),ONE,0) for a,b in zip(starts,starts[1:])]
            leaves,depth_max,margin=0,0,ONE
            while pending:
                box=pending.pop()
                alo,ahi,rlo,rhi,tlo,thi,depth=box
                gap=box_gap(*box[:-1],direction,reverse,certificate)
                if gap>0:
                    leaves+=1
                    depth_max=max(depth_max,depth)
                    margin=min(margin,gap)
                    continue
                if depth>=36:raise ValueError(('unresolved box',box,direction,reverse,gap))
                spans=[3*(ahi-alo),rhi-rlo,(thi-tlo)*(1 if direction==0 else Q(1,2))]
                idx=2*max(range(3),key=spans.__getitem__)
                l,u=box[idx:idx+2]; m=(l+u)/2
                low=list(box); high=list(box)
                low[idx+1]=high[idx]=m
                low[-1]=high[-1]=depth+1
                pending.extend((tuple(low),tuple(high)))
            print('direction',direction,'reverse',reverse,'leaves',leaves,'depth',depth_max,'floor(1e12 gap)',(margin*10**12).__floor__(),flush=True)
            count+=leaves
    print('total boxes',count)


if __name__=='__main__':
    verify_lines(ALL_LINES)
    assert log(Q(2)).hi<LOG2_HI and (2*PHI_LOW-1)**2<5
    print('slope certificates (k,ell)',[(str(k),str(l)) for k,l in coeffs()],flush=True)
    check_fiber_planes()
    check()
    print('PASS beta', BETA)
