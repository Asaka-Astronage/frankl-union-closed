"""係数3の有限表。--exact は共通分母を持つ全項を整数で表示する。"""

import argparse
from fractions import Fraction
from itertools import product
from math import comb


def floor_scaled(value, scale=1000):
    return value.numerator * scale // value.denominator


def check_small_moments():
    """各行を直接数え、全設計上の平均を二項式と突き合わせる。"""
    for h, r, s in ((4, 2, 3), (5, 2, 4), (6, 2, 3)):
        heads = range(1 << h)
        choices = [a for a in heads if a.bit_count() == r]
        totals = [0]*(s+1)
        for blocks in product(choices, repeat=s):
            for a in heads:
                active = sum(a & block == block for block in blocks)
                for t in range(active+1):
                    totals[t] += comb(active, t)
        designs = len(choices)**s
        probabilities = [Fraction(comb(h-j, r), len(choices)) for j in range(h+1)]
        for t, count in enumerate(totals):
            moment = sum(comb(h,j)*comb(s,t)*p**t for j,p in enumerate(probabilities))
            assert Fraction(count, designs) == moment
        print('small moment', h, r, s, designs, Fraction(sum(totals[3:]), designs))


def certify(h, exact=False):
    L = h.bit_length() - 1
    assert h == 2**L
    r, s = 2*L, h-3*L
    C, a, q = 2**h, 2**(h-r), comb(h, r)
    den = q**s
    q1, q2 = den // q, den // q**2
    bins = [[] for _ in range(5)]
    all_rows = [0]*5
    w_rows = [0]*5
    for j in range(h+1):
        n = comb(h-j, r)
        if s*n <= q:
            group = 0
        elif j == 0:
            group = 1
        elif 2*r*j <= h:
            group = 2
        elif r*j*j <= h*h:
            group = 3
        else:
            group = 4
        bins[group].append(j)
        full = (q+n)**s
        tail = full - den - s*n*q1 - comb(s, 2)*n*n*q2
        row_count = comb(h, j)
        all_rows[group] += row_count*full
        w_rows[group] += row_count*tail
    # E W と、大きい p 側で全行を数えた評価を独立に保持する。
    w = Fraction(sum(w_rows), den)
    assert all(0 <= tail <= full for tail, full in zip(w_rows, all_rows))
    assert w <= Fraction(w_rows[0]+sum(all_rows[1:]), den)
    triple_numerator = sum(comb(h,j)*comb(h-j,r)**3 for j in bins[0])
    assert 4*w_rows[0]*q**3 <= den*s**3*triple_numerator
    intersections = [comb(r,i)*comb(h-r,r-i) for i in range(r+1)]
    assert sum(intersections) == q
    bad_pairs = Fraction(comb(s,2)*sum(intersections[3:]), q)
    triple_bound = Fraction(comb(s,2)*comb(r,3)*r**3, h**3)
    assert bad_pairs <= triple_bound
    # 全対についての正部分の和と W は同じ設計で平均以下にできる。
    def excess(u):
        return Fraction(comb(s,2)*sum(n*max(0, 2**i-2**u)
                        for i,n in enumerate(intersections)), q)

    u = min(range(r+1), key=lambda t: (s-1)*2**t + excess(t))
    pair = Fraction((s-1)*2**u + excess(u), 2**r)
    D = a*(1+pair) + w
    Q = s*a-D-1
    rhs = (C+1)*(D-s)
    assert Q > 0
    b = max(s, 1+rhs//Q)
    assert b*Q > rhs and (b == s or (b-1)*Q <= rhs)
    divisor = Fraction(C,b)
    fields = [Fraction(h*w_rows[0],a*den)] + [
        Fraction(t, 2**s*den) for t in all_rows[1:]
    ] + [h*w/a, bad_pairs, triple_bound, h*pair, divisor]
    print(h, r, s, [len(g) for g in bins], u,
          [floor_scaled(f) for f in fields],
          'K needed <=', s-divisor.__floor__())
    print('bad-pair expectation / triple bound / pair increment / b:',
          bad_pairs, triple_bound, pair, b)
    if exact:
        print('q, q^s, a, E W numerators, all-row numerators, triple numerator:',
              q, den, a, w_rows, all_rows[1:], triple_numerator)
        print('E bad pairs, union bound, pair/a, E W, D, Q, b, C/b:',
              bad_pairs, triple_bound, pair, w, D, Q, b, divisor)
    return divisor


if __name__ == '__main__':
    import sys
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--exact', action='store_true')
    args = parser.parse_args()
    if args.exact and hasattr(sys, 'set_int_max_str_digits'):
        sys.set_int_max_str_digits(0)
    check_small_moments()
    for size in (64, 128, 256, 512, 1024):
        value = certify(size, args.exact)
        assert value >= size-3*(size.bit_length()-1)-20 > 0
