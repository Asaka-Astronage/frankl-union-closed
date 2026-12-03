"""Integer checks of the small-trace, mask and sampling inequalities."""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, product
from math import comb
from pathlib import Path
import sys

OLD = Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'
sys.path.insert(0, str(OLD))
from check_f1 import rows, six


def closed(f):
    return all(x | y in f for x, y in combinations(f, 2))


def subsets(f):
    for k in range(1, len(f) + 1):
        yield from combinations(f, k)


def check_trace(f, n, counts):
    d = len(f).bit_length() - 1
    for v in range(1 << n):
        fibres = defaultdict(list)
        for x in f:
            fibres[x & ~v].append(x & v)
        for part in fibres.values():
            df = len(part).bit_length() - 1
            for r in range(v.bit_count() + 1):
                small = sum(w.bit_count() <= r for w in part)
                assert small <= comb(r + df, r)
                counts['trace thresholds'] += 1
    assert d >= 0


@cache
def union_counts(q, t):
    hist = Counter({0: 1})
    for _ in range(t):
        nxt = Counter()
        for v, n in hist.items():
            for s in q:
                nxt[v | s] += n
        hist = nxt
    assert sum(hist.values()) == len(q) ** t
    return hist


def check(p, q, parent, n, cnt, weight=1):
    d = len(parent).bit_length() - 1
    image = {x | s for x in p for s in q}
    m = len(image)
    cnt['source and test families'] += weight
    for t in (1, 2, 3):
        hist = union_counts(q, t)
        for r in range(n + 1):
            b = min(t * r, n)
            factor = (1 << b) * comb(b + d, b)
            degrees = [sum((x & s).bit_count() <= r for s in q) for x in p]
            moment = sum(k ** t for k in degrees)
            sum_upper = 0
            for v, multiplicity in hist.items():
                k = sum(not s & ~v for s in q)
                num = sum((x & v).bit_count() <= b for x in p)
                assert multiplicity <= k ** t
                assert num * k <= m * factor
                sum_upper += multiplicity * num
            assert moment <= sum_upper
            assert moment ** t <= (m * factor) ** t * len(hist) * len(q) ** (t*(t-1))
            assert sum(degrees) ** t <= len(p) ** (t-1) * moment
            cnt['moment bounds'] += weight
            if (m*factor)**t*len(hist) < (len(p)*len(q))**t:
                cnt['nontrivial density bounds'] += weight


def run():
    # Every nonempty P,Q on up to two bits, and every closed ambient G containing P.
    for n in (1, 2):
        families = list(subsets(range(1 << n)))
        cnt = Counter()
        for g in (f for f in families if closed(f)):
            check_trace(g, n, cnt)
            for p in subsets(g):
                for q in families:
                    check(p, q, g, n, cnt)
        print('full P,Q,G n =', n, dict(cnt), flush=True)

    # Every three-bit closed action, including every test subfamily of its multipliers.
    n = 3
    families = list(subsets(range(1 << n)))
    cnt = Counter()
    for g in (f for f in families if closed(f)):
        check_trace(g, n, cnt)
        multipliers = [s for s in range(1 << n) if all(x|s in g for x in g)]
        for q in subsets(multipliers):
            check(g, q, g, n, cnt)
    print('all closed targets and partial multiplier tests n = 3', dict(cnt), flush=True)

    # Direct check of all small traces in every four-point union-closed family.
    cnt = Counter()
    for g in subsets(range(16)):
        if closed(g):
            cnt['families'] += 1
            check_trace(g, 4, cnt)
    print('all trace fibres n = 4', dict(cnt), flush=True)

    # Compute with orbit weights; the cache is only an execution optimisation.
    cnt = Counter()
    for mask, weight, m in six():
        f = rows(mask)
        if len(f) != 2*m or any(sum(bool(x & (1<<i)) for x in f) != m for i in range(6)):
            continue
        cnt['families'] += weight
        for i, j in combinations(range(6), 2):
            tags = (1<<i) | (1<<j)
            cells = [tuple(x & ~tags for x in f if x & tags == pat)
                     for pat in (0, 1<<i, 1<<j, tags)]
            zero, a, b, top = cells
            cnt['tag pairs'] += weight
            if not a:
                cnt['twins'] += weight
                continue
            outputs = tuple(sorted({x|y for x in a for y in b}))
            assert set(outputs) <= set(top)
            for arm in (a, b, outputs):
                assert all(x|s in arm for x in arm for s in zero)
                check(arm, zero, arm, 4, cnt, weight)
            cnt['arm-zero incidences'] += weight*len(zero)*(len(a)+len(b))
            cnt['arm-zero disjoint'] += weight*sum(not x&s for x in a+b for s in zero)
    print('physical fair families n = 6', dict(cnt), flush=True)


if __name__ == '__main__':
    run()
