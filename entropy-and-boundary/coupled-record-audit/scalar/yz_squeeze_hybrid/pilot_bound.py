"""Sitewise upper relaxation with count class recorded by independent pilot pairs."""

from shared import np, h


def columns(m, q, a):
    b = m / q
    e = b * h(q)
    base = b * b * h(q * q) - e
    common = m * (1 - q) * np.log(q / (1 - q))
    pool = b[:, None] ** 2 * h(q[:, None] ** 2 + 2 * a * q[:, None] * (1 - q[:, None]))
    pool += 2 * (b * (1 - b) * h(q))[:, None] * a
    return base, common, pool - e[:, None]
