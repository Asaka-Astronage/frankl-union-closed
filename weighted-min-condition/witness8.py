"""Exact witness on {1,...,8}. Bit i-1 represents coordinate i."""
from collections import Counter
from fractions import Fraction


def union_span(generators):
    family = {0}
    for generator in generators:
        family |= {s | generator for s in family}
    return family


def layers():
    seed = 0b00111
    # {4}, {5}, {2,4}, {1,5}, {1,2,3}. The first layer also allows {3}.
    common = [0b01000, 0b10000, 0b01010, 0b10001, seed]
    free = [1 << j for j in (5, 6, 7)]
    return [
        union_span(common + free + [0b00100]) - {0},
        union_span(common + free) - {0},
        union_span([seed] + free) - {0},
        {seed},
    ]


def audit(weights):
    if len(weights) != 256 or weights[0] != 0 or any(type(v) is not int or v < 0 for v in weights):
        raise ValueError('invalid weight vector')
    pairs = 0
    for a in range(256):
        for b in range(a,256):
            if weights[a|b] < min(weights[a],weights[b]):
                raise ValueError((a,b,weights[a],weights[b],weights[a|b]))
            pairs += 1
    total = sum(weights)
    hits = [sum(v for s,v in enumerate(weights) if s >> i & 1) for i in range(8)]
    if 2*max(hits) >= total:
        raise ValueError('no strict violation')
    print('all unordered pairs',pairs,'weights',sorted(Counter(weights).items()))
    print('total',total,'hits',hits,'delta',Fraction(max(hits),total))
    return total,hits


if __name__ == '__main__':
    families = layers()
    for F in families:
        print('layer',len(F),'hits',[sum((s>>j)&1 for s in F) for j in range(8)])
    w = [sum(v for v,F in zip((1,1,4,8), families) if s in F) for s in range(256)]
    if audit(w) != (338,[168]*8):
        raise ValueError('unexpected witness totals')
