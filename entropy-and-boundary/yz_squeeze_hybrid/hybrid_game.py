"""Necessary rows for fixed-order, hidden-mask hybrid scores under pair disclosure."""

from shared import h, np, LN2, single_lp, cells, bit, iid_union
from collections import defaultdict
from math import comb
from scipy.special import entr
from record_game import ideal_pool
from pair_trade import costs
from scipy.optimize import minimize_scalar


def core(probs, rates, words, d):
    m = np.dot(probs, rates)
    e = np.dot(probs, h(rates))
    counts = defaultdict(lambda: np.zeros(3))
    G = defaultdict(lambda: np.zeros(2))
    px = defaultdict(float)
    for w, b, q in zip(words, probs, rates):
        for value, pr in enumerate((q, 1 - q)):
            if b * pr:
                px[w | (value << d)] += b * pr
    for x, b, q in zip(words, probs, rates):
        for y, c, z in zip(words, probs, rates):
            key = tuple(bit(x, i) + bit(y, i) for i in range(d))
            counts[key] += (
                b * c * np.array([q * z, q + z - 2 * q * z, (1 - q) * (1 - z)])
            )
            G[x | y] += b * c * np.array([q * z, 1 - q * z])

    def conditional_arrays(rows):
        return sum(
            np.sum(entr(np.maximum(v, 0))) - entr(v.sum()) for v in rows.values()
        )

    base = conditional_arrays(G) - e
    HK = 2 * h(m) - 2 * m * (1 - m) * LN2
    orient = 2 * (h(m) - e) - HK + conditional_arrays(counts)
    co = np.zeros((d + 2, 2, 2**d))
    for mask in range(2 ** (d + 1)):
        for _, pc, arm in cells(px, lambda x: x & mask):
            for x, p in iid_union(arm, 2).items():
                co[mask.bit_count(), x >> d, x % (2**d)] += pc * p
    return float(base), float(orient), float(e), co


def adversaries(p):
    m = 1 - p
    hi = min(0.95, bracket_q(m))
    qs = np.unique(np.r_[np.linspace(m, hi - 1e-7, 35), 0.6845, 0.85])
    qs = qs[(qs >= m) & (qs < hi)]
    labs = []
    rows = []

    def row(label, pr, q, words, d):
        assert min(pr) > -1e-14 and abs(np.dot(pr, q) - m) < 1e-12
        b, o, e, c = core(pr, q, words, d)
        psi = (
            np.dot(pr, h(0.91 * np.array(q)) / 0.91 - h(q) + np.array(q) * np.log(0.91))
            / m
        )
        assert e > 0.295 and (e > 0.350 or psi < 0.158)
        padded = np.zeros((5, 2, 8))
        # Elevate the Bernstein degree to four with dummy independent mask bits.
        for k, t in enumerate(c):
            for l in range(4 - d):
                padded[k + l, :, : 2**d] += comb(3 - d, l) * t
        rows.append((b, o, e, padded))
        labs.append(label)

    row("product", [1], [m], [0], 0)
    for q in qs:
        row(("zero/live", q), [m / q, 1 - m / q], [q, 0], [0, 1], 1)
        for lo in (0.10, 0.36):
            if q > m:
                u = (m - lo) / (q - lo)
                row(("two", lo, q), [u, 1 - u], [q, lo], [0, 1], 1)
        for c in ((m + q) / 2, q):
            aa = (m + c) / 2
            # Prefix contains successive live/dead indicators of three revelations.
            probs = [1 - m / aa, m / aa - m / c, m / c - m / q, m / q]
            row(("nested", aa, c, q), probs, [0, 0, 0, q], [7, 6, 4, 0], 3)
        if q > m:
            for frac in (0.25, 0.65):
                w = frac * m / q
                row(
                    ("three", frac, q), [1 - frac, frac - w, w], [m, 0, q], [0, 1, 2], 2
                )
    base, ori, e, co = zip(*rows)
    return labs, np.array(base), np.array(ori), np.array(e), np.stack(co)


def bracket_q(m):
    from scipy.optimize import brentq

    return brentq(lambda q: m * h(q) / q - 0.295, m, 1)


def play(p, which, upper_j=12):
    m = 1 - p
    g = 2 * m - 1
    labels, base, orient, e, C = adversaries(p)
    js = np.arange(2, upper_j + 1)
    a = 2.0**-js
    A = h(a) / LN2
    nu = 2 * m * a / g - 1
    split = 2 * m * (1 - m)
    ordinary = (
        (1 - 2 * a) * base[:, None]
        + (2 * a - A) * orient[:, None]
        + split * (h(a) - 2 * a * LN2)
    )
    hybrid = (1 - A) * orient[:, None]
    if which == "mixed":
        nu = np.tile(nu, 2)
    rates = np.linspace(m, bracket_q(m) - 1e-7, 101)
    live = m / rates
    both_live = live**2
    ex = live * h(rates)
    tx = 2 * m * rates / (m + rates)
    ux = both_live * h(rates * rates)
    orient_x = 2 * (h(m) - ex) - (
        2 * h(m)
        - split * LN2
        - ux
        - both_live * (1 - rates * rates) * h(2 * rates / (1 + rates))
        - (1 - both_live) * h(tx)
    )
    parity_ord = np.array([ideal_pool(m, q, a) for q in rates])
    parity_ord[:, 0] += [costs(m, q, 60, True)[1] for q in rates]

    def value(theta, details=False):
        r = 1 - theta
        tab = np.einsum(
            "k,ikxy->ixy", np.array([theta**k * r ** (4 - k) for k in range(5)]), C
        )
        common = (
            entr(np.maximum(tab, 0)).sum(axis=(1, 2))
            - entr(tab.sum(axis=1)).sum(axis=1)
        ) - e
        # Add the independent-coordinate homogeneous experiment with hidden mask.
        bo = np.r_[base, h(m * m) - h(m)]
        wc = np.r_[common, h(theta * m + r * m * m) - h(m)]
        oo = np.vstack((ordinary, h(m * m + split * a) - h(m)))
        hh = np.vstack((hybrid, h(theta * m + r * (m * m + split * a)) - h(m)))
        # In the parity experiment, hiding the focal mask changes the
        # effective split probability. The precision price is still A_j.
        effective = theta / 2 + r * a
        hz = both_live[:, None] * h(
            rates[:, None] ** 2 + 2 * effective * rates[:, None] * (1 - rates[:, None])
        )
        hz += (
            (1 - both_live)[:, None] * h(tx[:, None] * effective)
            - ex[:, None]
            - orient_x[:, None] * A
        )
        alpha = effective[0]
        # In the nonzero-xor cell, E=0 on half the K=2 trials. Given
        # K=1 and U=1 its probability is alpha/(1-alpha) at j=2.
        info = (
            (1 - tx * alpha) * h((0.5 * (1 - tx) + alpha * tx) / (1 - alpha * tx))
            - (1 - tx) * LN2
            - tx * (1 - alpha) * h(alpha / (1 - alpha))
        )
        hz[:, 0] += (1 - both_live) * info
        common_live = (
            theta * (m + both_live * (1 - rates) ** 2 / (1 - m)) + r * both_live
        )
        parity_common = common_live * h((theta * m + r * m * m) / common_live) - ex
        # Extra exterior information is saturated off the both-live cell.
        # Within that cell the ordinary pool reveals its single-arm/union
        # mode and a copied pilot identifies the selected target orientation.
        gate_ordinary = parity_ord + both_live[:, None] * (
            (1 - 2 * a) * h(rates * rates)[:, None]
            + 2 * a * h(rates)[:, None]
            - h(rates[:, None] ** 2 + 2 * a * rates[:, None] * (1 - rates[:, None]))
            + (2 * rates * (1 - rates))[:, None] * (h(a) - 2 * a * LN2)
        )
        gate_hybrid = hz + both_live[:, None] * (
            h(rates)[:, None]
            - h(
                rates[:, None] ** 2
                + 2 * effective * rates[:, None] * (1 - rates[:, None])
            )
        )
        wc = np.r_[wc, parity_common, parity_common]
        bo = np.r_[bo, ux - ex, ux - ex]
        oo = np.vstack((oo, parity_ord, gate_ordinary))
        hh = np.vstack((hh, hz, gate_hybrid))
        pools = (
            hh if which == "hybrid" else oo if which == "ordinary" else np.c_[oo, hh]
        )
        table = np.c_[pools + bo[:, None] * nu, bo + g * wc]
        A_ub = np.vstack((np.c_[-table, np.ones(len(table))], np.r_[-nu, -1, 0]))
        lp = single_lp(
            np.r_[np.zeros(len(nu) + 1), -1],
            A_ub=A_ub,
            b_ub=np.zeros(len(A_ub)),
            A_eq=[np.r_[np.ones(len(nu)), 0, 0]],
            b_eq=[1],
            bounds=[(0, None)] * (len(nu) + 1) + [(None, None)],
        )
        if lp.status == 3:
            return np.inf
        assert lp.success
        if details:
            return lp.x, [
                (
                    labels[i]
                    if i < len(labels)
                    else "unlocked"
                    if i == len(labels)
                    else (
                        "gated" if i - len(labels) - 1 >= len(rates) else "parity",
                        rates[(i - len(labels) - 1) % len(rates)],
                    ),
                    -v,
                )
                for i, v in enumerate(lp.ineqlin.marginals[:-1])
                if v < -1e-7
            ]
        return -lp.fun

    cuts = np.linspace(0.000001, 0.999999, 17)
    values = [value(t) for t in cuts]
    i = np.argmax(values)
    opt = minimize_scalar(
        lambda t: -value(t),
        bounds=(cuts[max(i - 1, 0)], cuts[min(16, i + 1)]),
        method="bounded",
    )
    v, t = max((values[i], cuts[i]), (-opt.fun, opt.x))
    return v, t, value(t, True)


if __name__ == "__main__":
    for p in (0.391, 0.395, 0.4, 0.45, 0.49):
        for mode in ("hybrid", "mixed"):
            print("fixed-order restricted game", p, mode, play(p, mode), flush=True)
