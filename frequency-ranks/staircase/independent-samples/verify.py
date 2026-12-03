"""Verify the r-sample multipliers and b*(k) comparisons using rational bounds."""

from fractions import Fraction
from functools import cache
from pathlib import Path
from runpy import run_path


HERE = Path(__file__).resolve().parent
BASELINE = run_path(str(HERE.parent / "threshold" / "lower_certificate.py"))
entropy = BASELINE["entropy"]
ln_bounds = BASELINE["ln_bounds"]
ln2_low, ln2_high = BASELINE["LN2"]
first_possible_m = cache(BASELINE["first_possible_m"])
certify_old = BASELINE["certify"]


def root_bounds(decreasing):
    """Bracket a zero of a decreasing function on [0, 1]."""
    low, high = Fraction(0), Fraction(1)
    assert decreasing(low) > 0 and decreasing(high) < 0
    for _ in range(48):
        mid = (low + high) / 2
        if decreasing(mid) >= 0:
            low = mid
        else:
            high = mid
    return low, high


def entropy_ratio(p, q):
    numerator_low, numerator_high = entropy(p)
    denominator_low, denominator_high = entropy(q)
    assert denominator_low > 0
    return numerator_low / denominator_high, numerator_high / denominator_low


@cache
def threshold_bounds(r):
    return root_bounds(lambda u: (1 - u)**r - u)


def kappa_bounds(r, t):
    assert r >= 2 and 0 < t < 1
    survival = (1 - t)**r
    if survival >= t:
        return entropy_ratio(survival, t)
    low, high = threshold_bounds(r)
    return ((1 - t) / (1 - low))**(r - 1), ((1 - t) / (1 - high))**(r - 1)


@cache
def half_crossing(t):
    """Return the first r >= 2 with (1-t)**r <= 1/2."""
    assert 0 < t < Fraction(1, 2)
    r = 2
    while (1 - t)**r > Fraction(1, 2):
        r += 1
    return r


@cache
def best_samples(t):
    """Return the optimal sample count and a rational multiplier interval.

    A multiplier at most 1 gives no size bound. In the branch above 1,
    entropy is maximized at one of the two integers straddling the half crossing.
    """
    crossing = half_crossing(t)
    candidates = [r for r in (crossing - 1, crossing) if (1 - t)**r >= t]
    r = min(candidates, key=lambda trial: abs((1 - t)**trial - Fraction(1, 2)))
    return r, (Fraction(1), Fraction(1)) if r == 1 else kappa_bounds(r, t)


@cache
def half_mixing(r):
    """Return a rational u below the exact half crossing and u*kappa_r(u)."""
    u, _ = root_bounds(lambda p: (1 - p)**r - Fraction(1, 2))
    assert 0 < u < Fraction(1, 2) and (1 - u)**r >= Fraction(1, 2)
    return u, u * kappa_bounds(r, u)[0]


def projection_excludes(h, m, multiplier):
    if multiplier <= 1:
        return False
    head_patterns = 1 << h
    v_low = multiplier * h * head_patterns * ln2_low / (head_patterns - 1)
    v_high = multiplier * h * head_patterns * ln2_high / (head_patterns - 1)
    return (multiplier - 1) * ln_bounds(m)[0] > v_high - 1 - ln_bounds(v_low)[0]


def simple_excludes(h, m, multiplier):
    return multiplier > 1 and (multiplier - 1) * ln_bounds(m)[0] > multiplier * h * ln2_high


def certify(k, b, method):
    if method == "old":
        return certify_old(k, b)
    h = k - 1
    head_patterns = 1 << h
    m = first_possible_m(h, b)
    if m is None or m > 1 << (h + b):
        return True
    t = Fraction(b, head_patterns + b + 1)
    if method == "simple_old":
        return t < Fraction(1, 4) and simple_excludes(h, m, entropy_ratio(Fraction(1, 4), t)[0])
    _, (multiplier, _) = best_samples(t)
    if method == "simple_r":
        return simple_excludes(h, m, multiplier)
    if projection_excludes(h, m, multiplier):
        return True
    if method == "r":
        return False
    assert method == "combined"
    # Previously certified finite ranges. These two inputs come from the reports.
    if (k == 5 and b <= 8) or (k == 6 and b <= 11):
        return True
    if certify_old(k, b):
        return True
    # Head-normalized Reimer bound of fk_b6_lower, valid for any h.
    if ln_bounds(m)[0] >= (h + 2 * b * t) * ln2_high:
        return True
    crossing = half_crossing(t)
    dyadic_crossing = 1 << (crossing - 1).bit_length()
    for r in (dyadic_crossing, crossing):
        u, numerator_low = half_mixing(r)
        assert u <= t
        if projection_excludes(h, m, numerator_low / t):
            return True
    return False


def lower_bound(k, method):
    for b in range(1, 1 << (k - 1)):
        if not certify(k, b, method):
            return b
    raise RuntimeError(f"No stopping point for k={k}, {method}")


def fixed_decimal(value, places, upper=False):
    scale = 10**places
    scaled = value * scale
    integer = scaled.__ceil__() if upper else scaled.__floor__()
    whole, remainder = divmod(integer, scale)
    return f"{whole}.{remainder:0{places}d}"


def main():
    print("k  old   r  combined   simple_old  simple_r  r_at_last_b  kappa_r_at_last_b")
    rows = []
    for k in range(5, 13):
        row = tuple(lower_bound(k, method) for method in ("old", "r", "combined", "simple_old", "simple_r"))
        rows.append(row)
        b = row[1] - 1
        t = Fraction(b, (1 << (k - 1)) + b + 1)
        r, (low, high) = best_samples(t)
        print(f"{k:2d} {row[0]:4d} {row[1]:3d} {row[2]:9d} {row[3]:12d} {row[4]:9d} {r:12d}",
              f"[{fixed_decimal(low, 6)}, {fixed_decimal(high, 6, upper=True)}]")
    assert rows == [
        (6, 6, 9, 5, 5), (9, 9, 12, 7, 7), (14, 14, 14, 9, 10), (25, 25, 25, 15, 18),
        (42, 42, 42, 26, 31), (72, 74, 74, 48, 56), (128, 131, 131, 89, 103),
        (233, 236, 236, 165, 189),
    ]

    print("\nk   b   best_r  kappa interval          log2(M) upper bound")
    neon_cases = [(5, 8), (6, 9), (6, 10), (6, 12), (6, 14), (6, 16),
                  (7, 14), (7, 18), (7, 22), (7, 26), (8, 25), (8, 35),
                  (8, 45), (10, 80), (10, 100), (12, 250)]
    for k, b in neon_cases:
        t = Fraction(b, (1 << (k - 1)) + b + 1)
        r, (low, high) = best_samples(t)
        assert low > 1
        size_upper = (k - 1) * low / (low - 1)
        print(f"{k:2d} {b:3d} {r:7d}  [{fixed_decimal(low, 6)}, {fixed_decimal(high, 6, upper=True)}]"
              f"      {fixed_decimal(size_upper, 6, upper=True)}")

    low, high = threshold_bounds(3)
    assert Fraction(317672, 10**6) < low <= high < Fraction(317673, 10**6)
    # At t=2/5, the law with X=5/8 with probability 24/25 and X=0 otherwise
    # has mean 3/5 and a rigorously smaller ratio than the constant law X=3/5.
    _, mixture_high = entropy_ratio(Fraction(25, 64), Fraction(5, 8))
    constant_low, _ = entropy_ratio(Fraction(9, 25), Fraction(3, 5))
    assert Fraction(24, 25) * mixture_high < constant_low


if __name__ == "__main__":
    main()
