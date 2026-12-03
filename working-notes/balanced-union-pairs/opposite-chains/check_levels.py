"""Check the entropy balance for ordered blocks and the comparison words."""
from collections import Counter, defaultdict
from itertools import product
from math import log2
from functools import lru_cache
from check_sorting import grid_families, reflected

TOL = 2e-9


def entropy(counts):
    total = sum(counts)
    return sum(v * log2(total/v) for v in counts if v) / total


def hist_entropy(seq):
    return entropy(Counter(seq).values())


def gap(x, y):
    return tuple((i, j) if i < j else None for i, j in zip(x, y))


def sign(x, y):
    return tuple((i > j) - (i < j) for i, j in zip(x, y))


@lru_cache(maxsize=10000)
def history_cost(words):
    """Contributions s[t] = E[1{stage=t} (-log p(t|own history))]."""
    result = []
    for j in range(len(words[0])):
        hist = Counter(w[:j] for w in words)
        ext = Counter(w[:j+1] for w in words)
        costs = defaultdict(float)
        for key, weight in ext.items():
            costs[key[-1]] += weight/len(words) * log2(hist[key[:-1]]/weight)
        result.append(dict(costs))
    return result


@lru_cache(maxsize=10000)
def self_output(words, upper):
    pairs = list(product(words, repeat=2))
    select = max if upper else min
    out = [tuple(map(select, zip(x, y))) for x,y in pairs]
    joint = [(z,sign(x,y)) for z,(x,y) in zip(out,pairs)]
    by_root = defaultdict(set)
    for z,d in joint:
        by_root[z].add(d)
    for z,signs in by_root.items():
        subwords = [w for w in words if tuple(map(select, zip(w,z)))==z]
        defects = {sum(1<<k for k,(i,j) in enumerate(zip(w,z)) if i!=j) for w in subwords}
        expected = sum(1 for u,v in product(defects,repeat=2) if not u&v)
        assert expected==len(signs)
    return hist_entropy(out), hist_entropy(joint) - hist_entropy(out)


def verify(a, b):
    a,b = tuple(sorted(a)),tuple(sorted(b))
    hc_a, hc_b = history_cost(a), history_cost(b)
    mixed = [gap(x,y) for x,y in product(a,b)]
    hm = hist_entropy(mixed)
    ha, sa = self_output(a, True)
    hb, sb = self_output(b, False)
    target = 0.
    delta = 0.
    for j, (aa,bb) in enumerate(zip(hc_a,hc_b)):
        pa = Counter(x[j] for x in a)
        pb = Counter(x[j] for x in b)
        ca = cb = 0.
        for v in sorted(pa.keys() | pb.keys()):
            target += (1+ca-cb)*bb.get(v,0)
            ca += pa[v]/len(a)
            cb += pb[v]/len(b)
            target += (1+ca-cb)*aa.get(v,0)
            delta = max(delta,abs(ca-cb))
    assert hm+(ha+hb+sa+sb)/2 + TOL >= target
    lsum = log2(len(a)*len(b))
    assert target+TOL >= (1-delta)*lsum
    assert log2(len(set(mixed))) + TOL >= (.5-delta)*lsum-(sa+sb)/2
    return hm, (sa+sb)/2, delta, len(set(mixed))


def census():
    for shape in [(2,2), (3,2), (4,2), (2,2,2), (3,3)]:
        left = list(grid_families(shape))
        right = [reflected(a,shape) for a in left]
        counts = Counter()
        for a,b in product(left,right):
            hm,loss,delta,j = verify(a,b)
            counts['pairs']+=1
            counts['exact CDF']+=delta<TOL
            counts['nonzero conditional comparison entropy']+=loss>TOL
            counts['nonzero physical-gap entropy']+=hm>TOL
        print('entropy',shape,dict(counts),flush=True)
    a=((0,1),(1,0),(1,1),(2,2))
    b=((0,0),(1,1),(1,2),(2,1))
    print('sorting witness, Hgap, comparison cost, delta, j',verify(a,b))


if __name__=='__main__':
    census()
