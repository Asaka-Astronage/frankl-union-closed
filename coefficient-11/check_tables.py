"""Certify the four trace cell logarithms for the coefficient 11 normal form."""
from fractions import Fraction
from functools import cache


SCALE = 1 << 14


@cache
def lower_log2(value):
    """floor(SCALE * log2(value)), by exact integer exponentiation."""
    return (value ** SCALE).bit_length() - 1


def check(n_min=26, n_max=61, coefficient=11):
    target = Fraction(coefficient - 2, 2 * (coefficient - 1))
    r, t = target.numerator, target.denominator
    tested = 0
    smallest = None
    for n in range(n_min, n_max + 1):
        for rows in range(10 * n - 12, coefficient * n + 1, 2):
            s = rows - n + 4
            a = rows // 2 - n + 4
            if t * a <= r * s:
                continue
            denom = t * a
            blank = denom - r * s
            for b in (a, a - 1):
                for d in range(max(1, a + b - s + 1), min(a, b)):
                    if t * (b - d) <= r * (s - a):
                        continue
                    cells = s - a - b + d, b - d, a - d, d
                    assert min(cells[1:3]) >= d
                    both_absent = denom - r * (a + b - d)
                    h = both_absent * (denom - both_absent)
                    x = r * a * (denom - r * a)
                    y = r * b * (denom - r * b)
                    weights = h - blank * denom, x - h, y - h, h - x - y
                    # For a negative coefficient, use a strict upper bound for log.
                    lower = sum(w * (lower_log2(k) + (w < 0))
                                for k, w in zip(cells, weights))
                    assert lower > 0, (n, rows, cells, lower)
                    gap = Fraction(lower, SCALE * denom ** 2)
                    record = (gap, n, rows, cells)
                    if smallest is None or record < smallest:
                        smallest = record
                    tested += 1
    assert smallest is not None
    print(f"tested={tested} certified minimum lower bound (bits)={smallest}")


if __name__ == "__main__":
    check()
