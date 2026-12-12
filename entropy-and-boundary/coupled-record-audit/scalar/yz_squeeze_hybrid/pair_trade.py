"""Tradeoff when l of many parity blocks are transmitted on both binary rails."""

from shared import h, np
from scipy.special import entr


def costs(m, q, l, disclose=False):
    b = m / q
    v = b * b
    M = 2**l
    # The base receiver sees the projection of D. Nonzero product requires D=0.
    mass = v + (1 - v) / M
    R = mass * h(v * q * q / mass) - v * h(q * q)
    # For D!=0, the projected D is either zero or some nonzero vector.
    z = 2 * b * (1 - b) * q
    n = 1 - v - z
    if n < 1e-13:
        return 0.0, 0.0
    c = b * (1 - b) * (1 - q) / n
    # Given K=2 and D!=0: first label has two distinguished atoms of
    # weight c each. The residual diffuse part projects uniformly.
    if disclose:
        c = 0.5
    bg = 1 - 4 * c * c
    total = 0.0
    for dz, pr in ((True, 1 / M), (False, 1 - 1 / M)):
        if not pr:
            continue
        eq = 0 if dz else 1
        J = np.zeros((2, 3, 2))
        J[0, 0] = z * np.array([0.25, 0.25])
        J[0, eq, 1] += z * 0.5
        J[1, 0, 1] += n * 2 * c * c
        J[1, eq, 1] += n * 2 * c * c
        J[1, 0, 1] += n * bg / M
        if not dz:
            J[1, 1, 1] += n * bg / M
        J[1, 2, 1] += n * bg * (1 - (1 if dz else 2) / M)
        # E nonzero makes target omission impossible, so for CE only
        # E=0 matters. The pilot reveals original both-live, not projected D.
        if dz:
            zeros = pr * J[:, 0, :].sum(axis=0)
        else:
            zeros += pr * J[:, 0, :].sum(axis=0)

        def H(a):
            return np.sum(entr(np.maximum(a, 0)))

        info = H(J.sum(axis=1)) + H(J.sum(axis=0)) - H(J.sum(axis=(0, 1))) - H(J)
        ent = H(J.sum(axis=0)) - H(J.sum(axis=(0, 2)))
        total += pr * (info - ent)
    ce = zeros.sum() * h(zeros[0] / zeros.sum())
    return R, total + ce
