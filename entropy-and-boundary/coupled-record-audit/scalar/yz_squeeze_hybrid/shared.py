"""Numerical conventions for the receiving-cost experiments."""

import os

for name in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[name] = "1"

from math import fsum, log
from collections import defaultdict
from scipy.special import entr
import numpy as np

LN2 = log(2)


def h(x):
    x = np.clip(x, 0, 1)
    return entr(x) + entr(1 - x)


def push(law, fn):
    target = defaultdict(float)
    for key, mass in law.items():
        if mass:
            target[fn(key)] += mass
    return dict(target)


def H(law):
    return -fsum(p * log(p) for p in law.values() if p)


def cond(law, value, prefix):
    return H(push(law, lambda z: (value(z), prefix(z)))) - H(push(law, prefix))


def add(target, law, weight):
    for key, mass in law.items():
        target[key] += weight * mass


def bit(x, i):
    return (x >> i) & 1


def iid_union(law, j):
    out = {0: 1.0}
    for _ in range(j):
        new = defaultdict(float)
        for x, p in out.items():
            for y, q in law.items():
                new[x | y] += p * q
        out = new
    return out


def cells(law, fn):
    groups = defaultdict(dict)
    for x, p in law.items():
        groups[fn(x)][x] = p
    for key, group in groups.items():
        total = fsum(group.values())
        yield key, total, {x: p / total for x, p in group.items()}


def single_lp(*args, **kwargs):
    from scipy.optimize import OptimizeWarning, linprog
    import warnings

    with warnings.catch_warnings():
        warnings.filterwarnings(
            "ignore",
            category=OptimizeWarning,
            message="Unrecognized options detected.*",
        )
        return linprog(*args, **kwargs, method="highs", options={"threads": 1})
