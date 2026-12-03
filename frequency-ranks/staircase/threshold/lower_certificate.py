"""Exact integer/rational certificate for the incidence and iterated-entropy bounds."""
from fractions import Fraction as F
from functools import lru_cache


# Enclose ln(x) on [1,2] by the positive atanh series with explicit remainder.
# Round the argument endpoints to a dyadic grid to keep the powers small.
N = 13
SCALE = 1 << 52


@lru_cache(maxsize=10000)
def atanh_sum(z):
    square = z*z
    term = z
    value = F(0)
    for i in range(N):
        value += term/(2*i+1)
        term *= square
    return 2*value, 2*term/((2*N+1)*(1-square))


def unit_log(x):
    z = (x-1)/(x+1)
    v = z*SCALE
    low = v.numerator//v.denominator
    high = -(-v.numerator//v.denominator)
    a,_ = atanh_sum(F(low,SCALE))
    b,tail = atanh_sum(F(high,SCALE))
    return a,b+tail


LN2 = unit_log(F(2))


@lru_cache(maxsize=10000)
def ln_bounds(x):
    x = F(x)
    assert x > 0
    e = x.numerator.bit_length()-x.denominator.bit_length()
    p = F(2)**e
    if x < p:
        e -= 1
        p /= 2
    v = x/p
    assert 1 <= v < 2
    a,b = unit_log(v)
    result = a+min(e*LN2[0],e*LN2[1]), b+max(e*LN2[0],e*LN2[1])
    # Outward round the result (also shortens the later entropy ratios).
    return F((result[0]*SCALE).__floor__(),SCALE), F((result[1]*SCALE).__ceil__(),SCALE)


def entropy(p):
    a,b = ln_bounds(1/p)
    c,d = ln_bounds(1/(1-p))
    return p*a+(1-p)*c,p*b+(1-p)*d


def multiplier(t):
    assert 0 < t < 1
    p = t
    start = entropy(p)[1]
    best = F(1)
    while p < F(1,2) and p*p-3*p+1 > 0:
        p = 2*p-p*p
        best = max(best,entropy(p)[0]/start)
    return F((best*SCALE).__floor__(),SCALE)


def first_possible_m(h,b):
    C = 1 << h
    threshold = None
    for s in range(1,b+1):
        gain = b*(s-1)-(C+1)
        if gain <= 0: continue
        delta = s*(s-1)-(s-2)*(1<<(s-1))-1
        x = b*(1-delta)//gain+1
        m = max((1<<s)-1,(C+b+1)*(b+x)//b+1)
        if threshold is None or m < threshold: threshold = m
        if (1<<s)-1 >= threshold: break
    return threshold


def certify(k,b):
    h = k-1
    C = 1 << h
    m = first_possible_m(h,b)
    if m is None or m > 1 << (h+b): return True
    L = multiplier(F(b,C+b+1))
    if L <= 1: return False
    v0,v1 = (L*h*C*l2/(C-1) for l2 in LN2)
    bound = v1-1-ln_bounds(v0)[0]
    return (L-1)*ln_bounds(m)[0] > bound


if __name__ == '__main__':
    print('k  last_certified_b  first_unresolved_b')
    for k in range(5,13):
        b = 1
        while certify(k,b): b += 1
        print(k,b-1,b)
