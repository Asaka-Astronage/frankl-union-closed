"""Enumerate one diagnostic pair and compute finite-bank Bayes cross entropies."""

from shared import add, bit, cells, h, iid_union, np, push
from itertools import product
from scipy.stats import binom
from scipy.special import expit, logsumexp
from collections import defaultdict


def one_group(both_live, j):
    pairs = {xy: 1 / 16 for xy in product(range(4), repeat=2)}

    def receipt(z):
        x, y = z
        K = tuple(bit(x, i) + bit(y, i) for i in range(2))
        return K, (1 << x) | (1 << y) if both_live else 15

    out = defaultdict(float)
    for _, pk, law in cells(pairs, receipt):
        add(out, iid_union(push(law, lambda z: z[0]), j), pk)
    return out[0]


def finite_price(m, q, j, n):
    b = m / q
    v = b * b
    a = 2**-j
    t = 2 * m * q / (m + q)
    p0, p1 = one_group(True, j), one_group(False, j)
    assert (
        abs(p0 - (1 / 16 + 3 * a / 8)) < 1e-14 and abs(p1 - (0.25 + a / 2) ** 2) < 1e-14
    )
    hits = np.arange(n + 1)
    ll = binom.logpmf(hits, n, p0) + np.log(v)
    rest = binom.logpmf(hits, n, p1) + np.log1p(-v)
    posterior = expit(ll - rest)
    zs = [q * q + 2 * a * q * (1 - q), a * t]
    # Normalize binomial mass to remove accumulated log-gamma roundoff.
    mass = np.exp(np.logaddexp(ll, rest) - logsumexp(np.logaddexp(ll, rest)))
    return (
        np.dot(mass, h(posterior * zs[0] + (1 - posterior) * zs[1]))
        - v * h(zs[0])
        - (1 - v) * h(zs[1])
    )


if __name__ == "__main__":
    for q in (0.68446366804, 0.85):
        for j in (3, 4):
            values = [
                finite_price(0.61089196495, q, j, n) for n in (1, 1000, 10000, 100000)
            ]
            assert all(x >= y - 1e-13 for x, y in zip(values, values[1:]))
            print(
                q,
                j,
                "one group probabilities and finite statistic excess entropy at 1/1k/10k/100k",
                one_group(True, j),
                one_group(False, j),
                *values,
            )
