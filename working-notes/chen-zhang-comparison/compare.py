"""Audit: does the ceiling configuration of our 38.50905% ladder (ladder manuscript eq:model,
single survival process) satisfy the inputs of Chen-Zhang (hexagon 2612.00758)?
All quantities are floating point (numerical), natural logs unless '_bits'.
Units: 'per high coordinate, divided by s' as in ladder manuscript eq:model, unless stated.
"""

from math import log, sqrt
import numpy as np
from scipy.integrate import solve_ivp, quad
from scipy.optimize import brentq

M = log(2)
# Chen-Zhang constants (Chen-Zhang v1 Appendix A, lines 1646-1665)
CW = 382885259 / 1e9
LAMW = 1 / (2 * (1 - CW))
THW = 5302282237 / 5e10
LAM = 209 / 250
TH = 4 / 25
T0 = 83 / 250
DEL = 3 / 10
HC = 21 / 25
LFL = 33083 / 5e7
CS = 94691 / 2e6
GT = 152303 / 1e7
CHI = 36061 / 2e6
PLIM = 19159 / 50000
HMAX = 480129 / 500000


def h(x):
    x = np.asarray(x, dtype=float)
    out = np.zeros_like(x)
    m = (x > 0) & (x < 1)
    out[m] = -x[m] * np.log(x[m]) - (1 - x[m]) * np.log1p(-x[m])
    return out if out.shape else float(out)


def hs(x):
    return float(h(np.array([x]))[0])


def dh(x):
    return np.log1p(-x) - log(x)


def middle(s):
    return brentq(lambda r: s * hs(r) / r - 0.38, 0.79, 0.82, xtol=5e-16)


class Model:
    """nu = atoms (q_i, w_i), i in time order (q increasing); e, m' as in eq:model."""

    def __init__(self, p, q, w, r):
        self.p = p
        self.s = 1 - p
        self.q = np.array(q)
        self.w = np.array(w) / np.sum(w)
        self.r = r
        s = self.s
        self.A = h(self.q) / self.q
        self.B = h(self.q**2) / self.q**2
        self.C = M / self.q**2
        self.g = (M - h(self.q)) / self.q
        self.delta = s * hs(r * r) / (r * hs(r)) - 1
        self.gamma = 2 * s - 1
        # T = max(0, sup_c int_[c,1] (cC-A) dnu); sup attained at atoms (ladder manuscript 514)
        tailC = np.cumsum((self.w * self.C)[::-1])[::-1]
        tailA = np.cumsum((self.w * self.A)[::-1])[::-1]
        self.cut = self.q * tailC - tailA
        self.T = max(0.0, self.cut.max())
        self.G = float(np.sum(self.w * self.g))
        self.e = (self.T + self.delta * self.G) / (1 + self.delta)
        self.m = (self.G - self.T) / (1 + self.delta)
        self.tailA = tailA

    def rows(self):
        ind = (
            float(np.sum(self.w * (self.s * self.B - self.A)))
            + self.gamma * self.e
            + self.delta * self.m
        )
        return ind, self.T + self.delta * self.m - self.e, self.G - self.e - self.m


def explicit_3852():
    p = 0.3852
    s = 1 - p
    r = 0.803
    q = np.array([s + j * (0.68842 - s) / 23 for j in range(24)])
    A = h(q) / q
    C = M / q**2
    d = np.zeros(24)
    d[23] = 1
    for j in range(22, -1, -1):
        d[j] = (
            (q[j + 1] - q[j]) / (q[j] * C[j] - A[j]) * np.sum(d[j + 1 :] * C[j + 1 :])
        )
    return Model(p, q, d, r)


def ideal(p, cells=40000):
    s = 1 - p
    r = middle(s)
    lam = 2 * r * hs(r) / hs(r * r) - 1
    kap = 2 * s - 1 - lam
    b = brentq(
        lambda x: 2 * x * dh(x * x) - 2 * (hs(x) + x * dh(x)) + kap * M / s,
        0.68,
        0.71,
        xtol=5e-16,
    )
    sol = solve_ivp(
        lambda x, y: [-M * (x * y[0] / (M - hs(x))) / x**2],
        (b, s),
        [M / b**2],
        method="DOP853",
        rtol=1e-13,
        atol=1e-15,
        dense_output=True,
    )
    edges = np.linspace(s, b, cells + 1)
    mid = (edges[1:] + edges[:-1]) / 2
    N = sol.sol(mid)[0]
    dens = mid * N / (M - h(mid))
    q = np.concatenate([mid, [b]])
    w = np.concatenate([dens * (edges[1] - edges[0]), [1.0]])
    return Model(p, q, w, r), b


def report(name, mod):
    s, p, q, w = mod.s, mod.p, mod.q, mod.w
    print("=" * 78)
    print(name, "p=%.12f s=%.12f r=%.6f" % (p, s, mod.r))
    print(" support q in [%.6f, %.6f]; last atom mass %.6f" % (q[0], q[-1], w[-1]))
    print(
        " T=%.6f G=%.6f e=%.6f m'=%.6f delta=%.6f gamma=%.6f"
        % (mod.T, mod.G, mod.e, mod.m, mod.delta, mod.gamma)
    )
    print(" our rows (indep, shared, ordered) [<=0]: %.3e %.3e %.3e" % mod.rows())
    tofrac = 1 / M  # nats -> bits
    # ---- step laws of a high coordinate at time u: presence x=1-q w.p. s/q (live), x=1 w.p. 1-s/q
    time = np.concatenate(
        [[0], np.cumsum(w)]
    )  # atom i occupies time [time[i], time[i+1]]
    hk = s * mod.A * tofrac  # bits, entropy of step law
    x = 1 - q
    qk = (s / q) * np.clip(x - T0, 0, None) * h(q) * tofrac  # Psi(mu) bits
    hbar = float(np.sum(w * hk))
    qbar = float(np.sum(w * qk))
    rbar = float(np.sum(w * np.clip(hk - HC, 0, None)))
    Bcz = (
        s * (mod.e + mod.m) * tofrac
    )  # T=high, Tbar = middle+low  (bits per high coord)
    Blow = s * mod.e * tofrac
    n_mid_per_high = s * mod.m / 0.38
    print(
        " CZ variables (T = our high group): h_k in [%.5f, %.5f] bits, hbar=%.5f, qbar=%.6f, rbar=%.6f"
        % (hk.min(), hk.max(), hbar, qbar, rbar)
    )
    print(
        "   B(T=high) = %.6f bits (middle %.6f + low %.6f); middles per high = %.5f"
        % (Bcz, s * mod.m * tofrac, Blow, n_mid_per_high)
    )
    print(
        "   middle input = %.5f bits (> delta=0.3), high input min = %.5f bits"
        % (0.38 * tofrac, hk.min())
    )
    # ---- (a) Lemma 6.1, lambda=209/250, theta=4/25, minimised over J >= mu x mu  (units: /s, nats)
    Bth = h(TH * q + (1 - TH) * q * q) / q**2
    high_ind = float(np.sum(w * (s * mod.B - mod.A)))
    high_mix = float(np.sum(w * (s * Bth - mod.A)))
    r = mod.r
    mid_ind = s * hs(r * r) / (r * hs(r)) - 1
    mid_mix = s * hs(TH * r + (1 - TH) * r * r) / (r * hs(r)) - 1
    low_ind = 2 * s - 1
    low_mix_min = -1.0
    low_mix_prod = 2 * s - 1

    def tot(
        kappa,
    ):  # kappa = J(amb,absent)/product mass for the low group under mix(theta)
        lowmix = -1 + kappa * 2 * s
        return (
            (LAM * high_ind + (1 - LAM) * high_mix)
            + (LAM * mid_ind + (1 - LAM) * mid_mix) * mod.m
            + (LAM * low_ind + (1 - LAM) * lowmix) * mod.e
        )

    print(" (a) Lemma 6.1 sum of surpluses per high coord (/s, nats) [must be <=0]:")
    print(
        "     pieces: high indep %.6e, high mix(prod J) %.6e, mid indep/input %.6f, mid mix/input %.6f"
        % (high_ind, high_mix, mid_ind, mid_mix)
    )
    print("     min over J>=mu x mu (low mix output 0): %.6e" % tot(0.0))
    print("     all J product (low mix output 2s*input): %.6e" % tot(1.0))
    k0 = brentq(tot, 0, 1) if tot(0) * tot(1) < 0 else float("nan")
    print(
        "     break-even kappa (low amb-absent mass / product mass under mix): %.4f"
        % k0
    )
    print(
        "     pure mix(theta) Gilmer (whole family), low out 0: %.6e ; envelope row (cut c=s): %.6e"
        % (high_mix + mid_mix * mod.m - mod.e, mod.cut[0] + mod.delta * mod.m - mod.e)
    )
    # ---- (b) Theorem 4.2 on prefix fibres (cut at atom i, closed cut; averaged over fibres), units /s nats
    #  need: (1-c)*tailA + Wmid + Wlow >= cw*(tailA + m' + e)
    deficit = (CW - (1 - q)) * mod.tailA
    fav = (
        (1 - CW) * mod.e + (p - CW) * mod.m - deficit
    )  # low at fibre frequency ->1, middle flags independent of prefix
    unfav = (p - CW) * (
        mod.e + mod.m
    ) - deficit  # low and middle independent of the prefix
    i = int(np.argmin(fav))
    print(" (b) Thm 4.2 on prefix fibres, averaged (margin >=0 needed):")
    print(
        "     favourable low realisation: min margin %.6e at q=%.6f (deficit %.6e, payable %.6e, ratio %.4f)"
        % (
            fav[i],
            q[i],
            deficit[i],
            (1 - CW) * mod.e + (p - CW) * mod.m,
            deficit[i] / ((1 - CW) * mod.e + (p - CW) * mod.m),
        )
    )
    print(
        "     low/middle independent of prefix: min margin %.6e (violated iff <0)"
        % unfav.min()
    )
    need = CW + (deficit - (p - CW) * mod.m) / mod.e
    print(
        "     required entropy-weighted fibre frequency of the low group: max over cuts %.4f at q=%.6f"
        % (need.max(), q[int(np.argmax(need))])
    )
    for qc in (0.62, 0.63, 0.65, 0.67, 0.68, q[-1]):
        i2 = int(np.argmin(abs(q - qc)))
        print(
            "       cut q=%.4f (time u=%.4f): deficit %.5e, required low fibre frequency %.4f, favourable margin %.3e"
            % (q[i2], time[i2], deficit[i2], need[i2], fav[i2])
        )
    print("     first cut with positive high deficit: q > 1-cw = %.6f" % (1 - CW))
    #  pointwise lemma: q h(q) <= (1-cw) log 2
    qq = np.linspace(0.5, 0.9, 400001)
    v = qq * h(qq)
    print(
        "     max_q q*h(q) = %.9f at q=%.6f ; (1-cw) log2 = %.9f ; 1-max/log2 = %.7f (entropy threshold)"
        % (v.max(), qq[v.argmax()], (1 - CW) * M, 1 - v.max() / M)
    )
    #  implied-by-envelope identity check: (1-cw)*(e - delta m' - cut_c) + int[(1-cw)cM - c q h(q)]/q^2 dnu + ...
    env = (1 - CW) * (mod.cut + mod.delta * mod.m)  # <= (1-cw) e
    lhs = deficit - (p - CW) * mod.m
    print(
        "     check deficit-(p-cw)m' <= (1-cw)(cut_c+delta m') <= (1-cw)e at all cuts: %s"
        % bool(np.all(lhs <= env + 1e-15) and np.all(env <= (1 - CW) * mod.e + 1e-12))
    )
    # ---- (c) Theorem 5.3 with T = high group (bits, per high coord); continuous in time u at atom starts
    rem = 1 - time[:-1]
    tail_h = np.cumsum((w * hk)[::-1])[::-1]
    fibre_rhs = ((CW - T0) * tail_h - (1 - CW) * Bcz) / rem
    fm = qk - fibre_rhs
    j = int(np.argmin(fm))
    print(
        " (c) Thm 5.3 (T=high): min over k of q_k - RHS = %.6e bits at u=%.4f (q_k=%.6f, RHS=%.6f)"
        % (fm[j], time[j], qk[j], fibre_rhs[j])
    )
    fibre_rhs0 = (CW - T0) * tail_h / rem
    print("     same with B=0 (ignoring Tbar): min = %.6e" % (qk - fibre_rhs0).min())
    #      Thm 5.2 (random-subset) continuous form, T=high treated as if greedy with delta=0.3 bits
    us = np.linspace(0.001, 0.999, 400)
    cum = np.interp(us, time, np.concatenate([[0], np.cumsum(w * hk)]))
    worst = 1e9
    for kap in us[::4]:
        val = hbar - ((1 - (1 - kap) ** (1 / us)) * cum + (1 - kap) * DEL)
        worst = min(worst, val.min())
    print(
        "     Thm 5.2 expression (greedy hypothesis unverified), min slack over (m/N,k/N): %.6f bits"
        % worst
    )
    # ---- (d) rows of P_N with the published constants (valid only for frequencies <= plim=0.38318)
    print(
        " (d) P_N rows with published constants (certified only for p<=%.5f; here p=%.5f):"
        % (PLIM, p)
    )
    print(
        "     box h_0 <= Hmax: h_0=%.6f vs %.6f -> %s"
        % (hk.max(), HMAX, "ok" if hk.max() <= HMAX else "VIOLATED")
    )
    print(
        "     mono ok: %s ; delta hbar>=0.3: %s ; chi by definition"
        % (bool(np.all(np.diff(hk) <= 1e-15)), hbar >= DEL)
    )
    print(
        "     sumA  -Lfl hbar + cs qbar + gt B = %.6e (T=high, B=mid+low) ; with B=low only %.6e"
        % (-LFL * hbar + CS * qbar + GT * Bcz, -LFL * hbar + CS * qbar + GT * Blow)
    )
    print(
        "     sumB  -Lfl hbar + chi rbar + gt B = %.6e ; with B=low only %.6e"
        % (-LFL * hbar + CHI * rbar + GT * Bcz, -LFL * hbar + CHI * rbar + GT * Blow)
    )
    return dict(fav=fav.min(), unfav=unfav.min())


if __name__ == "__main__":
    report("explicit obstruction ladder manuscript 523-542", explicit_3852())
    for pp in (0.38511608560606707525,):
        mod, b = ideal(pp)
        report("ideal dwell law (ladder manuscript 577-581) b=%.9f" % b, mod)
    # product measure sanity (Chen-Zhang v1 1611-1619): p0
    f = lambda p: (
        LAM * hs(2 * p - p * p)
        + (1 - LAM) * hs(TH * p + (1 - TH) * (2 * p - p * p))
        - hs(p)
    )
    print("CZ p0 (Lemma 6.1 on Bern(p)):", brentq(f, 0.383, 0.39))
