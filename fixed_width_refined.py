"""Finite rational certificate for the additional conditional entropy constraint."""
from fractions import Fraction as Q
from math import isqrt
from fixed_width_exponent import HALF, ONE, LINES, active_line, entropy, envelope_segments, log, verify_lines

EXTRA = [(Q(x,1000), Q(s,10**6), Q(t,10**6)) for x,s,t in [
    (695,338589,28641), (715,322957,39665), (735,304892,52767),
    (755,283899,68412), (785,245430,98057), (890,-29255,330906),
]]
EXTENDED = LINES + EXTRA

W = Q(129,250)
BETA = Q(1329,500)  # 2.658
LIMIT = W/BETA
C = LINES[0][1]
K = Q(1381,4000)   # .34525
ELL = Q(1,25)


def tangent(a):
    # h(a) <= log(4) - a*log(3).
    return Q(13863,10000) - Q(10986,10000)*a


def check_input_bounds():
    assert log(Q(4)).hi < Q(13863,10000)
    assert log(Q(3)).lo > Q(10986,10000)
    knots = {Q(0), HALF, ONE}
    for lo, hi, i in envelope_segments():
        knots.update((lo,hi))
    for q in sorted(knots):
        _, s, t = LINES[active_line(q)]
        assert s*q+t <= K*q + ELL*entropy(q).lo
    print('V(q) <= K*q + h(q)/25: all', len(knots), 'knots passed')
    assert C/2 < LIMIT


def right_bound(a, r, kind):
    return C*(1-a) if kind == 0 else K*(1-a)+ELL*r*tangent(a)


def check_box(alo, ahi, rlo, rhi):
    a, r = (alo+ahi)/2, (rlo+rhi)/2
    _, slope, offset = EXTENDED[active_line(a,EXTENDED)]
    first = slope*a+offset
    kind = min((0,1), key=lambda j: right_bound(a,r,j))
    ratio = r*right_bound(a,r,kind)/first
    scale = 100000
    y = Q(max(1,isqrt((ratio*scale**2).__floor__())),scale)
    u, v = 1-W+W*y, 1-W+W/y
    return min(
        LIMIT*(1+t) - (2*W-1)*(2*b-1)*(1-t) - u*(slope*b+offset)
        - v*t*right_bound(b,t,kind)
        for b in (alo,ahi) for t in (rlo,rhi)
    )


def check_square():
    pending = [(HALF, ONE, Q(0), ONE, 0)]
    leaves, depth_max, margin = 0, 0, ONE
    while pending:
        alo, ahi, rlo, rhi, depth = pending.pop()
        gap = check_box(alo,ahi,rlo,rhi)
        if gap > 0:
            leaves += 1
            depth_max = max(depth, depth_max)
            margin = min(margin, gap)
            continue
        if depth >= 30:
            raise ValueError(('unresolved box',alo,ahi,rlo,rhi,gap))
        if (ahi-alo)*2 >= rhi-rlo:
            mid = (alo+ahi)/2
            pending.extend([(alo,mid,rlo,rhi,depth+1),(mid,ahi,rlo,rhi,depth+1)])
        else:
            mid = (rlo+rhi)/2
            pending.extend([(alo,ahi,rlo,mid,depth+1),(alo,ahi,mid,rhi,depth+1)])
    print('rational box certificate: leaves =', leaves, 'max depth =', depth_max)
    print('minimum corner surplus =', margin)


if __name__ == '__main__':
    verify_lines(EXTENDED)
    check_input_bounds()
    check_square()
    print('PASS: beta =',BETA,'w =',W)
