"""Independent closed-interval checks. Decimal elementary results expanded on both sides."""

from decimal import Decimal as Dec, getcontext
from functools import lru_cache

getcontext().prec = 46


def num(x):
    return x if isinstance(x, Dec) else Dec(str(x))


class I:
    def __init__(self, a, b=None):
        self.lo = num(a)
        self.hi = self.lo if b is None else num(b)
        assert self.lo <= self.hi

    def __add__(a, b):
        b = box(b)
        return wide(a.lo + b.lo, a.hi + b.hi)

    __radd__ = __add__

    def __neg__(a):
        return I(-a.hi, -a.lo)

    def __sub__(a, b):
        return a + -box(b)

    def __rsub__(a, b):
        return box(b) + -a

    def __mul__(a, b):
        b = box(b)
        p = [x * y for x in (a.lo, a.hi) for y in (b.lo, b.hi)]
        return wide(min(p), max(p))

    __rmul__ = __mul__

    def __truediv__(a, b):
        b = box(b)
        assert b.lo > 0 or b.hi < 0
        return a * wide(1 / b.hi, 1 / b.lo)

    def __rtruediv__(a, b):
        return box(b) / a

    def __repr__(a):
        return f"[{a.lo:.15g}, {a.hi:.15g}]"


def box(x):
    return x if isinstance(x, I) else I(x)


def wide(a, b):
    return I(a.next_minus(), b.next_plus())


def ln(x):
    x = box(x)
    assert x.lo > 0
    return wide(x.lo.ln(), x.hi.ln())


def root(x):
    return wide(x.lo.sqrt(), x.hi.sqrt())


def power(x, n):
    if n == 0:
        return I(1)
    if n == 1:
        return x
    y = power(x, n // 2)
    return y * y * x if n % 2 else y * y


@lru_cache(maxsize=20000)
def hpnt(x):
    if x == 0 or x == 1:
        return I(0)
    v = I(x)
    return -v * ln(v) - (1 - v) * ln(1 - v)


def h(x):
    x = box(x)
    assert 0 <= x.lo <= x.hi <= 1, x
    a, b = hpnt(x.lo), hpnt(x.hi)
    return I(min(a.lo, b.lo), ln2.hi if x.lo <= Dec(".5") <= x.hi else max(a.hi, b.hi))


def hp(x):
    return ln((1 - x) / x)


ln2 = ln(2)
