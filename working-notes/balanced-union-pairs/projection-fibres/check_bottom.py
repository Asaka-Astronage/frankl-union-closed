"""Check the common entropy weights of the 00 rows, for every order on their support."""
from collections import Counter
from itertools import combinations, permutations
from functools import reduce
from operator import or_
from math import log2
from check_projection import closed_families, entropy, rows, six


def examine(f, n):
    count = Counter()
    for x, y in combinations([1 << i for i in range(n)], 2):
        tags = x | y
        d, a, b, top = ([v & ~tags for v in f if v & tags == p] for p in (0, x, y, tags))
        if not (len(d)==len(top)>0 and len(a)==len(b)>0):
            continue
        w = 0
        for v in d:
            w |= v
        mixed = {s | t for s in a for t in b}
        fibres = Counter(z & ~w for z in top)
        # Test the private blocks of every Boolean 00 cell. A base row may be nonempty.
        smallest = [v for v in d if all(v & ~r == 0 for r in d)]
        if smallest:
            base, = smallest
            atoms = [v for v in d if v != base and
                     not any(base != t != v and t & ~v == 0 for t in d)]
            if len(d) == 2**len(atoms):
                blocks = [v & ~reduce(or_, (t for t in atoms if t != v), base) for v in atoms]
                if all(blocks):
                    minima = {}
                    for z in mixed:
                        k = sum(not (block & ~z) for block in blocks)
                        e = z & ~w
                        minima[e] = min(minima.get(e,k),k)
                        assert fibres[e] >= 2**(len(atoms)-k)
                    assert sum(2**(len(atoms)-k) for k in minima.values()) <= len(d)
                    count['Boolean cells'] += 1
        for order in permutations(bit for bit in [1 << i for i in range(n)] if bit & w):
            weights = {}
            prefix = 0
            h0 = 0
            for bit in order:
                prefix |= bit
                h1 = entropy(Counter(v & prefix for v in d).values())
                weights[bit] = h1-h0
                h0 = h1
            assert abs(h0-log2(len(d)))<1e-10
            minima = {}
            for z in mixed:
                size = sum(c for bit,c in weights.items() if z & bit)
                e = z & ~w
                minima[e] = min(minima.get(e, size), size)
                assert len(d)*2**(-size) <= fibres[e]+1e-8
            kraft = sum(2**(-s) for s in minima.values())
            assert kraft <= 1+1e-10
            count['orders'] += 1
            count['equality'] += abs(kraft-1)<1e-10
            count['multiple outputs'] += len(minima)>1
    return count


if __name__ == '__main__':
    for n in (2,3,4,6):
        total = Counter()
        if n == 6:
            families = ((rows(mask), times) for mask,times,_ in six()
                        if all(2*sum(bool(s & 1<<i) for s in rows(mask)) == mask.bit_count()
                               for i in range(n)))
        else:
            families = ((f,1) for f in closed_families(n) if (1<<n)-1 in f)
        for f,times in families:
            total.update({k: v*times for k,v in examine(f,n).items()})
        print('bottom information',n, dict(total))
