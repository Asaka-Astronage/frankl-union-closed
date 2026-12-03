#!/usr/bin/env python3
"""
Rigorous (exact-rational interval arithmetic) certificate for the one-variable
facts used in Lemma 1.2 on m in (1/2, 1/phi]:

  F(q) = q*log(1-q)/log(1-q^2),   a = -log(1-q) > 0,  b = log(1+q) > 0,
  F = q*a/(a-b),   sign F'(q) = sign N(q),
  N(q) = a*(a-b) + q*a/(1+q) - q*b/(1-q).

Certified statements:
  (A) N(q) > 0           for q in [1/2, 3/4]      (F strictly increasing)
  (B) q*a - c*(a-b) > 0  for q in [3/4, 17/20]    with c = 1.23607 > sqrt(5)-1 = 2/phi
                                                  (so F(q) > 2/phi >= 2m)
  (C) N(q) < 0           for q in [17/20, 99/100] (F strictly decreasing)
  (D) q in [99/100, 1): handled analytically in PROOF.md; the three constants used
      there are also certified here.

No floating point is used in the certificate: endpoints are Fractions, rounded
outward to the grid 2^-PREC; log is enclosed by the atanh series with an explicit
geometric tail bound.
"""
from fractions import Fraction as Fr
import sys

PREC = 80
ONE = 1 << PREC


def dn(x):  # round down to grid
    return Fr((x.numerator * ONE) // x.denominator, ONE)


def up(x):  # round up to grid
    return Fr(-((-x.numerator * ONE) // x.denominator), ONE)


def _atanh_series(z, K):
    """enclosure of 2*atanh(z) for rational |z|<1: returns (lo, hi)"""
    s = Fr(0)
    zz = z * z
    p = z
    for k in range(K):
        s += p / (2 * k + 1)
        p *= zz
    rem = 2 * abs(p) / ((2 * K + 1) * (1 - zz))  # |tail| <= 2|z|^(2K+1)/((2K+1)(1-z^2))
    s *= 2
    if z >= 0:
        return s, s + rem
    return s - rem, s


_L2 = _atanh_series(Fr(1, 3), 60)  # log 2 = 2 atanh(1/3)
LOG2 = (dn(_L2[0]), up(_L2[1]))


def log_enc(x):
    """(lo, hi) with lo <= log(x) <= hi for a positive Fraction x"""
    assert x > 0
    k = 0
    y = x
    while y > Fr(4, 3):
        y /= 2
        k += 1
    while y < Fr(2, 3):
        y *= 2
        k -= 1
    lo, hi = _atanh_series((y - 1) / (y + 1), 30)
    if k >= 0:
        lo += k * LOG2[0]
        hi += k * LOG2[1]
    else:
        lo += k * LOG2[1]
        hi += k * LOG2[0]
    return dn(lo), up(hi)


class I:
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        if hi is None:
            hi = lo
        self.lo = dn(Fr(lo))
        self.hi = up(Fr(hi))
        assert self.lo <= self.hi

    def __add__(s, o):
        o = o if isinstance(o, I) else I(o)
        return I(s.lo + o.lo, s.hi + o.hi)

    __radd__ = __add__

    def __neg__(s):
        return I(-s.hi, -s.lo)

    def __sub__(s, o):
        o = o if isinstance(o, I) else I(o)
        return I(s.lo - o.hi, s.hi - o.lo)

    def __rsub__(s, o):
        return (-s) + o

    def __mul__(s, o):
        o = o if isinstance(o, I) else I(o)
        c = [s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi]
        return I(min(c), max(c))

    __rmul__ = __mul__

    def __truediv__(s, o):
        o = o if isinstance(o, I) else I(o)
        assert o.lo > 0
        c = [s.lo / o.lo, s.lo / o.hi, s.hi / o.lo, s.hi / o.hi]
        return I(min(c), max(c))

    def log(s):
        assert s.lo > 0
        return I(log_enc(s.lo)[0], log_enc(s.hi)[1])


def N_enc(q):
    a = -(1 - q).log()
    b = (1 + q).log()
    return a * (a - b) + q * a / (1 + q) - q * b / (1 - q)


C_UP = Fr(123607, 100000)  # > sqrt(5)-1
assert (C_UP + 1) ** 2 > 5


def B_enc(q):
    a = -(1 - q).log()
    b = (1 + q).log()
    return q * a - C_UP * (a - b)


def certify(fn, lo, hi, sign, h0, name):
    """adaptive subdivision; proves sign*fn > 0 on [lo,hi]"""
    lo, hi = Fr(lo), Fr(hi)
    stack = [(lo, hi)]
    n = 0
    worst = None
    minw = hi - lo
    while stack:
        x0, x1 = stack.pop()
        if x1 - x0 > h0:
            mid = (x0 + x1) / 2
            stack += [(x0, mid), (mid, x1)]
            continue
        v = fn(I(x0, x1))
        margin = v.lo if sign > 0 else -v.hi
        if margin > 0:
            n += 1
            minw = min(minw, x1 - x0)
            if worst is None or margin < worst[0]:
                worst = (margin, x0, x1)
        else:
            if x1 - x0 < Fr(1, 10 ** 9):
                print(f"[{name}] FAILED near q={float(x0):.9f}: enclosure [{float(v.lo):.3e},{float(v.hi):.3e}]")
                return False
            mid = (x0 + x1) / 2
            stack += [(x0, mid), (mid, x1)]
    print(f"[{name}] CERTIFIED sign={'+' if sign > 0 else '-'} on [{float(lo)},{float(hi)}]: "
          f"{n} boxes, min box width {float(minw):.2e}, worst margin {float(worst[0]):.4e} "
          f"at [{float(worst[1]):.6f},{float(worst[2]):.6f}]")
    return True


def main():
    ok = True
    ok &= certify(N_enc, Fr(1, 2), Fr(3, 4), +1, Fr(1, 256), "A: N>0 (F increasing)")
    ok &= certify(B_enc, Fr(3, 4), Fr(17, 20), +1, Fr(1, 256), "B: F>2/phi")
    ok &= certify(N_enc, Fr(17, 20), Fr(99, 100), -1, Fr(1, 256), "C: N<0 (F decreasing)")

    # (D) constants for the analytic tail q in [99/100,1), x = 1-q in (0, 1/100]:
    #   (1-q)N = x a (a-b) + q x a/(1+q) - q b
    #          <= x a^2 + x a - (99/100) log(199/100)
    #   x log^2 x and x log(1/x) are increasing on (0, e^-2], and 1/100 < e^-2 (since e^2 < 100)
    #   so  <= (1/100) log^2(100) + (1/100) log(100) - (99/100) log(199/100) < 0.
    L100 = I(100).log()
    L199 = I(Fr(199, 100)).log()
    tail = L100 * L100 / 100 + L100 / 100 - Fr(99, 100) * L199
    print(f"[D] tail bound (1/100)log^2(100)+(1/100)log(100)-(99/100)log(1.99) in "
          f"[{float(tail.lo):.6f},{float(tail.hi):.6f}]  (<0 required)")
    ok &= tail.hi < 0
    # e^2 < 100  <=>  2 < log 100
    ok &= L100.lo > 2
    print("[D] log(100) > 2:", L100.lo > 2)

    # also: enclosures of a few constants quoted in the review
    R_half = 4 * ((I(2).log()) - (2 * I(2).log() - Fr(3, 4) * I(3).log()))
    print(f"R(1/2) in [{float(R_half.lo):.12f},{float(R_half.hi):.12f}], log(27/16) = "
          f"{float(I(Fr(27,16)).log().lo):.12f}")
    print("ALL CERTIFIED" if ok else "CERTIFICATE FAILED")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
