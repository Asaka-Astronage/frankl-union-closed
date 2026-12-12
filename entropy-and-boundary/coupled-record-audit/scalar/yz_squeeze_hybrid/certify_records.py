"""Outward interval dual check for the fully complemented, disclosed parity records."""

from shared import np, single_lp
from interval_arithmetic import I, Dec, h, ln, ln2
from functools import lru_cache


def pair_price(v, t):
    # On the nonzero-D cell, K=1 with probability t. E is zero on one
    # half of the draws, also on one third of the nonomitting split draws.
    mass = 1 - t / 4
    return (1 - v) * (
        mass * h((I(".5") - t / 4) / mass) - 3 * t / 4 * h(I(1) / 3) - (1 - t) * ln2
    )


def prepare(m, q):
    a0 = I(1) / 2**40
    v = (m / q) * (m / q)
    e = m * h(q) / q
    u = v * h(q * q)
    base = u - e
    t = 2 * m * q / (m + q)
    ik = (
        2 * h(m)
        - 2 * m * (1 - m) * ln2
        - u
        - v * (1 - q * q) * h(2 * q / (1 + q))
        - (1 - v) * h(t)
    )
    orient = 2 * (h(m) - e) - ik
    p2 = pair_price(v, t)
    ret = []
    hom = []
    for j in range(2, 42):
        a = I(1) / 2**j if j <= 40 else I(0)
        out = (
            v * h(q * q + 2 * a * q * (1 - q))
            + (1 - v) * (h(a * t) if j <= 40 else I(0))
            - e
            - h(a) / ln2 * orient
        )
        ho = h(m * m + 2 * a * m * (1 - m)) - h(m)
        if j == 2:
            out += p2
        if j == 41:
            # Uniform continuity for a <= 2^-41. The nonnegative orientation
            # debit can be dropped. The extra factor covers interval slack.
            out += 4 * h(a0)
            ho += h(a0)
        ret.append(out)
        hom.append(ho)
    cm = m * (1 - q) * ln(q / (1 - q))
    assert e.lo > Dec(".295")
    assert e.lo > Dec(".350") or (
        (h(I(".91") * q) / I(".91") - h(q)) / q + ln(I(".91"))
    ).hi < Dec(".158")
    return base, cm, ret, hom


def verify(pl, pr, mode, row_charge="0"):
    charge = Dec(row_charge)
    assert 0 <= charge <= 1
    m = I(1) - I(pl)
    qs = [
        I(v)
        for v in (
            ".639",
            ".650",
            ".655",
            ".67",
            ".676",
            ".681",
            ".6845",
            ".689",
            ".695",
            ".7",
            ".73",
            ".78",
            ".825",
            ".8499",
            ".8545",
            ".8553",
            ".85545",
        )
    ]
    data = [prepare(m, q) for q in qs if (m * h(q) / q).lo > Dec(".295")]
    ls = [I(1) / 2**j for j in range(2, 41)] + [I(0, Dec(2) ** -41)]
    d0 = h(m * m) - h(m)

    @lru_cache(maxsize=8192)
    def timing(tlo, thi):
        t = I(tlo, thi)
        r = 1 - t
        J = h(m * m + t * (m - m * m)) - h(m * m) - t * (h(m) - h(m * m))
        rows = []
        for idx, (bu, cm, F, H) in enumerate(data):
            if idx == 0:
                rows.append((d0, J + r * d0, H))
            rows.append((bu, r * cm, F))
            if mode == "joint":
                rows.append(
                    (
                        bu + t * (d0 - bu),
                        J + r * bu,
                        [x + t * (v - x) for x, v in zip(F, H)],
                    )
                )
        return rows

    def bound(lo, hi, tlo, thi):
        s = 1 - I(lo, hi)
        g = 2 * s - 1
        rows = []
        for base, common, ret in timing(tlo, thi):
            rows.append(
                [(f + (g - 2 * s * a) * common).hi for f, a in zip(ret, ls)]
                + [(base + g * common).hi]
            )
        coeff = [(1 - 2 * s * a / g).hi for a in ls] + [Dec(1)]
        n = len(rows)
        mat = np.c_[
            np.array(rows, dtype=float).T, np.array(coeff, float), -np.ones(len(coeff))
        ]
        rhs = np.zeros(len(coeff))
        if charge:
            # Row zero is the free homogeneous test in the E2 sensitivity model.
            mat = np.vstack((mat, np.r_[0, np.full(n-1, float(charge)), 0, 0]))
            rhs = np.r_[rhs, float(lo) - 1e-10]
        res = single_lp(
            np.r_[np.zeros(n + 1), 1],
            A_ub=mat,
            b_ub=rhs,
            A_eq=[np.r_[np.ones(n), 0, 0]],
            b_eq=[1],
            bounds=[(0, None)] * (n + 1) + [(None, None)],
        )
        assert res.success, res.message
        weights = [round(10**12 * max(0, x)) for x in res.x[:-2]]
        mul = round(10**12 * max(0, res.x[-2]))
        if res.fun >= 0 or not sum(weights):
            return None
        if charge * sum(weights[1:]) > lo * sum(weights):
            return None
        margin = max(
            (
                sum(I(w) * row[i] for w, row in zip(weights, rows) if w)
                + I(mul) * coeff[i]
            ).hi
            for i in range(len(coeff))
        )
        return margin / Dec(sum(weights)) if margin < 0 else None

    stack = [(Dec(pl), Dec(pr), Dec(0), Dec(1))]
    worst = Dec(-100)
    n = 0
    while stack:
        lo, hi, a, b = stack.pop()
        z = bound(lo, hi, a, b)
        if z is not None:
            n += 1
            worst = max(worst, z)
            continue
        assert max(hi - lo, b - a) > Dec("0.0000001"), (lo, hi, a, b)
        if (hi - lo) * 14 > b - a:
            mid = (lo + hi) / 2
            stack.extend([(lo, mid, a, b), (mid, hi, a, b)])
        else:
            mid = (a + b) / 2
            stack.extend([(lo, hi, a, mid), (lo, hi, mid, b)])
    print(
        "certified",
        mode,
        pl,
        pr,
        "boxes",
        n,
        "largest accepted upper",
        worst,
        flush=True,
    )


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser()
    parser.add_argument("--copied-only", action="store_true")
    parser.add_argument("--row-charge", default="0", help="E2 scalar cost of each construction row")
    parser.add_argument("--range", nargs=2, metavar=("LOW", "HIGH"))
    args = parser.parse_args()
    sequence = (
        [(".39115", ".392"), (".392", ".395"), (".395", ".400"), (".400", ".413052")]
        if args.copied_only
        else [
            (".389105", ".38913"),
            (".38913", ".3893"),
            (".3893", ".390"),
            (".390", ".392"),
            (".392", ".400"),
            (".400", ".413052"),
        ]
    )
    for lo, hi in ([args.range] if args.range else sequence):
        verify(lo, hi, "copied" if args.copied_only else "joint", args.row_charge)
