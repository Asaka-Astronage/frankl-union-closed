"""Test the necessary same-arm readers in real families and in finite product covers."""
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows


def catalog(n):
    stats = Counter()
    for mask, weight, _ in census(n):
        f = rows(mask)
        if f[-1] != (1 << n)-1:
            continue
        stats['families'] += weight
        fair = [1 << i for i in range(n) if 2*sum((v >> i)&1 for v in f) == len(f)]
        for x, y in combinations(fair, 2):
            tags = x | y
            data = f[-1] ^ tags
            for tag in (x, y):
                arm = [v & data for v in f if v & tags == tag]
                if not arm:
                    continue
                keep = data
                while True:
                    groups = defaultdict(list)
                    for v in arm:
                        groups[v & keep].append(v)
                    mult = {u for u,xs in groups.items() if len(xs)>1}
                    for bit in [1 << j for j in range(n) if (data ^ keep) >> j & 1]:
                        z = {v & keep for v in arm if not v & bit}
                        for u in mult:
                            if len({bool(v & bit) for v in groups[u]}) != 2:
                                continue
                            readers = {v for v in groups if (u | v) in mult}
                            assert z <= readers
                            stats['tested_split_point_traces'] += weight
                            stats['nontrivial_reader_bound'] += weight*(len(readers)<len(groups))
                            if bit in fair:
                                dist = sum(bool(v & bit) != bool(v & tag) for v in f)
                                h = sum(v & tags == tags for v in f)
                                bound = 2*(len(readers)+len(arm)-len(groups)+h)
                                assert dist <= bound
                                stats['also_fair'] += weight
                    if not keep:
                        break
                    keep = (keep-1)&data
    print('reader census',n,dict(stats),flush=True)


def model():
    n = 12
    universe = range(1 << n)
    top = (1 << n)-1
    # Each listed part fixes five missing letters. All words on the other
    # seven slots are allowed, so the nominal cover includes many split sites.
    masks = [sum(1 << ((j+i)%n) for i in range(5)) for j in (0,3,6)]
    sites = {u for u in universe if any(not u & m for m in masks)}
    sites.add(top)
    extra = {0xaaa,0x555}
    worst = 0
    checks = 0
    allowed = sites | extra
    for u in sites - {top}:
        counts = sum((u | y) in allowed for y in universe)
        assert counts <= (len(masks) + 1 + len(extra)) * (1 << (n-5))
        worst = max(worst, counts)
        checks += 1
    print('12 binary slots: covered words, checked roots, max reader count, upper bound, S',
          len(sites)-1,checks,worst,(len(masks)+1+len(extra))*(1 << (n-5)),len(universe))


if __name__ == '__main__':
    for n in range(2,6):
        catalog(n)
    model()
