"""Replay the two integer covers and reconstruct the eight-point example.

Requires Python 3.10+ and NumPy 2+. Run python3 verify.py without -O.
The only input data are cover4.json and cover5.json next to this file.
"""

import json
from itertools import permutations
from pathlib import Path

import numpy as np


def closed_families(n):
    """Family masks on n points, excluding the empty member, including the empty family."""
    if n == 0:
        return np.array([0], dtype=np.uint32)

    half = 1 << (n - 1)
    lower_choices = closed_families(n - 1)
    rows = []
    for upper_mask in lower_choices.tolist():
        # After deleting the last point, the upper section may contain the empty set.
        for upper in (upper_mask, upper_mask | 1):
            members = [u for u in range(half) if upper >> u & 1]
            allowed = sum(1 << d for d in range(half)
                          if all(upper >> (d | u) & 1 for u in members))
            lower = lower_choices[(lower_choices & allowed) == lower_choices]
            rows.append(lower | np.uint32(upper << half))
    return np.concatenate(rows)


def renamed_masks(family, n):
    members = [a for a in range(1, 1 << n) if family >> a & 1]
    for order in permutations(range(n)):
        mapped = (sum(1 << order[i] for i in range(n) if a >> i & 1) for a in members)
        yield sum(1 << a for a in mapped)


def verify_cover(n):
    cert = json.loads(Path(__file__).with_name(f"cover{n}.json").read_text())
    denom, numer = (1 << n) - 1, 1 << (n - 1)
    assert cert["n"] == n and cert["q"] == f"{numer}/{denom}"
    family = closed_families(n)
    family = family[family != 0]
    size = np.bitwise_count(family).astype(np.int64)
    margin = np.empty((len(family), n), dtype=np.int64)
    for i in range(n):
        hits = sum(1 << a for a in range(1, 1 << n) if a >> i & 1)
        degree = np.bitwise_count(family & hits).astype(np.int64)
        margin[:, i] = denom * degree - numer * size

    bad = set(family[margin.sum(axis=1) < 0].tolist())
    covered = set()
    leaves = 0

    def visit(node, ix):
        nonlocal leaves
        if node[0] == "dual":
            y = node[1]
            assert len(node) == 2 and len(y) == n
            assert all(type(t) is int and t >= 0 for t in y) and sum(y) > 0
            assert denom * denom * sum(y) < (1 << 63)
            scores = margin[ix] @ np.array(y, dtype=np.int64)
            assert np.all(scores >= 0)
            leaves += 1
            return
        tag, a, b, left, right = node
        assert tag == "split" and 0 < a <= denom and 0 < b <= denom and a != b
        here = family[ix]
        has_a = (here & (1 << a)) != 0
        has_b = (here & (1 << b)) != 0
        visit(left, ix[~has_b | has_a])
        visit(right, ix[~has_a | has_b])

    for label, tree in cert["cover"].items():
        pivot = int(label)
        orbit = set(renamed_masks(pivot, n))
        assert pivot in bad and not covered.intersection(orbit)
        covered.update(orbit)
        shared = pivot & family
        comparable = (shared == pivot) | (shared == family)
        visit(tree, np.flatnonzero(comparable))
    assert covered == bad
    counts = (len(family), len(bad), len(cert["cover"]), leaves)
    assert counts == {4: (2479, 198, 17, 57), 5: (1385551, 11220, 173, 16338)}[n]
    print(f"n={n}: families, exceptions, orbits, leaves = {counts}; bound {numer}/{denom}")


def verify_eight():
    generators = (("3", "4", "5", "24", "15", "123", "6", "7", "8"),
                  ("4", "5", "24", "15", "123", "6", "7", "8"),
                  ("123", "6", "7", "8"), ("123",))
    w = [0] * 256
    expected = [(167, (72, 72, 96, 104, 104, 84, 84, 84)),
                (103, (56, 56, 32, 64, 64, 52, 52, 52)),
                (15, (8, 8, 8, 0, 0, 8, 8, 8)), (1, (1, 1, 1, 0, 0, 0, 0, 0))]
    for parts, increment, row in zip(generators, (1, 1, 4, 8), expected):
        family = []
        masks = [sum(1 << (int(i) - 1) for i in s) for s in parts]
        for a in range(1, len(w)):
            # A is generated iff the generators contained in A jointly cover it.
            union = 0
            for mask in masks:
                if mask & a == mask:
                    union |= mask
            if union == a:
                family.append(a)
                w[a] += increment
        assert (len(family), tuple(sum(a >> i & 1 for a in family) for i in range(8))) == row
    assert w[0] == 0 and sum(w) == 338
    assert all(sum(w[a] for a in range(256) if a >> i & 1) == 168 for i in range(8))
    for a in range(256):
        for b in range(a + 1):
            assert w[a | b] >= min(w[a], w[b])
    print("n=8: total 338, each coordinate 168, all 32896 unordered pairs passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable integer checks.")
    for dimension in (4, 5):
        verify_cover(dimension)
    verify_eight()
