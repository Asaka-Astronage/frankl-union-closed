"""Cut-public paired site ledger with unexposed parity records and a product lock."""

from shared import np, h, LN2, single_lp
from record_game import ideal_pool
from pair_trade import costs
from scipy.optimize import brentq, minimize_scalar


def play(p, mode):
    m = 1 - p
    g = 2 * m - 1
    js = np.arange(2, 15)
    a = 2.0**-js
    A = h(a) / LN2
    nu0 = 2 * m * a / g - 1
    qs = np.linspace(m, brentq(lambda x: m * h(x) / x - 0.295, m, 0.99) - 1e-7, 61)
    b = m / qs
    e = b * h(qs)
    u = b * b * h(qs * qs)
    f0 = h(m * m + 2 * a * m * (1 - m)) - h(m)
    F = []
    for q in qs:
        f = ideal_pool(m, q, a)
        f[0] += costs(m, q, 60, True)[1]
        F.append(f)
    F = np.stack(F)
    d0 = h(m * m) - h(m)
    # Orientational information for the identity projection (both-live cell).
    t = 2 * m * qs / (m + qs)
    ik = (
        2 * h(m)
        - 2 * m * (1 - m) * LN2
        - u
        - b * b * (1 - qs * qs) * h(2 * qs / (1 + qs))
        - (1 - b * b) * h(t)
    )
    O = 2 * (h(m) - e) - ik

    def value(theta, details=False):
        r = 1 - theta
        y = m * m
        wc = h(theta * m + r * y) - theta * h(m) - r * h(y) + r * (u - e)
        # Copied rows: full original prefix before the target. Return becomes
        # the selected orientation on mixed cells. In live/live cells the
        # independent target trials retain their usual split law.
        cm = m * (1 - qs) * np.log(qs / (1 - qs))
        ordinary = np.vstack((theta * f0 + r * F, F, f0))
        hybrid = np.vstack(
            (
                r * F,
                (1 - A) * O[:, None] + r * (b * cm)[:, None] * (1 - 2 * a),
                np.zeros_like(a),
            )
        )
        base = np.r_[theta * d0 + r * (u - e), u - e, d0]
        common = np.r_[wc, r * cm, h(theta * m + r * y) - h(m)]
        pools = hybrid if mode == "hybrid" else np.c_[ordinary, hybrid]
        nu = nu0 if mode == "hybrid" else np.tile(nu0, 2)
        mat = np.c_[pools + nu * base[:, None], base + g * common]
        con = np.vstack((np.c_[-mat, np.ones(len(mat))], np.r_[-nu, -1, 0]))
        lp = single_lp(
            np.r_[np.zeros(len(nu) + 1), -1],
            A_ub=con,
            b_ub=np.zeros(len(con)),
            A_eq=[np.r_[np.ones(len(nu)), 0, 0]],
            b_eq=[1],
            bounds=[(0, None)] * (len(nu) + 1) + [(None, None)],
        )
        if lp.status == 3:
            return np.inf
        assert lp.success
        if details:
            return lp.x
        return -lp.fun

    ts = np.r_[np.linspace(0.000001, 0.95, 32), 0.98, 0.999, 0.999999]
    vs = [value(t) for t in ts]
    i = int(np.argmax(vs))
    opt = minimize_scalar(
        lambda x: -value(x),
        bounds=(ts[max(i - 1, 0)], ts[min(i + 1, len(ts) - 1)]),
        method="bounded",
    )
    val, t = max((vs[i], ts[i]), (-opt.fun, opt.x))
    return val, t, value(t, True)


if __name__ == "__main__":
    for mode in ("hybrid", "mixed"):
        for p in (0.391, 0.395, 0.4, 0.45, 0.49):
            v, t, x = play(p, mode)
            print(
                mode,
                p,
                "margin, theta, T and arity weights",
                v,
                t,
                x[-2],
                [(i, weight) for i, weight in enumerate(x[:-2]) if weight > 1e-7],
                flush=True,
            )
