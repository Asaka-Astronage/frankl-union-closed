"""Rational certificates for the two conditional laws. No external dependencies."""
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import lru_cache
from itertools import pairwise

ONE = Q(1)
HALF = Q(1, 2)
W = Q(5113, 10000)
BETA = Q(661, 250)
LINES = [
    (Q(x, 1000), Q(s, 10**6), Q(t, 10**6))
    for x, s, t in [
        (0, 381967, 0),
        (680, 348947, 21515),
        (705, 331051, 33915),
        (720, 318686, 42726),
        (730, 309661, 49270),
        (745, 294798, 60234),
        (770, 265848, 82175),
        (810, 204845, 130439),
    ]
]


@dataclass(frozen=True)
class Interval:
    lo: Q
    hi: Q

    def __add__(self, other):
        other = interval(other)
        return Interval(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + -interval(other)

    def __rsub__(self, other):
        return interval(other) + -self

    def __mul__(self, other):
        other = interval(other)
        ends = [a*b for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(ends), max(ends))

    __rmul__ = __mul__


def interval(x):
    return x if isinstance(x, Interval) else Interval(Q(x), Q(x))


def log_near_one(x, terms=14):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    total = 2*sum(z**(2*j+1)/(2*j+1) for j in range(terms))
    remainder = 2*z**(2*terms+1)/((2*terms+1)*(1-z*z))
    return Interval(total, total + remainder)


@lru_cache(None)
def log(x):
    assert x > 0
    x = Q(x)
    power = 0
    while x < 1:
        x *= 2
        power -= 1
    while x >= 2:
        x /= 2
        power += 1
    return log_near_one(x) + power*log_near_one(Q(2))


def entropy(x):
    return -x*log(x) - (1-x)*log(1-x) if 0 < x < 1 else interval(0)


def scaled_floor(x, scale=10**6):
    return (x*scale).__floor__()


def verify_lines(lines=LINES):
    _, c, _ = LINES[0]
    assert (3-2*c)**2 < 5 and 3-2*c > 0
    print('x   slope*1e6 offset*1e6  floor(1e6 * [tangent at 1/2, tangent at 1, second derivative])')
    for x, s, t in lines[1:]:
        assert t > 0 and s + t > 0 and s*HALF + t >= c*HALF
        # Coefficients of the transformed numerator of F''' in ascending order.
        coeff = [14-27*s, 36-72*s-18*t, 30-69*s-33*t,
                 8-28*s-20*t, -4*(s+t)]
        assert all(k > 0 for k in coeff[:3]) and coeff[-1] < 0
        h, hp = entropy(x), log((1-x)/x)
        diag = (1-x)**2*log(1-x) + (1-x*x)*log(1+x)
        diag_prime = -2*(1-x)*log(1-x)-2*x*log(1+x)
        diag_second = 2*log((1-x)/(1+x))+2/(1+x)
        value = (s*x+t)*h - diag
        prime = s*h+(s*x+t)*hp-diag_prime
        second = 2*s*hp-(s*x+t)/(x*(1-x))-diag_second
        witness = [value+(HALF-x)*prime, value+(1-x)*prime, second]
        assert min(v.lo for v in witness) > 0
        print(x, s*10**6, t*10**6, *(scaled_floor(v.lo) for v in witness))


def active_line(x, lines=LINES):
    return min(range(len(lines)), key=lambda i: lines[i][1]*x+lines[i][2])


def envelope_segments(lines=LINES):
    points = {HALF, ONE}
    for i, (_, s, t) in enumerate(lines):
        for _, u, v in lines[:i]:
            cross = (v-t)/(s-u)
            if HALF < cross < ONE:
                points.add(cross)
    segments = []
    for left, right in pairwise(sorted(points)):
        i = active_line((left+right)/2,lines)
        if segments and segments[-1][2] == i:
            segments[-1] = (segments[-1][0], right, i)
        else:
            segments.append((left, right, i))
    return segments


def minimum_quadratic(func, left, right):
    # Interpolate in normalized t in [0,1] at 0, 1/2, 1.
    d0, dm, d1 = func(left), func((left+right)/2), func(right)
    qa = 2*(d1+d0-2*dm)
    qb = d1-d0-qa
    values = [d0,d1]
    if qa > 0 and 0 < -qb < 2*qa:
        values.append(d0-qb*qb/(4*qa))
    return min(values)


def verify_matrix(beta=BETA, weight=W, verbose=True):
    limit = weight/beta
    c = LINES[0][1]
    minima = []
    for left, right, i in envelope_segments():
        _, s, t = LINES[i]

        def entries(a):
            da = s*a+t
            db = c*(1-a)
            bias = (2*weight-1)*(2*a-1)
            return limit-bias-(1-weight)*da, limit+bias-(1-weight)*db, weight**2*da*db

        def det(a):
            u,v,cross_sq = entries(a)
            return u*v-cross_sq

        diagonal = min(*entries(left)[:2], *entries(right)[:2])
        determinant = minimum_quadratic(det, left, right)
        minima.append(min(diagonal, determinant))
        if verbose:
            print(i, left, right, scaled_floor(diagonal), scaled_floor(determinant, 10**9))
    return min(minima)


if __name__ == '__main__':
    verify_lines()
    print('matrix: piece, left, right, floor(1e6 * min diagonal), floor(1e9 * min determinant)')
    assert verify_matrix() > 0
    print('PASS: strict PSD margin on all pieces; beta =', BETA, 'w =', W)
