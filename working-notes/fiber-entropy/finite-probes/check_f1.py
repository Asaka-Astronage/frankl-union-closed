#!/usr/bin/env python3
"""Size-conditioned variational deficit, using the local family census."""
import argparse
import gzip
import math
import struct
from collections import Counter, defaultdict
from functools import cache
from itertools import permutations
from pathlib import Path

WORK = Path(__file__).resolve().parent
DATA = WORK / "data"
SIX = WORK / "data/representatives.txt"
LN2 = math.log(2)


def census(n):
    previous = 0
    with gzip.open(DATA / f"families{n}.bin.gz", "rb") as src:
        while header := src.read(12):
            delta, degree, levels, weight = struct.unpack("<QBBH", header)
            previous ^= delta
            assert len(src.read(3 * (levels - 1))) == 3 * (levels - 1)
            for mask in (previous, previous | 1):
                yield mask, weight, degree


def rows(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


@cache
def actions(n):
    return tuple(tuple(sum(1 << target for old, target in enumerate(perm) if x >> old & 1)
                       for x in range(1 << n)) for perm in permutations(range(n)))


def copies(mask, n):
    f = rows(mask)
    return {sum(1 << p[x] for x in f) for p in actions(n)}


def six():
    # The earlier census quotients only permutations preserving a marked coordinate.
    # Merge its records under all coordinate permutations before counting orbits.
    total = Counter()
    orbit_size = {}
    for line in SIX.read_text().splitlines():
        n, mask, m, d, weight = line.split()
        mask = int(mask, 16)
        if int(n) == 6 and mask >> 63 and 25 * int(d) <= 13 * int(m):
            assert mask.bit_count() == int(m)
            images = copies(mask, 6)
            key = (min(images), int(d))
            total[key] += int(weight)
            orbit_size[key] = len(images)
    assert total == orbit_size and sum(total.values()) == 387
    for (mask, degree), weight in sorted(total.items()):
        yield mask, weight, degree


def parameters(f):
    m = len(f)
    counts = Counter(x | y for x in f for y in f)
    assert len(counts) == m
    above = {x: sum((x | y) == y for y in f) for x in f}
    below = {x: sum((x | y) == x for y in f) for x in f}
    cumulative_counts = {}
    for x in sorted(f):
        cumulative_counts[x] = below[x]**2 - sum(v for y,v in cumulative_counts.items()
                                                  if (y | x) == x)
    assert cumulative_counts == dict(counts)
    moment = sum(v * v for v in below.values())
    assert sum(above[x] * counts[x] for x in f) == moment
    height = {}
    for x in sorted(f):
        height[x] = 1 + max((h for y, h in height.items() if (x | y) == x), default=-1)
    divergence = sum(c * math.log2(c / m) for c in counts.values()) / m**2
    return counts, above, moment, height, divergence


def statistic(f, counts, above, moment, height, use_height):
    """Natural-log tilt. Strict gain and its direction are decided in integers."""
    m = len(f)
    groups = defaultdict(list)
    for x in f:
        groups[(x.bit_count(), height[x] if use_height else 0)].append(x)
    denominator = math.lcm(*(len(group) for group in groups.values()))
    null_moment = 0
    base = 0.0
    active = []
    target = moment
    for group in groups.values():
        size = len(group)
        mass = sum(counts[x] for x in group)
        vals = [above[x] for x in group]
        null_moment += mass * sum(vals) * (denominator // size)
        base += mass * math.log2(mass / (size * m))
        offset = min(vals)
        target -= mass * offset
        if max(vals) > offset:
            histogram = sorted(Counter(v - offset for v in vals).items())
            active.append((mass, size, histogram))

    base /= m**2
    gap = moment * denominator - null_moment
    if not gap:
        return 0, base, 0.0, 0.0

    def evaluate(t):
        dual = t * target
        derivative = target
        for mass, size, hist in active:
            shift = max(0, t * hist[-1][0])
            terms = [(v, mult * math.exp(t * v - shift)) for v, mult in hist]
            z = sum(term for _, term in terms)
            dual -= mass * (shift + math.log(z / size))
            derivative -= mass * sum(v * term for v, term in terms) / z
        return derivative, dual / (m**2 * LN2)

    lo, hi = (-1., 0.) if gap < 0 else (0., 1.)
    while evaluate(lo)[0] < 0:
        lo *= 2
    while evaluate(hi)[0] > 0:
        hi *= 2
    for _ in range(33):
        t = (lo + hi) / 2
        if evaluate(t)[0] > 0:
            lo = t
        else:
            hi = t
    t = (lo + hi) / 2
    gain = evaluate(t)[1]
    assert gain >= -1e-12
    return (1 if gap > 0 else -1), base, gain, t


class Summary:
    def __init__(self):
        self.total = self.weight = self.strict = self.strict_weight = self.positive = 0
        self.max_gain = (-1.,)
        self.min_base = self.min_new = (math.inf,)
        self.sum_gain = 0.0

    def add(self, mask, weight, sign, base, gain, tilt, exact, degree):
        m = mask.bit_count()
        self.total += 1
        self.weight += weight
        self.strict += bool(sign)
        self.strict_weight += weight * bool(sign)
        self.positive += sign > 0
        self.max_gain = max(self.max_gain, (gain, hex(mask), m, degree, base, tilt, exact))
        self.min_base = min(self.min_base, (base / math.log2(m), hex(mask)))
        self.min_new = min(self.min_new, ((base + gain) / math.log2(m), hex(mask)))
        self.sum_gain += gain

    def show(self, label):
        print(label, "orbits,labelled,strict_orbits,strict_labelled,positive_direction",
              self.total, self.weight, self.strict, self.strict_weight, self.positive)
        print("  max_gain bits,mask,M,degree,base,lambda,fullKL", self.max_gain)
        print("  min(base/logM),min(new/logM),mean_gain_orbits",
              self.min_base, self.min_new, self.sum_gain / self.total)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=5, choices=range(1, 6))
    args = parser.parse_args()
    for n in [*range(1, args.max_n + 1), 6]:
        summaries = defaultdict(Summary)
        for mask, weight, degree in (six() if n == 6 else census(n)):
            f = rows(mask)
            if len(f) < 2:
                continue
            assert f[-1] == (1 << n) - 1
            degrees = [sum(x >> i & 1 for x in f) for i in range(n)]
            assert degree == max(degrees)
            counts, above, moment, height, exact = parameters(f)
            for use_height in (False, True):
                result = statistic(f, counts, above, moment, height, use_height)
                sign, base, gain, tilt = result
                assert base + gain <= exact + 1e-11
                labels = ["all"] if n <= 5 else []
                if 25 * degree <= 13 * len(f):
                    labels.append("p<=13/25")
                if 2 * degree == len(f):
                    labels.append("p=1/2")
                if n <= 5 and 5 * degree <= 3 * len(f):
                    labels.append("p<=3/5")
                for label in labels:
                    summaries[(label, use_height)].add(mask, weight, sign, base, gain,
                                                       tilt, exact, degree)
        for (label, height), summary in sorted(summaries.items()):
            summary.show((n, label, "size+height" if height else "size"))
        if n <= 5:
            assert summaries["all", False].total == [1, 5, 27, 329, 28959][n - 1]


if __name__ == "__main__":
    main()
