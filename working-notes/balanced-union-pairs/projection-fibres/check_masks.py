"""Check the two entropy estimates on every ordered pair of three-point UC supports."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import log2
from check_projection import closed_families, entropy


@lru_cache(None)
def distribution(f, mask):
    return Counter(x & mask for x in f)


@lru_cache(None)
def information(f, mask):
    return entropy(distribution(f, mask).values())


@lru_cache(None)
def union_information(f, mask, copies):
    weights = distribution(f, mask)
    summed = Counter({0: 1})
    for _ in range(copies):
        nxt = Counter()
        for a, v in summed.items():
            for b, w in weights.items():
                nxt[a | b] += v * w
        summed = nxt
    assert summed.keys() <= weights.keys()
    return entropy(summed.values())


def binary(p):
    return -p*log2(p)-(1-p)*log2(1-p)


def main(n):
    families = list(closed_families(n))
    bits = [1 << i for i in range(n)]
    degrees = {f: [sum(bool(x & b) for x in f)/len(f) for b in bits] for f in families}
    stats = Counter()
    for source, other in product(families, repeat=2):
        mixed = {x | y for x in source for y in other}
        for e in range(1 << n):
            support_size = len(distribution(source, e))
            q = len({z & e for z in mixed})
            gap = max([0]+[p+r-1 for bit,p,r in zip(bits,degrees[source],degrees[other]) if e & bit])
            for t, s in ((3/8,2),(1/4,2),(1/8,5),(1/32,22)):
                if gap >= t:
                    continue
                low = sum(b for b,p in zip(bits,degrees[source]) if e & b and p <= t)
                high = e ^ low
                kappa = binary((1-t)**s)/binary(t)
                lower = union_information(source,low,s)
                visible = sum(information(source,high & ~y) for y in other)/len(other)
                assert kappa*information(source,low) <= lower+1e-11 <= log2(support_size)+2e-11
                assert (t-gap)*information(source,high) <= visible+1e-11 <= log2(q)+2e-11
                assert information(source,e) <= log2(q)/(t-gap)+log2(support_size)/kappa+1e-11
                stats['tests'] += 1
                stats['both entropies positive'] += min(information(source,low),information(source,high))>0
    print(n, 'points, ordered pairs', len(families)**2, dict(stats))


if __name__ == '__main__':
    for n in (1,2,3):
        main(n)
