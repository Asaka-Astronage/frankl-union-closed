"""Uniform 96-coordinate witness with exactly one actual survivor."""

from shared import h, log, bit, cond
from itertools import combinations


def main():
    d = 95
    top = (1 << d) - 1
    one = {0} | {1 << k for k in range(d)}
    zero = one | {(1 << k) | (1 << ((k + 1) % d)) for k in range(64)}
    family = {
        ((top ^ missing) << 1) | x
        for x, fibre in ((0, zero), (1, one))
        for missing in fibre
    }
    assert len(family) == 256 and all(x | y in family for x in family for y in family)
    columns = [{w for w in family if bit(w, i)} for i in range(d + 1)]
    assert all(not (x <= y or y <= x) for x, y in combinations(columns, 2))
    px = {w: 1 / 256 for w in family}
    et = cond(px, lambda w: w & 1, lambda w: w >> 1)
    maxe = max(h(len(s) / 256) for s in columns[1:])
    assert maxe < 0.295 and et > 0.35
    m = 5 / 8
    print(
        "family size, zero/one fibres, target conditional entropy, max exterior marginal entropy",
        len(family),
        len(zero),
        len(one),
        et,
        maxe,
    )
    for j in (3, 4, 6):
        a = 2.0**-j
        s = 1 / (2 * (1 - a))
        z = s * s + 2 * a * s * (1 - s)
        theta = (0.5 - z) / (s - z)
        Bcoef = -m * (1 - m) * log(5 / 3)
        print(
            "arity, theta, Xext at B=T=0, B and L coefficients",
            j,
            theta,
            (1 - theta) * (1 - 2 * a) * Bcoef,
            Bcoef,
            (1 - theta) * Bcoef,
        )


if __name__ == "__main__":
    main()
