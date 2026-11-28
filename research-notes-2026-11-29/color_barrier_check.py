"""Integer enclosures for the three-colour entropy obstruction, in bits."""
from fractions import Fraction as Q
from functools import lru_cache

scale = 1 << 17


@lru_cache(None)
def log_interval(k):
    floor = (k**scale).bit_length() - 1
    # A power of two has no rounding error.
    return Q(floor, scale), Q(floor + (k & (k-1) != 0), scale)


def entropy_interval(p):
    n, d = p.numerator, p.denominator
    assert 0 < n < d
    dl, du = log_interval(d)
    nl, nu = log_interval(n)
    ml, mu = log_interval(d-n)
    return dl-p*nu-(1-p)*mu, du-p*nl-(1-p)*ml


def verify():
    t, a = Q(21, 67), Q(59, 138)
    assert (2*t + a*t + 1-a)/3 == Q(4, 9)
    t2 = 1-(1-t)**2
    assert t2 > Q(1, 2)
    h1lo, h1hi = entropy_interval(t)
    h2lo, h2hi = entropy_interval(t2)
    same_hi = h2hi/h1lo*(2+a*a)/(2+a)
    cross_hi = h2hi/h1lo*(1+2*a)/(2+a)
    assert same_hi < 1 and cross_hi < Q(17, 20)
    return same_hi, cross_hi


if __name__ == "__main__":
    same, cross = verify()
    print("Certified upper bounds, same / distinct colours:", same, cross)
