"""Rational entropy budget for exchanging the two blocks of coordinates."""
from fractions import Fraction as Q
from functools import lru_cache
import sys
from fixed_width_exponent import HALF, ONE
import fixed_width_fiber as original

BETA=Q(67,25)
V=Q(1904,1000)
NU=-Q(10,1000)
CUTS=[(Q(62,100),Q(36,1000)),(Q(66,100),Q(11,1000)),(Q(70,100),Q(19,1000))]
# (left endpoint in hundredths, early-to-late entropy transfer in millionths)
SHIFTS=[(50,0,0),(62,710,0),(64,1510,0),(66,2340,0),(68,2510,0),
        (70,2900,0),(72,1560,780),(74,600,0),(76,0,0),(92,10000,0)]
BREAKS=sorted({HALF,ONE}|{c for c,_ in CUTS}|{Q(x,100) for x,_,_ in SHIFTS})
SLOPES=[(70,27),(85,41),(100,53),(110,60),(120,67),(131,75),(141,81),
        (152,87),(162,92),(172,98),(182,103),(193,108),(202,111),(212,115),(216,117)]


def eta(a):
    return sum(weight for cut,weight in CUTS if cut<=a)


def shift(a):
    _,s,t=max(row for row in SHIFTS if Q(row[0],100)<=a)
    return Q(s,10**6),Q(t,10**6)


@lru_cache(None)
def planes():
    count=2048
    slopes=[(Q(s,100),Q(t,100)) for s,t in SLOPES]
    intercept=[-s for s,t in slopes]
    for i in range(count):
        lo,hi=Q(i,count),Q(i+1,count)
        peak=min(hi,max(lo,HALF))
        h=original.h_high(peak)
        lo2,hi2=lo*lo,hi*hi
        h2=min(original.h_low(lo2),original.h_low(hi2))
        # Lower affine functions of u, valid for every mean in [lo,hi].
        p=original.PHI_LOW*lo-1
        q=2*lo-1
        constant=h2-2*hi*h
        vertices=[Q(0),h]
        if p!=q:
            crossing=constant/(p-q)
            if 0<crossing<h:
                vertices.append(crossing)
        for u in vertices:
            val=max(p*u,constant+q*u)
            for j,(s,t) in enumerate(slopes):
                intercept[j]=min(intercept[j],val-s*hi-t*u)
    return [(s,t,original.down(c)) for (s,t),c in zip(slopes,intercept)]


def fiber(alo,ahi,rlo,tlo,reverse):
    fallback=original.fiber_low(alo,ahi,rlo,tlo,reverse)
    w=tlo*(rlo if reverse else 1)
    e=w*original.h_low(ahi)
    if e==0:
        return fallback
    return max(fallback,*(t+(s*alo+c)/e for s,t,c in planes()))


def prepare():
    original.ALL_LINES=original.ALL_LINES+[(Q(x,10000),Q(s,10**6),Q(t,10**6)) for x,s,t in [
        (9900,-3295623,3498985),(9950,-5884392,6069627),(9980,-12224265,12389817),
        (9995,-36401369,36543828),(9999,-131909947,132032438)]]
    original.verify_lines(original.ALL_LINES)
    original.check_fiber_planes()
    assert original.log(Q(2)).hi<original.LOG2_HI and (2*original.PHI_LOW-1)**2<5


if __name__=='__main__':
    prepare()
    print('fiber planes: slope in mean, slope in cell entropy, certified intercept')
    for s,t,c in planes():
        assert c<=-s
        print(s,t,c)
    original.check(sys.modules[__name__])
    print('PASS beta',BETA)
