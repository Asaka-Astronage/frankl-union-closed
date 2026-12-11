"""Limiting public-record games. Status and normalization of each row in REPORT.md."""

from shared import h, np, LN2
from pilot_bound import columns
from pair_trade import costs
from scipy.optimize import brentq, minimize_scalar
from shared import single_lp


def ideal_pool(m, q, a):
    b = m / q
    e = b * h(q)
    t = 2 * m * q / (m + q)
    u = b * b * h(q * q)
    ik = (
        2 * h(m)
        - 2 * m * (1 - m) * LN2
        - u
        - b * b * (1 - q * q) * h(2 * q / (1 + q))
        - (1 - b * b) * h(t)
    )
    return (
        b * b * h(q * q + 2 * a * q * (1 - q))
        + (1 - b * b) * h(a * t)
        - e
        - h(a) / LN2 * (2 * (h(m) - e) - ik)
    )


def design(p, a, qs):
    m = 1 - p
    g = 2 * m - 1
    bu, cm, pp = columns(m, qs, a)
    nu = 2 * m * a / g - 1
    d0 = h(m * m) - h(m)
    f0 = h(m * m + 2 * a * m * (1 - m)) - h(m)
    ideal = np.array([ideal_pool(m, q, a) for q in qs])
    e = m * h(qs) / qs
    variants = []
    for l in (0, 1, 2, 4, 50):
        prices = np.array([costs(m, q, l, disclose=True) for q in qs])
        pools = ideal + prices[:, 1, None] * (a == 0.25)
        variants.append((bu + prices[:, 0], pools, prices[:, 0]))

    def rows(t, mode):
        r = 1 - t
        cc = h(t * m + r * m * m) - h(m)
        ret = [f0[None, :]]
        bs = [np.array([d0])]
        cs = [np.array([cc])]

        def append(pool, base, common):
            ret.append(pool)
            bs.append(base)
            cs.append(common)

        append(pp, bu, r * cm)
        if mode == "joint":
            # Marker unexposed. Its own copy Bernoulli determines whether
            # the two live indicators agree or are independent.
            b = m / qs
            y = t * m * qs + r * m * m
            wc = (
                r * ((t * b + r * b * b) * h(qs * qs) - e)
                + h(t * m + r * y)
                - t * h(m)
                - r * h(y)
            )
            append(t * f0 + r * pp, t * d0 + r * bu, wc)
        if mode in ("joint", "simple"):
            for base, pool, R in variants:
                append(pool, base, r * cm)
                if mode == "joint":
                    wc = r * (bu + R) + h(t * m + r * m * m) - t * h(m) - r * h(m * m)
                    append(t * f0 + r * pool, t * d0 + r * base, wc)
        return np.vstack(ret), np.concatenate(bs), np.concatenate(cs)

    def score(t, mode, details=False):
        ret, base, cm = rows(t, mode)
        mat = np.c_[ret + base[:, None] * nu, base + g * cm]
        con = np.vstack((np.c_[-mat, np.ones(len(mat))], np.r_[-nu, -1, 0]))
        lp = single_lp(
            np.r_[np.zeros(len(a) + 1), -1],
            A_eq=[np.r_[np.ones(len(a)), 0, 0]],
            b_eq=[1],
            A_ub=con,
            b_ub=np.zeros(len(con)),
            bounds=[(0, None)] * (len(a) + 1) + [(None, None)],
        )
        if lp.status == 3:
            return float("inf")
        assert lp.success
        if details:
            ix = np.flatnonzero(lp.ineqlin.marginals[:-1] < -1e-7)
            return [
                (i, (qs[(i - 1) % len(qs)] if i else m), -lp.ineqlin.marginals[i])
                for i in ix
            ], lp.x
        return -lp.fun

    return score


def game(p, mode, details=False):
    m = 1 - p
    a = np.r_[2.0 ** -np.arange(2, 19), 0.0]
    qs = np.linspace(
        m, min(0.858, brentq(lambda q: m * h(q) / q - 0.295, m, 0.99)) - 1e-7, 71
    )
    fun = design(p, a, qs)
    ts = np.linspace(0, 1, 25)
    vs = [fun(t, mode) for t in ts]
    idx = int(np.argmax(vs))
    if np.isinf(vs[idx]):
        return np.inf
    opt = minimize_scalar(
        lambda t: -fun(t, mode),
        bounds=(ts[max(0, idx - 1)], ts[min(len(ts) - 1, idx + 1)]),
        method="bounded",
    )
    value, t = max((vs[idx], ts[idx]), (-opt.fun, opt.x))
    if details:
        return value, t, fun(t, mode, True)
    return value


if __name__ == "__main__":
    for mode in ("simple", "joint"):
        root = brentq(lambda p: game(p, mode), 0.389, 0.413)
        print(mode, "crossing", root, game(root, mode, True))
        for p in (0.391, 0.395, 0.4):
            print(mode, p, game(p, mode, True))
