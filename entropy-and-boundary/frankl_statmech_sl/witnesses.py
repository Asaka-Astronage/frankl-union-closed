"""Independent finite checks of the entropy obstruction and analytic examples."""

import os

for setting in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[setting] = "1"

from decimal import Decimal, localcontext
from itertools import product
from math import ceil, exp, isqrt, log, sqrt

import numpy as np
from scipy.integrate import quad
from scipy.linalg import expm
from scipy.optimize import brentq
from scipy.special import entr, expit, gammaln, logsumexp, softmax
from scipy.stats import binom


def entropy(p):
    return float(entr(p).sum())


def h(p):
    return entropy([p, 1 - p])


def cycle(n):
    edges = [(1 << i) | (1 << ((i + 1) % n)) for i in range(n)]
    words = set()
    for flags in product((False, True), repeat=n):
        word = 0
        for selected, edge in zip(flags, edges):
            if selected:
                word |= edge
        words.add(word)
    return np.array(sorted(words))


def incidences(words, n):
    return (words[:, None] >> np.arange(n)) & 1


def scalar_union(p, t):
    # The increment equals P(first=0) times the posterior one-probability
    # averaged under that conditional observation. Independent of the GH check.
    log_odds = log(p / (1 - p))

    def integrand(z):
        return exp(-z * z / 2) * expit(log_odds - t / 2 + sqrt(t) * z)

    increment = (1 - p) * quad(integrand, -12, 12, epsabs=1e-13)[0] / sqrt(2 * np.pi)
    return p + increment


def parameters(cap):
    golden = (3 - sqrt(5)) / 2
    b = (cap + golden) / 2
    v = ((1 - b) + (2 * b - b * b)) / 2
    e = min((cap - b) / 8, (h(b) - h(v)) / (8 * h(b)))
    tau = (cap - b) / 8
    d = ((1 - e) * h(b) - h(v)) / 16
    C = -log(min(b, 1 - b)) + log(2)
    eta = d / C
    M = ceil(log(eta) / log(tau**2 + (1 - tau) ** 2))
    L = ceil(1 - log(eta) / log(2))
    n = 1 + ceil(
        max(
            log(1 / e) / d,
            -log(eta) / (2 * (2 * b - b * b - v) ** 2),
            M * log(1 / tau) / d,
        )
    )
    assert b + e + tau < cap and M * log(1 / tau) < n * d
    assert exp(-2 * n * (2 * b - b * b - v) ** 2) <= eta and 2 ** (1 - L) <= eta
    print("cap b v d markers bulkbits exact-receipt-arms", cap, b, v, d, M, n, L)


def tag_check():
    def encode(x, z):
        return (*x, *z, *(v | t for v in x for t in z))

    d, m = 3, 2
    words = [
        (x, z, encode(x, z))
        for x in product(range(2), repeat=d)
        for z in product(range(2), repeat=m)
    ]
    tested = 0
    for x, z, word in words:
        for y, w, other in words:
            joined = tuple(a | b for a, b in zip(word, other))
            assert joined == encode(
                tuple(a | b for a, b in zip(x, y)), tuple(a | b for a, b in zip(z, w))
            )
            if z == w:
                continue
            s = tuple(a + b for a, b in zip(word, other))
            l = next(i for i in range(m) if s[d + i] == 1)
            recovered = tuple(s[d + m + i * m + l] - 1 for i in range(d))
            mate = tuple(a - b for a, b in zip(s[:d], recovered))
            assert {x, y} == {recovered, mate}
            tested += 1
    print("verified all tag pairs; decoded split pairs", tested)


def correlated_roots():
    for n in (5, 6):
        name = f"C{n}"
        w = cycle(n)
        # Counts of subsets in each principal ideal, exact square-root CDF.
        with localcontext() as ctx:
            ctx.prec = 55
            den = 4 * (len(w) - 1)
            mass = []
            lower, upper = [], []
            scale = 10**12
            for a in w:
                subset = [i for i, b in enumerate(w) if (a | b) == a and b != a]
                num = 3 * (len(w) - 1) + len(subset)
                # For a!=0, the ideal contains len(subset) nonempty words.
                root_floor = isqrt(num * scale**2 // den)
                lower.append(root_floor - sum(upper[i] for i in subset))
                upper.append(root_floor + 1 - sum(lower[i] for i in subset))
                assert lower[-1] > 0
                cdf = (Decimal(num) / den).sqrt()
                mass.append(cdf - sum(mass[i] for i in subset))
        p = np.array([float(v) for v in mass])
        g = np.zeros(len(w))
        for i, a in enumerate(w):
            for j, b in enumerate(w):
                g[np.searchsorted(w, a | b)] += p[i] * p[j]
        assert min(mass) > Decimal(".001") and np.max(abs(g[1:] - 1 / den)) < 2e-15
        print(
            name,
            "positive min, max-p, exact-sup numerical value",
            float(min(mass)),
            max(p @ incidences(w, n)),
            entropy(g) - entropy(p),
        )

    def cubic(delta):
        return (0.6 - delta) ** 2 * (0.4 - delta) - (0.4 + delta) ** 2 * (0.6 + delta)

    delta = brentq(cubic, 0, 0.24)
    print(
        "mixed field exact optimum, delta and entropy gain",
        delta,
        2 * h(0.4 + delta) + h(0.6 + delta) - 3 * h(0.4),
    )
    for p in (0.38, 0.4):
        theta = 1 - (scalar_union(p, 2) - p) / (p * (1 - p))
        ug = scalar_union(p, 4)
        ue = p + p * (1 - p) * (1 - theta) ** 2
        print("duplicate comparison", p, theta, ug, ue, h(ug) - h(ue))


def finite_bulk():
    # Direct binomial computation with no enumeration of individual words.
    # Baseline bits have Bernoulli(b) weights; the second component is uniform
    # conditional on crossing the high-weight cutoff under Bernoulli(1/2).
    b, e, v, n = 0.395, 0.001, 0.62, 30000
    k = np.arange(n + 1)
    log_mult = gammaln(n + 1) - gammaln(k + 1) - gammaln(n - k + 1)
    mask = k >= ceil(n * v)
    log_T = logsumexp(log_mult[mask])
    base = k * log(b) + (n - k) * log(1 - b)
    alt = np.where(mask, log(e) - log_T, -np.inf)
    log_mass = np.logaddexp(log(1 - e) + base, alt)
    rank_mass = np.exp(log_mass + log_mult)
    assert abs(sum(rank_mass) - 1) < 1e-8
    H = -rank_mass @ log_mass
    upper = (
        binom.cdf(ceil(n * v) - 1, n, 2 * b - b * b) * max(-log_mass) + log_T - log(e)
    )
    pmax = rank_mass @ k / n
    print(
        "finite bulk n,pmax,H/n,iid CE upper/n,slope upper/n",
        n,
        pmax,
        H / n,
        upper / n,
        (upper - H) / n,
    )
    assert upper < H


def variance_and_generator():
    words = np.arange(8)
    bits = incidences(words, 3)
    p = 0.38913
    size = bits.sum(axis=1)
    base = p**size * (1 - p) ** (3 - size)
    altered = base + 0.015 * (-1.0) ** size

    def covariance(prior):
        means = prior @ bits
        return (bits.T * prior) @ bits - np.outer(means, means)

    assert np.max(abs(covariance(altered) - covariance(base))) < 1e-14
    print("same chi entropy", entropy(base), entropy(altered))

    for label, support, mass, n in [
        ("tilt", words, altered, 3),
        ("uniform", cycle(5), np.full(17, 1 / 17), 5),
    ]:
        bit_matrix = incidences(support, n)
        dist = abs(bit_matrix[:, None] - bit_matrix).sum(axis=2)
        join = np.searchsorted(support, support[:, None] | support)
        kernel = softmax(np.log(mass) - dist, axis=1)
        gen = -np.eye(len(mass))
        for i in range(len(mass)):
            np.add.at(gen[i], join[i], kernel[i])
        delta = 0.0001
        velocity = mass @ gen
        plus = entropy(mass @ expm(delta * gen))
        minus = entropy(mass @ expm(-delta * gen))
        first = (plus - minus) / (2 * delta)
        second = (plus + minus - 2 * entropy(mass)) / delta**2
        derivative = np.sum(mass[:, None] * kernel * np.log(mass[:, None] / mass[join]))
        curvature = -sum(velocity**2 / mass) - (velocity @ gen) @ np.log(mass)
        assert abs(first - derivative) < 1e-7 and abs(second - curvature) < 1e-6
        print(label, "rate,curvature finite differences", first, second)


def counting_proposal():
    # Direct UC check for the low support and co-singleton high rows.
    n, markers = 3, 7
    all_tags = (1 << markers) - 1
    top = (1 << n) - 1
    low = {x | ((all_tags if x & 1 else 0) << n) for x in range(1 << n)}
    high = {top | ((all_tags ^ (1 << j)) << n) for j in range(markers)}
    support = low | high
    assert len(support) == 2**n + markers
    assert all((a | b) in support for a in support for b in support)
    # Compressed bounds on the same construction with M=n² 2^n holes.
    n, b, e = 10000, 0.24, 0.002
    log_markers = 2 * log(n) + n * log(2)
    other_cost = max(log(2 / e) + log_markers, -log(1 - e) - n * log(b))
    upper = log(2 / e) + (1 - b) * log_markers + other_cost / (1 + n**2)
    lower = (1 - e) * n * h(b)
    assert upper < lower
    endpoint = brentq(lambda p: h(p) - (1 - p) * log(2), 0.15, 0.3)
    print("counting proposal interval", 1 - sqrt((sqrt(5) - 1) / 2), endpoint)
    print(
        "counting proposal finite cap, input lower/n, CE upper/n",
        b + e,
        lower / n,
        upper / n,
    )


if __name__ == "__main__":
    for cap in (0.382, 0.38511, 0.3888, 0.38913, 0.395, 0.4, 0.45):
        parameters(cap)
    tag_check()
    finite_bulk()
    correlated_roots()
    variance_and_generator()
    counting_proposal()
