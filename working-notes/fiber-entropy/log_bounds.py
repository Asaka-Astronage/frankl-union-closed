"""Emit floor(10^12 log j), certified by rational bounds for 1 <= j <= 1024."""
from fractions import Fraction

SCALE = 10**12


def log_interval(z):
    # log((1+z)/(1-z)); the geometric tail bounds all omitted denominators.
    term = z
    total = Fraction(0)
    for k in range(20):
        total += 2 * term / (2*k+1)
        term *= z*z
    return total, total + 2 * term / (41 * (1-z*z))


lo2, hi2 = log_interval(Fraction(1, 3))
for j in range(1, 1025):
    e = j.bit_length() - 1
    base = 1 << e
    lo, hi = log_interval(Fraction(j-base, j+base))
    low = (SCALE * (e*lo2 + lo)) // 1
    high = (SCALE * (e*hi2 + hi)) // 1
    assert low == high
    print(low)
