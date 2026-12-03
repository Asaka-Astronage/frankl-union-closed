"""Exhaust the small uniform families; check the two frequency transformations."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, product
from math import prod


def closed(f):
    return all((x | y) in f for x in f for y in f)


def rows_in_blocks(words, width):
    return {sum(x << (width * j) for j, x in enumerate(row)) for row in words}


def pmax(f, n):
    return max(Fraction(sum((x >> i) & 1 for x in f), len(f)) for i in range(n))


def nonempty_power(f, t):
    return (len(f)**t - int(0 in f))


def top_filter(f, t, width):
    top = max(f)
    return rows_in_blocks((w for w in product(f, repeat=t) if top in w), width)


def common(f, r):
    masks = set(f)
    for _ in range(r-1):
        masks = {x & y for x in masks for y in f}
    return 0 not in masks


def audit(n):
    top = (1 << n) - 1
    stats = Counter()
    for code in range(1 << (1 << n)):
        if not code >> top & 1:
            continue
        f = {x for x in range(1 << n) if code >> x & 1}
        if not closed(f):
            continue
        stats['families'] += 1
        N = len(f)
        b = rows_in_blocks(product(f, repeat=2), n) - {0}
        assert len(b) == nonempty_power(f, 2)
        for i in range(n):
            d = sum(x >> i & 1 for x in f)
            assert sum(x >> i & 1 for x in b) == N*d
        a = f-{0}
        size = len(a)
        for t in (2,3):
            c = top_filter(a,t,n)
            assert len(c) == size**t-(size-1)**t
            assert closed(c) and common(c,2)
            if common(a,2):
                assert common(c,3)
                stats['triples'] += 1
            for i in range(n):
                d = sum(x >> i & 1 for x in a)
                assert sum((x >> i) & 1 for x in c) == d*size**(t-1)-(d-1)*(size-1)**(t-1)
            stats['lifts'] += 1
    print('support',n, dict(stats))


def numerical():
    # Full binary cube on two points; interior step uses s=3 before removing its empty row.
    size = 4**3-1
    degree = 2*4**2
    for t in (2,16,128,1024):
        num = degree*size**(t-1)-(degree-1)*(size-1)**(t-1)
        den = size**t-(size-1)**t
        p=Fraction(num,den)
        print('cube, s=3, t, floor(p*10^8), width of interval = 10^-8', t, p*10**8//1)
        assert p > Fraction(degree,size)
    # Uniform four-wise family with empty total intersection tests higher levels.
    f={31^(1<<i) for i in range(5)}|{31}
    g=top_filter(f,2,5)
    assert common(f,4) and not common(f,5)
    assert common(g,5) and closed(g)
    print('four-wise to five-wise',len(f),len(g),'input/output max',pmax(f,5),pmax(g,10))


if __name__=='__main__':
    for n in (1,2,3):
        audit(n)
    numerical()
