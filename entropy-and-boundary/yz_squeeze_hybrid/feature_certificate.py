"""Directed two-atom certificate for the psi-gated deletion comparison."""

from interval_arithmetic import I, Dec, h, ln
from functools import lru_cache
from decimal import localcontext, Inexact

m = I(".6")
rho = I(".91")
cut = Dec(".158")


@lru_cache(None)
def A(x):
    if x == 1:
        return I(0)
    return h(I(x)) / I(x)


@lru_cache(None)
def feature(x):
    return (h(rho * I(x)) / rho - h(I(x))) / I(x) + ln(rho)


def arange(l, r):
    return I(A(r).lo, A(l).hi)


def test(x0, x1, y0, y1):
    f0, f1 = feature(x0), feature(x1)
    g0, g1 = feature(y0), feature(y1)
    if g1.hi < cut:
        return Dec(1)

    def w(f, g):
        if g <= cut:
            return I(0)
        return (I(g) - cut) / (I(g) - f)

    weight = I(max(0, w(f0.lo, g0.lo).lo), min(1, w(f1.hi, g1.hi).hi))
    other = 1 - weight
    # Our box endpoints are dyadic subdivisions of short decimal inputs,
    # so their products below are exact at the working precision.
    ax = arange(x0, x1)
    ay = arange(y0, y1)
    with localcontext() as ctx:
        ctx.traps[Inexact] = True
        square_x = (x0 * x0, x1 * x1)
        square_y = (y0 * y0, y1 * y1)
        mixed = (x0 * y0, x1 * y1)
    xx = arange(*square_x)
    yy = arange(*square_y)
    xy = arange(*mixed)
    return (
        m * (weight * weight * xx + 2 * weight * other * xy + other * other * yy)
        - weight * ax
        - other * ay
    ).lo


def main():
    assert feature(Dec(".95")).hi < cut and feature(Dec(".96")).lo > cut
    x = Dec(".92")
    assert (m * A(x * x) - A(x)).lo > 0
    assert (I(".2") * (-ln(I(".005"))) - 1).lo > 0
    boxes = [tuple(map(Dec, (".005", ".92", ".95", "1")))]
    n = 0
    worst = Dec(100)
    while boxes:
        a, b, c, d = boxes.pop()
        l = test(a, b, c, d)
        if l > 0:
            n += 1
            worst = min(worst, l)
            continue
        assert max(b - a, d - c) > Dec("1e-9"), (a, b, c, d, l)
        if b - a > 10 * (d - c):
            mid = (a + b) / 2
            boxes.extend([(a, mid, c, d), (mid, b, c, d)])
        else:
            mid = (c + d) / 2
            boxes.extend([(a, b, c, mid), (a, b, mid, d)])
    print(
        "m >= .600, psi >= .158, e > 0: u > e; accepted mixed-support boxes",
        n,
        "weakest positive unnormalized endpoint",
        worst,
    )


if __name__ == "__main__":
    main()
