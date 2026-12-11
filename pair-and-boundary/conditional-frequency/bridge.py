"""Rational enclosures for the trace constants and exact checks on the star completion."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, isqrt
import json
from pathlib import Path


def small_ln(x):
    # 1 <= x <= 2. Bound the positive tail of the atanh series geometrically.
    t = (x-1)/(x+1)
    lo = 2*sum(t**(2*i+1)/(2*i+1) for i in range(32))
    return lo, lo+2*t**65/(65*(1-t*t))


def log2_inverse(p):
    value = 1/p
    shift = value.numerator.bit_length()-value.denominator.bit_length()
    if value < 2**shift:
        shift -= 1
    lo, hi = small_ln(value/(2**shift))
    a,b = small_ln(Q(2))
    return shift+lo/b, shift+hi/a


def constants(u):
    q,b,c,z = Q(1,4), Q(3,4)-u, Q(3,4)-u, 2*u-Q(3,4)
    P = (q,b,c,z)
    R = (q*q,b*(b+2*q),c*(c+2*q),2*z-z*z+2*b*c)
    scale = 10**24
    floor = isqrt(5*scale**2)
    g0 = (1+Q(floor,scale))*(1-u)/2
    g1 = (1+Q(floor+1,scale))*(1-u)/2
    low,high = 0,0
    for p,r in zip(P,R):
        a,b = log2_inverse(p)
        cl = p+min((r-p)/(1-g0),(r-p)/(1-g1))
        ch = p+max((r-p)/(1-g0),(r-p)/(1-g1))
        low += min(a*cl,b*cl)
        high += max(a*ch,b*ch)
    floor6 = low*10**6//1
    assert high*10**6 < floor6+1
    return [f'{floor6//10**6}.{floor6%10**6:06d}',
            f'{(floor6+1)//10**6}.{(floor6+1)%10**6:06d}']


def star_formula(t,a):
    exclusive = 2**t-1-t-comb(t,2)
    size = 2**a+2*exclusive+1
    missing = (2**(t-3)-1) + 2**(a-3)
    return [2**a,exclusive,exclusive,1], size, size-missing


def small_star(t,a):
    triples = list(combinations(range(t),3))
    m = len(triples)
    full = (1<<m)-1
    stars = [sum(1<<j for j,row in enumerate(triples) if i in row) for i in range(t)]
    x,y = 1<<(2*m),2<<(2*m)
    top = x|y|full|(full<<m)
    generators = [top]+[x|full|(s<<m) for s in stars]+[y|s|(full<<m) for s in stars]
    generators += [s|(s<<m) for s in stars[:a]]
    rows = {0}
    for generator in generators:
        rows.update(v|generator for v in tuple(rows))
    counts = [sum((int(bool(v&x))+2*int(bool(v&y)))==j for v in rows) for j in range(4)]
    maximum = max(sum((v>>i)&1 for v in rows) for i in range(2*m+2))
    assert (counts,len(rows),maximum)==star_formula(t,a)
    assert all(v|w in rows for v in rows for w in rows)


def main():
    intervals = {str(u):constants(Q(u)) for u in ['0.3851','0.3852','0.39','0.40']}
    lower, upper = map(Q, intervals['0.3852'])
    low_log, high_log = log2_inverse(Q(204,10000))
    exponent_min, exponent_max = 1-high_log/lower, 1-low_log/upper
    assert Q('0.973215') < exponent_min < exponent_max < Q('0.973216')
    assert Q('204.033979') < lower-high_log and upper-low_log < Q('204.033981')
    # 1 - phi*(1-u) < .005233, by squaring a lower bound for sqrt(5).
    assert (2*(1-Q('0.005233'))/(1-Q('0.3852'))-1)**2 < 5
    assert Q('0.005233')/(1-exponent_max) < Q('0.2')
    for t,a in [(5,3),(6,3),(7,4),(8,5)]:
        small_star(t,a)
    counts,size,maximum = star_formula(300,199)
    assert 4*counts[0] <= size and 100*maximum>93*size and 16*maximum<15*size
    Path('bridge.json').write_text(json.dumps(dict(
        threshold_intervals=intervals,joint_exponent_interval=['0.973215','0.973216'],
        log_joint_count_interval=['204.033979','204.033981'],completion_counts=counts,completion_size=size,
        completion_max_numerator=maximum,materialized_parameters=[[5,3],[6,3],[7,4],[8,5]]
    ),indent=2)+'\n')


if __name__=='__main__':
    main()
