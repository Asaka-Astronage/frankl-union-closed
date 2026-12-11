"""Sharp scalar deletion wall, survivor sensitivity and alternative deletion tests."""

from shared import LN2, h, np, single_lp
from scipy.optimize import brentq, differential_evolution, minimize_scalar
from decimal import Decimal as D
from interval_arithmetic import I, h as ih


def feature(q):
    return (h(0.91 * q) / 0.91 - h(q)) / q + np.log(0.91)


def wall_at_q(q):
    return h(q) ** 2 / h(q * q), 1 - q * h(q) / h(q * q)


def qfit(m, e):
    return brentq(lambda q: m * h(q) / q - e, m, 1)


def bracket(e):
    q = brentq(lambda q: wall_at_q(q)[0] - e, 0.80, 0.999999)
    lo, hi = (D(str(round(q, 12))) + D(sign) * D("2e-12") for sign in (-1, 1))

    def ent(x):
        return ih(x) * ih(x) / ih(x * x)

    assert ent(I(lo)).lo > D(str(e)) > ent(I(hi)).hi
    t = I(lo, hi)
    edge = 1 - t * ih(t) / ih(t * t)
    return q, edge


def survivor(p, cutoff, details=False):
    m = 1 - p
    g = 2 * m - 1
    # Once the feature exceeds .158 the second pass applies even below the old first tier.
    upper = min(
        qfit(m, cutoff),
        max(qfit(m, 0.35), brentq(lambda x: feature(x) - 0.158, 0.8, 0.99)),
    )
    rates = np.unique(
        np.r_[
            np.linspace(m, upper - 1e-8, 21),
            np.linspace(m, 0.85, 14),
            0.68446,
            0.7,
            0.77,
            0.8,
            0.82,
            0.84,
            0.85,
        ]
    )
    rates = rates[(rates >= m) & (rates < upper)]
    a = 2.0 ** -np.arange(2, 9)
    A = h(a) / LN2
    nu = 2 * m * a / g - 1
    b = m / rates
    e = b * h(rates)
    u = b * b * h(rates**2)
    t = 2 * m * rates / (m + rates)
    ik = (
        2 * h(m)
        - 2 * m * (1 - m) * LN2
        - u
        - b * b * (1 - rates**2) * h(2 * rates / (1 + rates))
        - (1 - b * b) * h(t)
    )
    pp = b[:, None] ** 2 * h(
        rates[:, None] ** 2 + 2 * a * rates[:, None] * (1 - rates[:, None])
    )
    pp += (
        (1 - b[:, None] ** 2) * h(a * t[:, None])
        - e[:, None]
        - A * (2 * (h(m) - e) - ik)[:, None]
    )
    # Common column is affine in c apart from a concave entropy difference which
    # need not be concave. Keep every c in the discrete grid.
    i, c, q = np.array(
        [
            (i, c, q)
            for q in range(len(rates))
            for c in range(q + 1)
            for i in range(c + 1)
        ]
    ).T

    def value(theta, details=False):
        r = 1 - theta
        base = theta * (u - e)[i] + r * (u - e)[q]
        y = m * rates[c]
        common = (
            r * (y * h(rates[q] ** 2) / rates[q] ** 2 - e[q])
            + h(theta * m + r * y)
            - theta * h(m)
            - r * h(y)
        )
        tab = np.column_stack(
            (theta * pp[i] + r * pp[q] + base[:, None] * nu, base + g * common)
        )
        con = np.vstack((np.c_[-tab, np.ones(len(tab))], np.r_[-nu, -1, 0]))
        res = single_lp(
            np.r_[np.zeros(len(a) + 1), -1],
            A_ub=con,
            b_ub=np.zeros(len(con)),
            A_eq=[np.r_[np.ones(len(a)), 0, 0]],
            b_eq=[1],
            bounds=[(0, None)] * (len(a) + 1) + [(None, None)],
        )
        if res.status == 3:
            return np.inf
        assert res.success, res.message
        return -res.fun

    cuts = np.linspace(0, 1, 9)
    vs = [value(t) for t in cuts]
    i = int(np.argmax(vs))
    opt = minimize_scalar(
        lambda x: -value(x),
        bounds=(cuts[max(0, i - 1)], cuts[min(8, i + 1)]),
        method="bounded",
    )
    return upper, max(-opt.fun, vs[i])


def feature_search(m, cap):
    # Three arbitrary atoms. Two affine constraints fix endpoint weights at a
    # proposed middle mass. Penalize entropy and feature infeasibility.
    def decode(z):
        low, mid, high, fraction = z
        x = np.array([m * low, mid, m + (1 - m) * high])
        ceiling = min(
            1.0,
            (m - x[0]) / (mid - x[0]) if mid > x[0] else 1.0,
            (x[2] - m) / (x[2] - mid) if x[2] > mid else 1.0,
        )
        wm = fraction * ceiling
        wr = (m - x[0] - (x[1] - x[0]) * wm) / (x[2] - x[0])
        w = np.array([1 - wm - wr, wm, wr])
        assert min(w) > -1e-12
        return w, x

    def eval_(z, report=False):
        w, x = decode(z)
        e = w @ h(x)
        psi = w @ (h(0.91 * x) / 0.91 - h(x) + x * np.log(0.91)) / m
        u = w @ h(x[:, None] * x) @ w
        if report:
            return e, psi, u / e, w, x
        return u / max(1e-7, e) + 300 * (
            max(0, -min(w)) + max(0, e - cap) + max(0, 0.158 - psi) + max(0, 0.01 - e)
        )

    opts = [
        differential_evolution(
            eval_,
            [(1e-8, 0.999999), (0.000001, 0.999999), (0.000001, 0.999999), (0, 1)],
            seed=k,
            popsize=10,
            maxiter=120,
            tol=1e-8,
        )
        for k in (32, 65)
    ]
    return eval_(min(opts, key=lambda z: z.fun).x, True)


if __name__ == "__main__":
    for e in np.arange(1, 8) * 0.05:
        q, pi = bracket(round(float(e), 3))
        print("cutoff, q, directed p enclosure", round(e, 2), q, pi, flush=True)
    for p in (0.395, 0.400, 0.420):
        q = brentq(lambda x: wall_at_q(x)[1] - p, 0.8, 0.9999999)
        print("target p, critical cutoff/q", p, wall_at_q(q)[0], q)
    for p in (0.395, 0.4):
        m = 1 - p
        q = 0.854
        b = m / q
        e = b * h(q)
        print(
            "zero/live: p, e, psi, independent 2/3/4 ratio",
            p,
            e,
            feature(q),
            [b**k * h(q**k) / e for k in (2, 3, 4)],
        )
        print(
            "feature-gated three-atom numerical search",
            p,
            feature_search(m, 0.295),
            flush=True,
        )
        for cutoff in (0.295, 0.25, 0.20, 0.15, 0.10, 0.05):
            print(
                "survivor p, cutoff, supremum q, finite-game margin",
                p,
                cutoff,
                *survivor(p, cutoff),
                flush=True,
            )
