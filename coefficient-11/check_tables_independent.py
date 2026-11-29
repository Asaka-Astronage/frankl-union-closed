"""Recount the coefficient-11 trace tables using rational natural-log intervals."""

from fractions import Fraction
from functools import cache


SCALE = 1 << 60
TERMS = 16


def log_series(w):
    """Bound log((1+w)/(1-w)) for 0 <= w <= 1/3."""
    total = sum(2 * w ** (2 * j + 1) / (2 * j + 1) for j in range(TERMS))
    tail = 2 * w ** (2 * TERMS + 1) / ((2 * TERMS + 1) * (1 - w * w))
    return total, total + tail


LOG2 = log_series(Fraction(1, 3))


@cache
def log_interval(value):
    exponent = value.bit_length() - 1
    unit = 1 << exponent
    low, high = log_series(Fraction(value - unit, value + unit))
    low = SCALE * (low + exponent * LOG2[0])
    high = SCALE * (high + exponent * LOG2[1])
    return low.numerator // low.denominator, -(-high.numerator // high.denominator)


def check():
    count = 0
    least = None
    for n in range(26, 62):
        for m in range(10 * n - 12, 11 * n + 1, 2):
            total = m - n + 4
            a = m // 2 - n + 4
            tickets = 20 * a
            blanks = tickets - 9 * total
            if blanks <= 0:
                continue
            for y_frequency in (a, a - 1):
                for y_only in range((9 * (total - a)) // 20 + 1, y_frequency):
                    both = y_frequency - y_only
                    x_only = a - both
                    neither = total - y_only - x_only - both
                    if min(neither, y_only, x_only, both) <= 0:
                        continue
                    assert y_only >= both and x_only >= both
                    cells = neither, y_only, x_only, both
                    absent_both = blanks + 9 * neither
                    absent_x = absent_both + 9 * y_only
                    absent_y = absent_both + 9 * x_only
                    denominator = tickets * tickets
                    # Count ordered pairs of tickets by the bitwise OR of their traces.
                    mixed = (
                        absent_both**2,
                        absent_x**2 - absent_both**2,
                        absent_y**2 - absent_both**2,
                        denominator - absent_x**2 - absent_y**2 + absent_both**2,
                    )
                    assert sum(mixed) == denominator and min(mixed) >= 0
                    coefficients = tuple(9 * cell * tickets - mix for cell, mix in zip(cells, mixed))
                    lower = sum(weight * log_interval(cell)[int(weight < 0)]
                                for cell, weight in zip(cells, coefficients))
                    assert lower > 0, (n, m, cells, lower)
                    position = (n, m, cells)
                    if least is None or lower * least[1] < least[0] * denominator:
                        least = lower, denominator, position
                    count += 1
    assert count == 134_320 and least is not None
    lower, denominator, position = least
    print(count, Fraction(lower, SCALE * denominator), position)


if __name__ == "__main__":
    check()
