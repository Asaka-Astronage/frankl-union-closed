"""Certified global maximum for the tilted C5, using finite Blackwell bounds.

Floating eigenspaces only propose Gram factors. The verifier checks the
residual with outward Decimal intervals and uses integers on channel alphabets.
"""

import os

for setting in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[setting] = "1"

from decimal import Decimal as D
from decimal import getcontext
from itertools import pairwise

import numpy as np

getcontext().prec = 48


class Interval:
    def __init__(self, lo, hi=None):
        self.lo = D(lo)
        self.hi = self.lo if hi is None else D(hi)
        assert self.lo <= self.hi

    @staticmethod
    def outward(lo, hi):
        return Interval(lo.next_minus(), hi.next_plus())

    def __add__(self, other):
        other = interval(other)
        return self.outward(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + -interval(other)

    def __rsub__(self, other):
        return interval(other) + -self

    def __mul__(self, other):
        other = interval(other)
        products = [x * y for x in (self.lo, self.hi) for y in (other.lo, other.hi)]
        return self.outward(min(products), max(products))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = interval(other)
        assert other.lo * other.hi > 0
        return self * self.outward(1 / other.hi, 1 / other.lo)

    def exp(self):
        return self.outward(self.lo.exp(), self.hi.exp())

    def log(self):
        return self.outward(self.lo.ln(), self.hi.ln())

    def sqrt(self):
        return self.outward(self.lo.sqrt(), self.hi.sqrt())

    def magnitude(self):
        return max(abs(self.lo), abs(self.hi))


def interval(x):
    return x if isinstance(x, Interval) else Interval(x)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def entropy(p):
    return -sum(x * x.log() for x in p)


def normal_cdf(x):
    # Integrate the Taylor polynomial for exp(-z^2/2). The next integrated
    # term bounds the error by Taylor's theorem, also for a negative endpoint.
    assert x.magnitude() < 7
    term = x
    partial = x
    for j in range(1, 90):
        term = -term * x * x * (2 * j - 1) / (2 * j * (2 * j + 1))
        partial += term
    error = (-term * x * x * 179 / (180 * 181)).magnitude()
    pi = Interval(
        "3.1415926535897932384626433832795028841971",
        "3.1415926535897932384626433832795028841972",
    )
    return Interval(".5") + (partial + Interval(-error, error)) / (2 * pi).sqrt()


def channel(snr, bins, upper):
    t = interval(snr)
    points = [Interval(i) / bins for i in range(bins + 1)]
    bounds = [(a / (1 - a)).log() / t.sqrt() for a in points[1:-1]]
    raw = []
    for sign in (1, -1):
        cdf = [
            Interval(0),
            *[normal_cdf(x + sign * t.sqrt() / 2) for x in bounds],
            Interval(1),
        ]
        raw.append([b - a for a, b in pairwise(cdf)])
    if not upper:
        return raw
    prob = [(a + b) / 2 for a, b in zip(*raw)]
    # Interpolate the posterior onto adjacent grid endpoints, preserving its
    # conditional mean. The endpoint is sufficient in the refined experiment.
    right = [bins * (b / 2 - a * w) for a, b, w in zip(points, raw[1], prob)]
    weights = [a - b for a, b in zip(prob, right)] + [Interval(0)]
    for i, val in enumerate(right):
        weights[i + 1] += val
    return [
        [2 * w * (a if bit else 1 - a) for w, a in zip(weights, points)]
        for bit in (0, 1)
    ]


PROB_SCALE = 10**14
FEATURE_SCALE = 10**7
ENERGY_SCALE = 10**15


def rational_row(prob):
    # Normalize exactly and check the L1 approximation against true intervals.
    row = [max(0, int(PROB_SCALE * (x.lo + x.hi) / 2)) for x in prob]
    row[max(range(len(row)), key=row.__getitem__)] += PROB_SCALE - sum(row)
    assert min(row) >= 0
    assert sum(
        (x - Interval(v) / PROB_SCALE).magnitude() for x, v in zip(prob, row)
    ) < D("1e-11")
    return row


def geometry():
    rows = {0}
    for i in range(5):
        edge = 1 << i | 1 << ((i + 1) % 5)
        rows |= {x | edge for x in rows}
    words = sorted(rows)
    bits = [[x >> i & 1 for i in range(5)] for x in words]
    unnorm = [(Interval("-.8") * x.bit_count()).exp() for x in words]
    p = [w / sum(unnorm) for w in unnorm]
    g = [Interval(0) for _ in words]
    for i, x in enumerate(words):
        for j, y in enumerate(words):
            g[words.index(x | y)] += p[i] * p[j]
    K = [[-g[words.index(x | y)].log() for y in words] for x in words]
    return bits, p, g, K


def factors(p, K):
    prior = np.array([float(x.lo) for x in p])
    matrix = np.array([[float(x.lo) for x in row] for row in K])
    root = np.sqrt(prior)
    centered = (np.eye(len(p)) - np.outer(root, root)) * root
    val, vec = np.linalg.eigh(centered @ matrix @ centered.T)
    out = []
    for sign in (1, -1):
        keep = sign * val > 1e-10
        f = vec[:, keep] * np.sqrt(sign * val[keep]) / root[:, None]
        out.append(np.rint((f - f[-1]) * FEATURE_SCALE).astype(int).tolist())
    positive, negative = out
    residual = D(0)
    for i in range(len(p)):
        for j in range(len(p)):
            red = K[i][j] - K[i][-1] - K[-1][j] + K[-1][-1]
            gram = dot(positive[i], positive[j]) - dot(negative[i], negative[j])
            residual = max(
                residual, (red - Interval(gram) / FEATURE_SCALE**2).magnitude()
            )
    assert residual < D("1e-5")
    return positive, negative, residual


def small_time(bits, p, positive, negative, residual):
    T = Interval(".25")

    def centered(rows):
        means = [dot(p, column) for column in zip(*rows)]
        return [[x - m for x, m in zip(row, means)] for row in rows]

    z = centered(bits)
    V = sum(w * dot(a, a) for w, a in zip(p, z))

    def raw(f):
        return centered([[Interval(x) / FEATURE_SCALE for x in row] for row in f])

    plus, minus = raw(positive), raw(negative)
    large = Interval(0)
    linear = Interval(0)
    for i in range(len(p)):
        for j in range(len(p)):
            a = dot(z[i], z[j])
            large += p[i] * p[j] * dot(plus[i], plus[j]) * ((T * a).exp() - 1) / T
            linear += p[i] * p[j] * dot(minus[i], minus[j]) * a
    bound = (T * V / 2).exp() * large - linear / (1 + T * V) + residual * V
    assert bound.hi < 0
    print("0 < t <= .25, tangent/t upper", float(bound.hi))


def energy(bits, p, raw_channel, f):
    """Enclose E||E[f|Y]||²-||Ef||² by integer divisions, one per cell."""
    table = [rational_row(row) for row in raw_channel]
    mass = np.asarray(rational_row(p), dtype=object)[:, None]
    # Python integers in object arrays prevent fixed-width overflow.
    for col in np.asarray(bits).T:
        legs = np.asarray(table, dtype=object)[col]
        mass = (mass[:, :, None] * legs[:, None, :]).reshape(len(bits), -1)
    denominator = PROB_SCALE ** (1 + len(bits[0]))
    cell_mass = mass.sum(axis=0)
    idx = cell_mass > 0
    moments = np.asarray(f, dtype=object).T @ mass[:, idx]
    squared = (moments * moments).sum(axis=0)
    floors = squared * ENERGY_SCALE // (cell_mass[idx] * denominator * FEATURE_SCALE**2)
    prior = rational_row(p)
    mean2 = sum(dot(prior, column) ** 2 for column in zip(*f))
    lo = (
        Interval(int(sum(floors))) / ENERGY_SCALE
        - Interval(mean2) / (PROB_SCALE * FEATURE_SCALE) ** 2
    )
    hi = lo + Interval(len(floors)) / ENERGY_SCALE
    # L1 error of (source,record) < 6e-11, by tensorization. Its two posterior
    # replicas change in L1 by at most 5 times this (condition and couple).
    # The independently sampled pair changes by <=2e-11. Bound the integrand.
    feature_bound = max(dot(row, row) for row in f)
    assert feature_bound < 100 * FEATURE_SCALE**2
    return Interval(lo.lo, hi.hi) + Interval("-4e-8", "4e-8")


def pentagon():
    bits, p, g, K = geometry()
    pos, neg, res = factors(p, K)
    print("reduced tangent matrix max residual", float(res))
    small_time(bits, p, pos, neg, res)
    panels = [
        (".25", ".35", 6),
        (".35", ".5", 6),
        (".5", ".75", 6),
        (".75", "1.1", 4),
        ("1.1", "1.6", 4),
        ("1.6", "2.4", 4),
        ("2.4", "4.1", 4),
    ]
    for a, b, k in panels:
        upper = energy(bits, p, channel(b, k, True), pos)
        lower = energy(bits, p, channel(a, k, False), neg)
        bound = upper - lower + 4 * Interval(res)
        assert bound.hi < 0
        print("interval, tangent upper", a, b, float(bound.hi))
    occ = dot(p, [row[0] for row in bits])
    var = occ * (1 - occ)
    tail = 4 * var / (1 + Interval("4.1") * var)
    gain = entropy(g) - entropy(p)
    assert tail.hi < gain.lo
    print("t >= 4.1, entropy gain upper", float(tail.hi))
    print("global supremum enclosure", gain.lo, gain.hi)


def chain():
    bits = [[0, 0], [1, 0], [1, 1]]
    p = [Interval(w) for w in (".64", ".09", ".27")]
    cdf = [(p[0] + p[1]) * (p[0] + p[1]), p[0] * p[0]]
    g = [cdf[1], cdf[0] - cdf[1], 1 - cdf[0]]
    K = [[-g[max(i, j)].log() for j in range(3)] for i in range(3)]
    pos, neg, res = factors(p, K)
    small_time(bits, p, pos, neg, res)
    left = D(".25")
    worst = D(-1)
    panels = 0
    while left < 13:
        # Endpoints are the exact stored decimals; every interval touches.
        right = min(D(13), left * D("1.07"))
        upper = energy(bits, p, channel(right, 18, True), pos)
        lower = energy(bits, p, channel(left, 18, False), neg)
        bound = upper - lower + 4 * Interval(res)
        assert bound.hi < 0
        worst = max(worst, bound.hi)
        panels += 1
        left = right
    # Only the first field is negative. Use its scalar linear MMSE bound.
    var = p[0] * (1 - p[0])
    tail = (p[0] / p[1]).log() * var / (1 + 13 * var)
    gain = entropy(g) - entropy(p)
    assert tail.hi < gain.lo
    print(
        "chain panels, worst tangent upper, tail gain upper",
        panels,
        float(worst),
        float(tail.hi),
    )
    print("chain global supremum enclosure", gain.lo, gain.hi)


if __name__ == "__main__":
    pentagon()
    chain()
