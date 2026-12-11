"""Deterministic finite sums and scrambled Sobol integration for union channels."""

import os

for thread_setting in (
    "OMP_NUM_THREADS",
    "OPENBLAS_NUM_THREADS",
    "VECLIB_MAXIMUM_THREADS",
):
    os.environ[thread_setting] = "1"

import math
from itertools import combinations

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.optimize import brentq, minimize_scalar
from scipy.special import entr, ndtri, roots_hermitenorm, softmax
from scipy.stats import qmc


def entropy(prob):
    return float(np.sum(entr(np.maximum(prob, 0))))


def h(p):
    return entropy([p, 1 - p])


def closure(gens):
    family = {0}
    for generator in gens:
        family |= {a | generator for a in family}
    return sorted(family)


def named():
    result = {}
    for n in (5, 6):
        result[f"C{n}"] = closure([(1 << i) | (1 << ((i + 1) % n)) for i in range(n)])
    result["Fano"] = closure(
        [
            sum(1 << (v - 1) for v in (a, b, a ^ b))
            for a, b in combinations(range(1, 8), 2)
        ]
    )
    upper = closure([7, 8, 16, 32] + [(1 << i) | (56 ^ (8 << i)) for i in range(3)])
    result["7pt27"] = sorted({0, 7} | {64 | a for a in upper})
    palettes = [[s for s in range(256) if s & mask == s] for mask in (152, 224)]
    palettes.append([u | v for u in (0, 8, 16) for v in (0, 32, 64)])
    result["8pt35"] = closure(
        [(1 << i) | (248 ^ s) for i, holes in enumerate(palettes) for s in holes]
    )
    assert [len(x) for x in result.values()][-2:] == [27, 35]
    return result


def cube3():
    for pattern in range(1, 256):
        words = [i for i in range(8) if pattern >> i & 1]
        if all((a | b) in words for a in words for b in words):
            yield words


class Law:
    def __init__(self, words, n, weights=None):
        self.words = np.asarray(words)
        self.n = n
        self.bits = ((self.words[:, None] >> np.arange(n)) & 1).astype(float)
        self.p = (
            np.ones(len(words)) if weights is None else np.array(weights, dtype=float)
        )
        self.p /= self.p.sum()
        assert min(self.p) > 0
        self.join = np.searchsorted(words, self.words[:, None] | self.words)
        assert np.array_equal(self.words[self.join], self.words[:, None] | self.words)
        self.h = entropy(self.p)
        self.means = self.p @ self.bits
        self.cov = (self.bits.T * self.p) @ self.bits - np.outer(self.means, self.means)

    def joinlaw(self, joint):
        return np.bincount(self.join.ravel(), joint.ravel(), minlength=len(self.words))

    def independent(self):
        return self.joinlaw(np.outer(self.p, self.p))

    def receipt(self):
        counts = (self.bits[:, None, :] + self.bits).reshape(-1, self.n)
        signals, idx = np.unique(counts, axis=0, return_inverse=True)
        idx = idx.ravel()
        arm = np.zeros((len(signals), len(self.p)))
        np.add.at(
            arm,
            (idx, np.repeat(np.arange(len(self.p)), len(self.p))),
            np.outer(self.p, self.p).ravel(),
        )
        masses = arm.sum(axis=1)
        return signals, masses, arm / masses[:, None]

    def erasure(self, theta):
        joint = np.zeros(self.join.shape)
        for mask in range(1 << self.n):
            size = mask.bit_count()
            mass = theta**size * (1 - theta) ** (self.n - size)
            labels = self.words & mask
            for label in np.unique(labels):
                fibre = self.p * (labels == label)
                joint += mass * np.outer(fibre, fibre) / sum(fibre)
        return self.joinlaw(joint)

    def generator(self, beta):
        dist = np.sum(np.abs(self.bits[:, None, :] - self.bits), axis=2)
        kernel = softmax(np.log(self.p) - beta * dist, axis=1)
        velocity = self.joinlaw(self.p[:, None] * kernel) - self.p
        return -velocity @ np.log(self.p), -sum(velocity**2 / self.p)


def posterior_batches(signals, mass, t, power, seed):
    """Joint Sobol rule over the source index and standard normal noise."""
    u = qmc.Sobol(signals.shape[1] + 1, scramble=True, seed=seed).random_base2(power)
    norm2 = (signals**2).sum(axis=1)
    for batch in np.array_split(u, max(1, len(u) // 256)):
        src = np.minimum(np.searchsorted(mass.cumsum(), batch[:, 0]), len(mass) - 1)
        y = t * signals[src] + math.sqrt(t) * ndtri(batch[:, 1:])
        yield softmax(y @ signals.T + np.log(mass) - 0.5 * t * norm2, axis=1)


def gaussian(law, t, power, seed, count=False, arity=2):
    if count:
        signals, mass, arm = law.receipt()
    else:
        signals, mass, arm = law.bits, law.p, None
    joint = np.zeros(law.join.shape)
    out = np.zeros(len(law.p))
    mmse = np.zeros(law.n)
    for posterior in posterior_batches(signals, mass, t, power, seed):
        post = posterior if arm is None else posterior @ arm
        mean = post @ law.bits
        mmse += (mean * (1 - mean)).sum(axis=0)
        if arity == 2:
            joint += post.T @ post
        else:
            # Subset CDF on the support poset; triangular inversion recovers the law.
            below = (law.words[:, None] | law.words) == law.words
            out += ((post @ below) ** arity).sum(axis=0)
    if arity == 2:
        out = law.joinlaw(joint)
    else:
        out = np.linalg.solve(below.T, out)
    out /= 2**power
    assert abs(out.sum() - 1) < 2e-11 and min(out) > -2e-11
    return out, mmse / 2**power


def exact_receipt(law, j=2):
    _, m, arm = law.receipt()
    within = (law.words[:, None] | law.words) == law.words
    cdf = m @ ((arm @ within) ** j)
    return np.linalg.solve(within.T, cdf)


def audit():
    print(
        "family N max-p iid A(2) B(2) B(inf) BEC(.5) mmse(G)-mmse(X) min-offdiag Hprime Hsecond"
    )
    census = []
    higher = []
    families = [(str(i), f, 3) for i, f in enumerate(cube3())]
    assert len(families) == 121
    families += [(name, f, max(f).bit_length()) for name, f in named().items()]
    for name, words, n in families:
        law = Law(words, n)
        iid = law.independent()
        big = not name.isdigit()
        power = 15 if big else 11
        a, mmse = gaussian(law, 2, power, 103)
        b, _ = gaussian(law, 2, power, 103, count=True)
        g = Law(words, n, iid)
        _, mmseg = gaussian(g, 2, power, 103)
        off = law.cov[np.triu_indices(n, 1)]
        row = [
            max(law.means),
            *[
                entropy(q) - law.h
                for q in (iid, a, b, exact_receipt(law), law.erasure(0.5))
            ],
            sum(mmseg - mmse),
            min(off),
            *law.generator(1.0),
        ]
        assert max(row[1:6]) < 2e-11 and abs(row[-2]) < 1e-12
        a3, _ = gaussian(law, 2, power, 103, arity=3)
        b3, _ = gaussian(law, 2, power, 103, count=True, arity=3)
        triple = [entropy(q) - law.h for q in (a3, b3, exact_receipt(law, 3))]
        assert max(triple) < 2e-11
        if big:
            print(name, "A3(2), B3(2), B3(exact)", *[f"{v:.7f}" for v in triple])
            print(name, len(words), *[f"{v:.7f}" for v in row])
        else:
            census.append(row)
            higher.append(triple)
    print("121 three-arm minima/maxima", np.min(higher, axis=0), np.max(higher, axis=0))
    print("121 minima", np.min(census, axis=0))
    print("121 maxima", np.max(census, axis=0))
    print("121 count negative covariance", sum(row[7] < -1e-10 for row in census))
    print(
        "121 trace difference +/-",
        sum(row[6] > 1e-3 for row in census),
        sum(row[6] < -1e-3 for row in census),
    )


def scalar(p, t, k=2, count=False, order=320):
    nodes, weights = roots_hermitenorm(order)
    weights /= math.sqrt(2 * math.pi)
    signals = np.arange(3 if count else 2)
    mass = np.array([(1 - p) ** 2, 2 * p * (1 - p), p**2] if count else [1 - p, p])
    omission = 0.0
    for s, w in zip(signals, mass):
        field = t * s + math.sqrt(t) * nodes
        post = softmax(
            field[:, None] * signals - 0.5 * t * signals**2 + np.log(mass), axis=1
        )
        omission += w * (weights @ ((post @ (1 - signals / signals[-1])) ** k))
    return 1 - omission


def product_table():
    print("product p, A gain at t=0,1,4,16, optimum, B2 optimum, B3 optimum")
    for p in (
        0.35,
        0.38,
        0.38196601125,
        0.38913,
        0.395,
        0.4,
        0.42,
        0.44,
        0.45,
        0.48,
        0.495,
        0.5,
    ):
        gains = [h(scalar(p, t)) - h(p) for t in (0, 1, 4, 16)]

        def best(left, right, p=p):
            return h(np.clip(0.5, left, right)) - h(p)

        print(
            p,
            *[
                f"{v:.9f}"
                for v in gains
                + [best(p, 1 - (1 - p) ** 2)]
                + [
                    best(
                        1 - (1 - p) ** 2 - 2 ** (1 - j) * p * (1 - p), 1 - (1 - p) ** j
                    )
                    for j in (2, 3)
                ]
            ],
        )
    print("A2 homogeneous threshold at fixed t")
    for t in (0, 1, 4, 16):

        def reflected_gap(p, t=t):
            return scalar(p, t) + p - 1

        print(t, brentq(reflected_gap, 0.3, 0.5))
    print("B roots t and j=2,3,4")
    for t in (0, 1, 4, 16, math.inf):
        row = []
        for j in (2, 3, 4):

            def loss(p, j=j, t=t):
                u = (
                    1 - (1 - p) ** 2 - 2 ** (1 - j) * p * (1 - p)
                    if math.isinf(t)
                    else scalar(p, t, j, True)
                )
                return u + p - 1

            row.append(brentq(loss, 0.05, 0.5))
        print(t, *row)


def immse():
    print(
        "Gaussian area: integral to 96, independent conditional entropy at 96, residual"
    )
    for label, words, n in [
        ("cube3", list(range(8)), 3),
        ("chain3", [0, 1, 3, 7], 3),
        ("C5", named()["C5"], 5),
    ]:
        law = Law(words, n)
        nodes, weights = leggauss(42)
        for seed in (389, 395):
            area = 0.0
            for x, w in zip(nodes, weights):
                t = 48 * (1 + x)
                _, mmse = gaussian(law, t, 15, seed)
                area += 24 * w * sum(mmse)
            residual = (
                sum(
                    entr(post).sum()
                    for post in posterior_batches(law.bits, law.p, 96, 15, seed)
                )
                / 2**15
            )
            print(label, seed, area, residual, area + residual - law.h)
            assert abs(area + residual - law.h) < 0.0035


def curves():
    print(
        "law t  A2  A3  B2  erasure A2(theta=t/(1+t))  independent-MMSE difference, Hprime(beta=1)"
    )
    for name, words, weights in [
        ("C5 tilt .8", named()["C5"], None),
        ("mixed field cube", list(range(8)), None),
        ("nonmonotone chain", [0, 1, 3], [0.64, 0.09, 0.27]),
    ]:
        n = max(words).bit_length()
        bits = (np.array(words)[:, None] >> np.arange(n)) & 1
        if weights is None:
            field = [-0.8] * n if n == 5 else [-0.8, 0.4, -0.2]
            weights = np.exp(bits @ field)
        law = Law(words, n, weights)

        def gain(q, input_entropy=law.h):
            return entropy(q) - input_entropy

        for t in (0.25, 1, 2, 4, 8, 16, 32):
            a, mmse = gaussian(law, t, 15, 221)
            a3, _ = gaussian(law, t, 15, 221, arity=3)
            b, _ = gaussian(law, t, 15, 221, count=True)
            _, gu = gaussian(Law(words, n, law.independent()), t, 15, 221)
            print(
                name,
                t,
                *[
                    f"{v:.7f}"
                    for v in (
                        gain(a),
                        gain(a3),
                        gain(b),
                        gain(law.erasure(t / (1 + t))),
                        sum(gu - mmse),
                        law.generator(1)[0],
                    )
                ],
            )
        for seed in (221, 947):

            def objective(t, law=law, seed=seed):
                return law.h - entropy(gaussian(law, t, 16, seed)[0])

            fit = minimize_scalar(
                objective, method="bounded", bounds=(0, 18), options={"xatol": 0.001}
            )
            print(
                "A fitted [0,18], incl limit 0 & infinity",
                name,
                seed,
                fit.x,
                max(0, -fit.fun, gain(law.independent())),
            )


def forecasts():
    print(
        "marker q,m,repeat,t pmax A2 B2 A target increment, G-target mmse diff, D(beta=1) independent fine score"
    )
    for m, q in (
        (0.61087, 0.6845),
        (0.61087, 0.85),
        (0.605, 0.854),
        (0.614888212519, 0.80298146622414),
    ):
        live = m / q
        for copies in (1, 8):
            marker = (1 << copies) - 1
            law = Law(
                [0, 1 << copies, marker | (1 << copies)],
                copies + 1,
                [m, live - m, 1 - live],
            )
            for t in (0.5, 4):
                a, mx = gaussian(law, t, 15, 103)
                b, _ = gaussian(law, t, 15, 103, count=True)
                _, mg = gaussian(Law(law.words, law.n, law.independent()), t, 15, 103)
                print(
                    q,
                    m,
                    copies,
                    t,
                    *[
                        f"{v:.8f}"
                        for v in (
                            max(law.means),
                            entropy(a) - law.h,
                            entropy(b) - law.h,
                            (a - law.p) @ law.bits[:, -1],
                            mg[-1] - mx[-1],
                            law.generator(1)[0],
                            live**2 * h(q * q) - live * h(q),
                        )
                    ],
                )
    for rates, masses in [
        ([0.06, 0.41, 0.83, 0.92], [0.19943275, 0.23217672, 0.27864119, 0.28974934]),
        ([0, 0.5, 1], [0.385111787481 - 5e-15, 1e-14, 0.614888212519 - 5e-15]),
    ]:
        n = len(rates) - 1
        # Marker is a chain index, and both target words can occur at interior levels.
        # Add only positive-mass words; the four-atom case is closed. Use a
        # reversed forecast order so that the forced target-one level is on top.
        words = []
        weights = []
        for i, (rate, mass) in enumerate(reversed(list(zip(rates, masses)))):
            for bit, prob in enumerate([rate, 1 - rate]):
                if mass * prob:
                    words.append((1 << i) - 1 + (bit << n))
                    weights.append(mass * prob)
        order = np.argsort(words)
        law = Law(np.array(words)[order], n + 1, np.array(weights)[order])
        a, _ = gaussian(law, 4, 16, 391)
        b, _ = gaussian(law, 4, 16, 391, count=True)
        print(
            "multi-atom marker",
            rates,
            "pmax/A2/B2/D",
            max(law.means),
            entropy(a) - law.h,
            entropy(b) - law.h,
            law.generator(1)[0],
        )


if __name__ == "__main__":
    product_table()
    audit()
    curves()
    forecasts()
    immse()
