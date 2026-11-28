"""Independent certificate for all real coefficients 10 < C <= 47.

Checks the hardest threshold at each exact realized M/n. Uses natural
logarithms with rational lower and upper bounds from the atanh series.
"""
from fractions import Fraction
from functools import cache

MAX_COEFFICIENT = 47
LAST_N = 81
BITS = 38
SCALE = 1 << BITS


def normalized_log(t):
    """Enclose log(v) for t=(v-1)/(v+1), 0 <= t <= 1/3."""
    assert 0 <= t <= Fraction(1, 3)
    term = t
    total = Fraction(0)
    for j in range(15):
        total += 2 * term / (2 * j + 1)
        term *= t * t
    return total, total + 2 * term / (31 * (1 - t * t))


LOG2 = normalized_log(Fraction(1, 3))


@cache
def log_bounds(k):
    assert k >= 1
    exponent = k.bit_length() - 1
    unit = 1 << exponent
    lo, hi = normalized_log(Fraction(k - unit, k + unit))
    lo = SCALE * (exponent * LOG2[0] + lo)
    hi = SCALE * (exponent * LOG2[1] + hi)
    return lo.numerator // lo.denominator, -(-hi.numerator // hi.denominator)


def verify():
    # n>=82 follows from the one-bit bound (5) and monotonicity.
    n0 = LAST_N + 1
    exponent = Fraction(8 * (n0 - 4), 81)
    term = Fraction(1)
    total = term
    for k in range(1, 21):
        term *= exponent / k
        total += term
    assert total > Fraction(MAX_COEFFICIENT * n0, 2)
    assert Fraction(1, n0) < Fraction(8, 81)

    count = 0
    represented = 0
    minimum = None
    for n in range(27, n0):
        for m in range(10 * n + 2, MAX_COEFFICIENT * n + 1, 2):
            s = m - n + 4
            a = m // 2 - n + 4
            # At the exact coefficient C=m/n, p_C=r/t.
            r, t = m - 2 * n, 2 * (m - n)
            den = t * a
            blank = den - r * s
            assert blank > 0
            for b in (a, a - 1):
                # Required frequency after conditioning on the absence of x.
                needed = r * (s - a) // t + 1
                if n <= 28:  # The conditional family uses at most 14 points.
                    needed = max(needed, (s - a + 1) // 2)
                last = min(b - needed, a - 1, b - 1)
                first = max(1, a + b - s + 1)
                assert last >= first
                represented += last - first + 1
                # The analytic monotonicity lemma handles d <= floor(a*b/s).
                # Check its hypotheses throughout the integer interval.
                assert den - r * (a + b - last) <= r * b <= r * a < den / Fraction(2)
                assert min(a, b) - last >= last and s >= a + b
                for d in range(max(first, min(last, a * b // s)), last + 1):
                    k0, k1, k2, k3 = s - a - b + d, b - d, a - d, d
                    both = den - r * (a + b - d)
                    h = both * (den - both)
                    x = r * a * (den - r * a)
                    y = r * b * (den - r * b)
                    coeffs = h - blank * den, x - h, y - h, h - x - y
                    lower = sum(w * log_bounds(k)[w < 0] for k, w in
                                zip((k0, k1, k2, k3), coeffs))
                    assert lower > 0, (n, m, b, d, lower)
                    record = Fraction(lower, SCALE * den * den), n, m, (k0, k1, k2, k3)
                    if minimum is None or record < minimum:
                        minimum = record
                    count += 1
    print("checked boundary tables", count, "represented tables", represented)
    print("minimum certified lower bound (nats)", minimum)


if __name__ == "__main__":
    verify()
