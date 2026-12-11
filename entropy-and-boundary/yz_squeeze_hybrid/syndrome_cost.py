"""Limiting long parity blocks, plus direct small-block full-receipt enumeration."""

from shared import h, np, push, cond, iid_union, cells
from scipy.special import entr
from collections import defaultdict


def entropy(a):
    return np.sum(entr(np.maximum(a, 0)))


def xor_convolve(v):
    # Walsh transform, squaring, inverse transform.
    def walsh(x):
        y = x.copy()
        n = 1
        while n < len(y):
            blocks = y.reshape(-1, 2 * n)
            l, r = blocks[:, :n].copy(), blocks[:, n:].copy()
            blocks[:, :n] = l + r
            blocks[:, n:] = l - r
            n *= 2
        return y

    return np.maximum(0, walsh(walsh(v) ** 2) / len(v))


def long_block(m, q, k, j, pilot=False):
    M = 2**k
    b = m / q
    pi = np.full(M, (1 - b) / (M - 1))
    pi[0] = b
    rate = np.zeros(M)
    rate[0] = q
    # Integer classes for E: 0, equal to nonzero D, another nonzero word.
    # E alone only reports zero/nonzero by GL(k,2) transitivity.
    joint = np.zeros((2, 3, 3, 2))
    for D in (0, 1):
        sx = np.arange(M)
        sy = sx ^ D
        mass = pi * pi[sy] * (M - 1 if D else 1)
        for K in range(3):
            omit = (
                mass
                * rate
                * ((1 - rate[sy]) if K == 1 else rate[sy] if K == 0 else 0.0)
            )
            pres = (
                mass
                * (1 - rate)
                * (rate[sy] if K == 1 else 1 - rate[sy] if K == 2 else 0.0)
            )
            pk = sum(omit) + sum(pres)
            if pk <= 0:
                continue
            if j == 2:
                eu = xor_convolve((omit + pres) / pk) * pk
                eu0 = xor_convolve(omit / pk) * pk
                for e in range(M):
                    z = 0 if e == 0 else 1 if e == D else 2
                    joint[D, K, z, :] += [eu0[e], max(0, eu[e] - eu0[e])]
            else:
                z = (sum(omit) / pk) ** j
                joint[D, K, 0] = [pk * z, pk * (1 - z)]
    sums = joint.sum(axis=(2, 3))

    def ce_binary(tab):
        return entropy(tab) - entropy(tab.sum(axis=-1))

    # H(U | full count prefix, output prefix)
    HU_DE = ce_binary(joint.sum(axis=1))
    if pilot:
        # The pilot flags both-live. At finite k this differs from D==0 on
        # dead/dead collisions. Use this mode only as the k->infinity value.
        hu_view = HU_DE
    else:
        # Receiver sees E but not whether a nonzero E equals D.
        view = joint.sum(axis=(0, 1))
        hu_view = ce_binary(np.array([view[0], view[1] + view[2]]))
    # I(K; E | D,U) from joint law.
    mi = (
        entropy(joint.sum(axis=2))
        + entropy(joint.sum(axis=1))
        - entropy(joint.sum(axis=(1, 2)))
        - entropy(joint)
    )
    # With pilot, receiver sees D=0 vs nonzero but not full vector D. For
    # j=2, E==D vs E!=D cannot be distinguished by the flag and E alone.
    if pilot and j == 2:
        z = joint.sum(axis=1)
        hu_view = ce_binary(np.stack([z[:, 0], z[:, 1] + z[:, 2]], axis=1))
    den = sums.sum(axis=1)
    gap = np.dot(den, h(sums[:, 0] / den)) - b * b * h(q * q)
    return np.array([gap, 0.0, hu_view - HU_DE, mi, hu_view - HU_DE + mi])


def finite_block(m, q, d, j):
    b = m / q
    base = 2**d

    def rails(x):
        return x | ((base - 1 - x) << d)

    law = {}
    for x in range(base):
        live = x.bit_count() % 2 == 0
        px = (b if live else 1 - b) / (base // 2)
        for t in (0, 1):
            mass = px * ((q if live else 0) if not t else (1 - q if live else 1))
            if mass:
                law[rails(x) | (t << (2 * d))] = mass
    # Raw ternary counts are sufficient since the complementary counts follow.
    v = (1 << (2 * d)) - 1

    def key(z):
        x, y = z
        return tuple(((x >> i) & 1) + ((y >> i) & 1) for i in (*range(d), 2 * d))

    pairs = {(x, y): p * r for x, p in law.items() for y, r in law.items()}
    tab = defaultdict(float)
    for K, pk, cell in cells(pairs, key):
        for w, pr in iid_union(push(cell, lambda z: z[0]), j).items():
            tab[K, w] += pk * pr

    def kh(z):
        return z[0][:-1]

    def ki(z):
        return z[0][-1]

    def pre(z):
        return z[1] & v

    def ui(z):
        return z[1] >> (2 * d)

    kl = cond(tab, ui, pre) - cond(tab, ui, lambda z: (kh(z), pre(z)))
    mi = cond(tab, ki, lambda z: (kh(z), ui(z))) - cond(
        tab, ki, lambda z: (kh(z), ui(z), pre(z))
    )
    return kl, mi


if __name__ == "__main__":
    for q in (0.68446366804, 0.85):
        m = 0.61089196495
        for j in (2, 3, 4, 6):
            for k in (1, 4, 12):
                print(
                    "q j k gap R optimal_pool_KL conditional_MI P",
                    q,
                    j,
                    k,
                    *long_block(m, q, k, j),
                    flush=True,
                )
            print(
                "gated pilot limiting P at k=14",
                q,
                j,
                long_block(m, q, 14, j, True)[-1],
            )
        for d in (2, 4, 6):
            for j in (2, 4):
                print(
                    "finite k=1 d j optimal_KL MI",
                    q,
                    d,
                    j,
                    *finite_block(m, q, d, j),
                    flush=True,
                )
