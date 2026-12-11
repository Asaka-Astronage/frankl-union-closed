"""Exact rational leakage witness and limiting rare-record quantities."""

from shared import h, bit, np
from fractions import Fraction as F
from collections import Counter, defaultdict
from itertools import product, permutations
from syndrome_cost import long_block
from pair_trade import costs
from deletion_front import feature


def exact_mask(fam, C, j):
    pairs = defaultdict(Counter)
    for x, y in product(fam, repeat=2):
        K = tuple(bit(x, i) + bit(y, i) for i in range(3))
        pairs[K][x] += 1
    out = defaultdict(F)
    for K, weights in pairs.items():
        groups = defaultdict(Counter)
        for w, n in weights.items():
            groups[w & C][w] = n
        for group in groups.values():
            n = sum(group.values())
            prior = F(n, len(fam) ** 2)
            for draws in product(group, repeat=j):
                mass = prior
                word = 0
                for w in draws:
                    word |= w
                    mass *= F(group[w], n)
                out[K, word] += mass
    assert sum(out.values()) == 1
    return out


def leakage_witness():
    for fam in ([0, 1, 3, 5, 6, 7], [0, 2, 3, 5, 6, 7]):
        for i, k, l in permutations(range(3)):
            out = exact_mask(fam, 1 << i, 3)
            den = Counter()
            num = Counter()
            for (K, w), p in out.items():
                key = K[i], K[k], K[l]
                den[key] += p
                if not bit(w, k):
                    num[key] += p
            for key in den:
                pre = key[:2]
                vals = [(z[-1], num[z] / v, v) for z, v in den.items() if z[:2] == pre]
                if len({x[1] for x in vals}) > 1:
                    print(
                        "exact public-cut leak: family, order, first two counts, (last count, omit, joint mass)",
                        fam,
                        (i, k, l),
                        pre,
                        sorted(vals),
                    )
                    return
    raise AssertionError


def infinite_parity(m, q, j):
    b = m / q
    a = 2.0**-j
    t = 2 * m * q / (m + q)
    if j > 2:
        return h(m * m + 2 * a * m * (1 - m)) - b * b * h(
            q * q + 2 * a * q * (1 - q)
        ) - (1 - b * b) * h(a * t), 0.0
    z = 2 * b * (1 - b) * q
    n = 1 - b * b - z
    v = b * (1 - b) * (1 - q) / n
    J = np.zeros((2, 3, 3, 2))
    J[0, 0, 0, 0] = b * b * q * q
    J[0, 1, 0] = b * b * 2 * q * (1 - q) * np.array([a, 1 - a])
    J[0, 2, 0, 1] = b * b * (1 - q) ** 2
    J[1, 1, 0] = z * np.array([0.25, 0.25])
    J[1, 1, 1, 1] = z * 0.5
    J[1, 2, :, 1] = n * np.array([2 * v * v, 2 * v * v, 1 - 4 * v * v])
    from scipy.special import entr

    def H(v):
        return np.sum(entr(v))

    mi = H(J.sum(axis=2)) + H(J.sum(axis=1)) - H(J.sum(axis=(1, 2))) - H(J)
    z = J.sum(axis=(0, 1))
    y = np.array([z[0], z[1] + z[2]])
    kl = H(y) - H(y.sum(axis=-1)) - H(J.sum(axis=1)) + H(J.sum(axis=(1, 3)))
    return kl, mi


if __name__ == "__main__":
    leakage_witness()
    from interval_arithmetic import I, h as ih, ln2

    m = I(4) / 7
    q = I(4) / 5
    a = I(1) / 8
    theta = I(11) / 18
    b = m / q
    v = b * b
    t = 2 * m * q / (m + q)
    e = b * ih(q)
    u = v * ih(q * q)
    ik = (
        2 * ih(m)
        - 2 * m * (1 - m) * ln2
        - u
        - v * (1 - q * q) * ih(2 * q / (1 + q))
        - (1 - v) * ih(t)
    )
    alpha = theta / 2 + (1 - theta) * a
    net = v * ih(q) + (1 - v) * ih(alpha * t) - e - ih(a) / ln2 * (2 * (ih(m) - e) - ik)
    assert net.hi < 0 and e.lo > I(".350").hi
    print("hybrid j=3 gated zero/live rational witness e and net", e, net)
    m = 0.61089196495
    for q in (0.68446366804, 0.85):
        for j in (2, 3, 4, 6):
            kl, mi = infinite_parity(m, q, j)
            assert abs(long_block(m, q, 14, j)[-1] - (kl + mi)) < 1e-4
            print(
                "unmodified long-block infimum: q,j, KL, MI, P", q, j, kl, mi, kl + mi
            )
        for l in (0, 1, 2, 4, 50):
            print("disclosed, paired rails q,l,R,P2", q, l, *costs(m, q, l, True))
    for m in (0.605, 0.6):
        q = 0.854
        ratio = m * h(q * q) / (q * h(q))
        print(
            "full-receipt deletion ratios",
            m,
            q,
            [1 + (1 - 2 ** (1 - j)) * (ratio - 1) for j in (2, 3)],
        )
    q = 0.953
    m = 0.58
    print(
        ".420 second tier: e,psi,u/e",
        m * h(q) / q,
        feature(q),
        m * h(q * q) / (q * h(q)),
    )
