"""Exhaustive labeled-census checks for the exact, bottomed form of the gap."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'fiber-entropy' / 'finite-probes'))
from check_f1 import census, rows


def subsets(x):
    while True:
        yield x
        if x == 0:
            return
        x = (x-1) & x


def scan(n):
    top = 2**n-1
    stats = Counter()
    for family, weight, _ in census(n):
        f = rows(family)
        if not f or f[-1] != top:
            continue
        stats['families'] += weight
        fair = [1 << j for j in range(n) if 2*sum((w>>j)&1 for w in f) == len(f)]
        for x, y in combinations(fair, 2):
            h = sum(v & (x|y) == x|y for v in f)
            for opp in (x,y):
                tag = (x|y)^opp
                arm = [v for v in f if v & (x|y) == opp]
                if not arm:
                    continue
                other = top ^ x ^ y
                for keep in subsets(other):
                    if not keep:
                        continue
                    S = 1 << keep.bit_count()
                    if len({v & keep for v in arm}) != S:
                        continue
                    for j in range(n):
                        bit = 1 << j
                        if not (other ^ keep) & bit:
                            continue
                        positives = [v for v in arm if v & bit]
                        ones = {v & keep for v in positives}
                        zeros = {v & keep for v in arm if not v & bit}
                        stats['settings'] += weight
                        if 2*len(ones) < S:
                            assert len(zeros) == S
                            assert len(positives) <= len(arm)-S
                            stats['sparse'] += weight
                            if positives:
                                stats['sparse_nonzero'] += weight
                        if bit in fair:
                            dist = sum(bool(v & tag) != bool(v & bit) for v in f)
                            assert dist >= S or dist <= 2*(len(arm)-S+h)
                            stats['fair_reader'] += weight
    print('actual ground',n,dict(stats),flush=True)


if __name__ == '__main__':
    for n in range(2,6):
        scan(n)
