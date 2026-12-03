"""Integer checks of partial decoding and the dimension-free random projection."""
from collections import Counter
from functools import cache
from itertools import product
from check_corners import cube_families, edges, match, matching_size


@cache
def closed(family):
    return all(x | y in family for x, y in product(family, repeat=2))


def certificates(n, closed_families):
    total = 0
    for family in closed_families:
        for x in family:
            for c in range(1 << n):
                if c & x:
                    continue
                others = [v for v in family if v & ~x]
                if any(not (c & v) for v in others):
                    continue
                if any(not any((c & v) == (1 << i) for v in others)
                       for i in range(n) if c >> i & 1):
                    continue
                assert len({c & v for v in family}) == 1 << c.bit_count()
                assert 1 << c.bit_count() <= len(family)
                total += 1
    return total


@cache
def projected_matches(a, r, n):
    return [matching_size({(x & ~s, t & ~s) for x, t in edges(a, r)})
            for s in range(1 << n)]


@cache
def retained_edges(b, radius, n):
    return [sum(not (y & v & ~s) for y, v in edges(b, radius)) for s in range(1 << n)]


def check_radii(n, a, b, counts):
    size = 1 << n
    j = len({x | y for x in a for y in b})
    d = len(a).bit_length()-1
    counts['family pairs'] += 1
    for r, s in product(range(n+1), repeat=2):
        ma = match(a, r)
        eb = len(edges(b, s))
        if not ma or not eb:
            continue
        proj = projected_matches(a, r, n)
        surviving = retained_edges(b, s, n)
        squares = [(m*m*e) for m, e in zip(proj, surviving)]
        assert max(squares) <= (j*j*(1 << r))**2
        # Mask probabilities at p=s/(2d+s), using integer numerators.
        # When 2d=s=0 use p=1/2 instead.
        num, keep = (s, 2*d) if 2*d+s else (1, 1)
        den = num+keep
        weights = [num**mask.bit_count()*keep**(n-mask.bit_count()) for mask in range(size)]
        assert sum(weights) == den**n
        moment = sum(w*m*e for w, m, e in zip(weights, proj, surviving))
        assert moment*(1 << s)*den**(s+2*d) >= ma*eb*num**s*keep**(2*d)*den**n
        assert (ma*num**s*keep**(2*d))**2*eb <= (j*j*(1 << (r+s))*den**(s+2*d))**2
        counts['nonzero radius cases'] += 1
        counts['mask inequalities'] += size


if __name__ == '__main__':
    for n in range(1, 4):
        families = cube_families(n)
        parents = [a for a in families if closed(a)]
        counts = Counter()
        counts['minimal certificates'] = certificates(n, parents)
        for a in parents:
            for b in families:
                check_radii(n, a, b, counts)
        print('closed left, arbitrary right', n, dict(counts), flush=True)
