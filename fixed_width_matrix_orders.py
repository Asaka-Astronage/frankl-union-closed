"""One-dimensional piecewise quadratic certificate for exchanging the two orders."""
from fractions import Fraction as Q
from itertools import pairwise
from fixed_width_exponent import HALF, ONE, LINES, envelope_segments, minimum_quadratic, verify_lines
from fixed_width_fiber import ALL_LINES

V=Q(47,25)
NU=-Q(3,100)
BETA=Q(271,100)
RATIO=Q(4236,1000)
WEIGHT=Q(207,1000)
CUT=Q(61,100)
CAP=Q(16,1000)
SLOPE=Q(9,100)
END=Q(80,100)
USED=[l for l in ALL_LINES if l[0] in {0,Q(68,100),Q(73,100),Q(77,100),Q(81,100),Q(87,100),Q(93,100),Q(97,100)}]


def shift(a):
    return max(Q(0),min(CAP,SLOPE*(END-a)))


def check(beta=BETA,lines=USED,verbose=True):
    pieces=envelope_segments(lines)
    knots=sorted({x for a,b,_ in pieces for x in (a,b)}|{CUT,END-CAP/SLOPE,END})
    worst=None
    for late in (False,True):
        sign=1 if late else -1
        for lo,hi in pairwise(knots):
            mid=(lo+hi)/2
            _,s,t=min(lines,key=lambda row:row[1]*mid+row[2])
            weight=WEIGHT if late and mid>=CUT else Q(0)
            assert V-1-weight*RATIO >=0
            def entries(a):
                A=s*a+t
                B=LINES[0][1]*(1-a)
                bias=(2-V)*(2*a-1)
                x=1/beta+sign*(NU+shift(a))-bias-(V-1-weight*RATIO)*A-weight
                y=1/beta-sign*NU+bias-(V-1)*B
                return x,y,A*B
            def det(a):
                x,y,z=entries(a)
                return x*y-z
            diagonal=min(*entries(lo)[:2],*entries(hi)[:2])
            determinant=minimum_quadratic(det,lo,hi)
            val=min(diagonal,determinant)
            if worst is None or val<worst[0]:worst=(val,late,lo,hi)
            if verbose:
                print(int(late),lo,hi,(10**6*diagonal).__floor__(),(10**9*determinant).__floor__())
    return worst


if __name__=='__main__':
    assert (RATIO-2)**2<5
    verify_lines(USED)
    print('late, interval endpoints, floor(1e6 minimum diagonal), floor(1e9 minimum determinant)')
    worst=check()
    print('minimum exact margin',worst)
    assert worst[0]>0
    print('PASS beta',BETA)
