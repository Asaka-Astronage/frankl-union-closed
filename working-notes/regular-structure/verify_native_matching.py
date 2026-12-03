"""Verify the aggregated four-coordinate certificate and small weighted entropy counts."""
import itertools
import math
from collections import Counter
from fractions import Fraction
from pathlib import Path
from random import Random

cases = 0
sharp = []
for line in Path('native_matching_counts.log').read_text().splitlines():
    m, count, scaled, witness = map(int, line.split())
    assert count == math.comb(16, m)
    lhs = 2 ** (2 * scaled)
    rhs = m ** (12 * m)
    assert lhs <= rhs
    if lhs == rhs:
        sharp.append(m)
    cases += count
print('n=4 all nonempty supports, exact maximum weight matching in each direction:', cases)
print('sizes attaining reciprocal inequality exactly:', sharp)

rng = Random(49851)
checked = 0
for trial in range(300):
    d = rng.randrange(1, 6)
    rows = rng.sample(range(1 << d), rng.randrange(1, (1 << d) + 1))
    masses = {x: rng.randrange(1, 8) for x in rows}
    rates = [rng.randrange(1, 5) for _ in range(d)]
    arcs = []
    for i in range(d):
        left = [x for x in rows if not x & (1 << i)]
        right = [x for x in rows if x & (1 << i)]
        rng.shuffle(left)
        rng.shuffle(right)
        arcs.extend((i, x, y, rng.randrange(1, 1 + min(masses[x], masses[y])))
                    for x, y in zip(left, right))
    direct = sum((Fraction(v * rates[i],
                           sum(rates[j] for j in range(d) if (x ^ y) & (1 << j)))
                  for i, x, y, v in arcs), Fraction())
    by_order = Fraction()
    for order in itertools.permutations(range(d)):
        mask = 0
        cap = 0
        kept = 0
        prob = Fraction(1)
        remaining = sum(rates)
        for i in order:
            prob *= Fraction(rates[i], remaining)
            remaining -= rates[i]
            children = Counter()
            for x in rows:
                children[x & mask, (x >> i) & 1] += masses[x]
            cap += sum(min(children[p, 0], children[p, 1])
                       for p in {p for p, bit in children})
            kept += sum(v for j, x, y, v in arcs if j == i and not (x ^ y) & mask)
            mask |= 1 << i
        assert kept <= cap
        total = sum(masses.values())
        assert 2 ** (2 * cap) * math.prod(v ** v for v in masses.values()) <= total ** total
        by_order += prob * kept
        checked += 1
    assert by_order == direct
print('weighted random examples: 300; exact clock-order and entropy inequalities:', checked)
