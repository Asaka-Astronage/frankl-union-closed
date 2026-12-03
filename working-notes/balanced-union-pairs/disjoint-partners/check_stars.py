"""Finite checks for entropy estimates and exact encodings, using labelled bit sets."""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from math import lcm, log2, sqrt
from pathlib import Path
import sys

OLD = Path(__file__).resolve().parent.parent / "../fiber-entropy/finite-probes"
sys.path.insert(0, str(OLD))
from check_f1 import six, rows
from check_small_shapes import column_systems, shapes

PHI = (1 + sqrt(5)) / 2
TOL = 2e-10


def check(lower, upper):
    assert lower <= upper + TOL, (lower, upper)


def entropy(values):
    cnt = Counter(values)
    total = sum(cnt.values())
    return log2(total) - sum(f * log2(f) for f in cnt.values()) / total


@cache
def weights(sample, n):
    prefixes = [0.] + [entropy(x & ((1 << k)-1) for x in sample) for k in range(1, n+1)]
    return tuple(b-a for a, b in zip(prefixes, prefixes[1:]))


def score(x, w):
    return sum(v for i, v in enumerate(w) if x & (1 << i))


def mean_score(arm, w):
    return sum(score(x, w) for x in arm) / len(arm)


def closed_families(n):
    for mask in range(1, 1 << (1 << n)):
        f = tuple(rows(mask))
        if len(f) >= 2 and all(mask & (1 << (x | y)) for x in f for y in f):
            yield f


def menus(a, b, n, g, excess, counts, weight, full):
    # A label is either a disjoint nonempty same-arm witness, or None (failure).
    options = [[None] + [c for c in a if c and not x & c] for x in a]
    if full:
        choices = product(*options)
    else:
        # Two deterministic choices per input family (the extreme witnesses).
        choices = [tuple(row[-1] for row in options),
                   tuple(row[1] if len(row) > 1 else None for row in options)]
    size = len(a)
    for labels in choices:
        groups = defaultdict(list)
        for x, c in zip(a, labels):
            groups[c].append(x)
        e = [0.] * n
        trace = 0.
        for c, items in groups.items():
            mass = len(items) / size
            if c is not None:
                assert all(not x & c for x in items)
                trace += mass * entropy(y & c for y in b)
            for i, v in enumerate(weights(tuple(items), n)):
                e[i] += mass * v
        loss = entropy(labels)
        success = 1 - len(groups.get(None, ()))/size
        check(success * (log2(len(b))-g), trace)
        check(trace + sum(e) - mean_score(b, e), g)
        check(PHI * (sum(e)-mean_score(a, e)), log2(size))
        check(success*(log2(len(b))-g) + (1-1/PHI-excess)*log2(size) - loss, g)
        counts['menu assignments'] += weight


def stochastic_menus(a, b, n, g, excess, counts):
    # Exhaust all per-row lotteries uniform on any nonempty subset of legal labels.
    choices = []
    for x in a:
        labels = [None] + [c for c in a if c and not c & x]
        choices.append([h for k in range(1,len(labels)+1) for h in combinations(labels,k)])
    for menu in product(*choices):
        scale = lcm(*(len(h) for h in menu))
        groups = defaultdict(list)
        for x,h in zip(a,menu):
            for c in h:
                groups[c].extend([x] * (scale//len(h)))
        nobs = scale*len(a)
        info = log2(len(a))-sum(len(v)*entropy(v) for v in groups.values())/nobs
        success = 1-len(groups.get(None,()))/nobs
        check(success*(log2(len(b))-g)+(1-1/PHI-excess)*log2(len(a))-info,g)
        counts['uniform-on-subset lotteries'] += 1


def all_leaves(arm):
    return {x: next(y for y in arm if not x & y)
            for x in arm if any(not x & y for y in arm)}


def two_centres(a, b, c, d, left, right, j, n, counts, weight, excess):
    outside = ((1 << n)-1) & ~(c | d)
    sx = tuple(x & outside for x in left)
    ty = tuple(y & outside for y in right)
    mixed = {x | y for x in left for y in right}
    # For every code, decode x,y including the case of intersecting centres.
    for x, y in product(left, right):
        z = x | y
        assert ((z & d) | (x & outside), (z & c) | (y & outside)) == (x, y)
    assert len(set(sx)) <= j and len(set(ty)) <= j
    cells = defaultdict(set)
    for x, y in product(left, right):
        cells[x & d, y & c].add((x | y) & outside)
    assert sum(map(len, cells.values())) == len(mixed)
    lm, rm = Counter(x & d for x in left), Counter(y & c for y in right)
    assert sum(lm[u] * rm[v] * len(cell) for (u,v), cell in cells.items()) <= j**3
    g = log2(j)
    delta = 3*g-log2(len(left)*len(right))
    hs, ht = entropy(sx), entropy(ty)
    hmix = entropy(x | y for x, y in product(sx, ty))
    hz = entropy(x | y for x, y in product(left, right))
    check(log2(len(left)*len(right))+hmix, hz+hs+ht)
    check(hmix, delta)
    e = weights(sx, n)
    check(sum(e)-mean_score(right, e), hmix)
    check(PHI*(sum(e)-mean_score(left, e)), g)
    # For all nonempty subsets of b, the h smallest scores attain the minimal sum.
    total = 0.
    for k, value in enumerate(sorted(score(y, e) for y in b), 1):
        total += value
        check(sum(e)-total/k, 2*g-log2(k))
    for fam, buds, centre in ((a, left, c), (b, right, d)):
        packed = set(buds) | {x | centre for x in buds}
        assert packed <= set(fam) and len(packed) == 2*len(buds)
        assert all((x & outside) == ((x | centre) & outside) for x in buds)
    alpha, beta = len(left)/len(a), len(right)/len(b)
    rem = len(b)-2*len(right)
    bound = 2*alpha*(hs-g/PHI) + 2*beta*(hs-delta)
    if rem:
        bound += rem/len(b)*(hs-2*g+log2(rem))
    check(bound, (1+excess)*hs)
    counts['ordered centre pairs'] += weight
    counts['nonconstant residual both'] += weight * (len(set(sx))>1 and len(set(ty))>1)
    counts['decoded leaf pairs'] += weight*len(left)*len(right)


def audit(a, b, n, counts, weight=1, full_menu=False):
    assert len(a) == len(b)
    j = len({x | y for x in a for y in b})
    excess = max([0.] + [(sum((x >> i) & 1 for x in (*a,*b))-len(a))/len(a)
                          for i in range(n)])
    counts['pairs'] += weight
    counts['j below arm size'] += weight*(j < len(a))
    sa, sb = all_leaves(a), all_leaves(b)
    assert len(sa)*len(sb) <= j**3
    for x,y in product(sa,sb):
        z = x|y
        assert (z & (x|sb[y]), z & (sa[x]|y)) == (x,y)
    counts['arbitrary-witness triples'] += weight*len(sa)*len(sb)
    for arm, opp in ((a,b),(b,a)):
        if full_menu:
            stochastic_menus(arm,opp,n,log2(j),excess,counts)
        menus(arm, opp, n, log2(j), excess, counts, weight, full_menu)
        for c in arm:
            leaves = tuple(x for x in arm if not x & c)
            if c == 0 or not leaves:
                continue
            e = weights(leaves, n)
            h = log2(len(leaves))
            assert len({x | c for x in leaves}) == len(leaves)
            check(h-mean_score(opp,e) + entropy(y & c for y in opp), log2(j))
            check(PHI*(h-mean_score(leaves,e)), h)
            alpha = len(leaves)/len(arm)
            check(log2(len(opp)) + (2*alpha*(1-1/PHI)-excess)*h, 2*log2(j))
            counts['centres'] += weight
            for d in opp:
                buds = tuple(y for y in opp if not y & d)
                if d and buds:
                    two_centres(arm, opp, c, d, leaves, buds, j, n, counts, weight, excess)


def catalogue():
    counts = Counter()
    for size in range(2,9):
        for l,r in combinations_with_replacement(shapes(size),2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(size, l, r):
                arms = [tuple(sum(1 << i for i, col in enumerate(cols) if not col[s] >> h & 1)
                              for h in range(size)) for s in (0,1)]
                audit(*arms, len(cols), counts)
    assert counts['pairs'] == 3660
    print('reduced balanced catalogue', dict(counts), flush=True)


def physical():
    counts = Counter()
    for mask, weight, m in six():
        f = rows(mask)
        if len(f) != 2*m or any(sum((x >> i)&1 for x in f) != m for i in range(6)):
            continue
        counts['families'] += weight
        for i,k in combinations(range(6),2):
            u,v = 1<<i,1<<k
            a,b = [tuple(x ^ bit for x in f if x & (u|v) == bit) for bit in (u,v)]
            h = sum((x & (u|v)) == u|v for x in f)
            if not a:
                counts['twins'] += weight
                continue
            assert len({x|y for x in a for y in b}) <= h
            assert all(abs(sum((x>>s)&1 for x in a+b)-len(a)) <= h
                       for s in range(6) if s not in (i,k))
            audit(a,b,6,counts,weight)
    assert counts['families'] == 203 and counts['pairs'] == 2265
    print('6 physical data (orbit multiplicities)', dict(counts), flush=True)


if __name__ == '__main__':
    for n in range(1,4):
        families = list(closed_families(n))
        counts = Counter()
        for a,b in product(families, repeat=2):
            if len(a) == len(b):
                audit(a,b,n,counts,full_menu=(n<=2))
        print('all equal-size union-closed pairs', n, dict(counts), flush=True)
    catalogue()
    physical()
