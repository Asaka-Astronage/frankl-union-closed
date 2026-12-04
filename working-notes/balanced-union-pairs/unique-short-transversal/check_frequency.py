"""Actual small three-filter families and integer bounds for a finite three-dimensional grid."""
from collections import Counter
from itertools import combinations, product
from math import comb, prod
from check_sparse import generate


def verify_cells(word_bits, filters):
    tag = 1 << word_bits
    singles = {w | ((1 << i)*tag) for i,g in enumerate(filters) for w in g}
    actual = generate(singles)
    cells = {}
    for t in range(1,8):
        shared = set.intersection(*(filters[i] for i in range(3) if t>>i&1))
        cells[t] = {w | t*tag for w in shared}
    assert actual == set.union(*cells.values())
    return len(actual)


def seven():
    word_bits = 4
    full_cube = range(1<<word_bits)
    filters = [{w for w in full_cube if w & m == m} for m in full_cube]
    cases = Counter()
    for cuts in product(filters,repeat=3):
        cases['tables'] += 1
        cases['total_rows'] += verify_cells(word_bits,cuts)
    print('7 physical points: all triples of principal filters',dict(cases))


def actual_grid():
    positions = list(product(range(2),repeat=3))
    planes = [[sum(1<<j for j,v in enumerate(positions) if v[i]==b) for b in (0,1)]
              for i in range(3)]
    counts = []
    for options in product((1,2,3),repeat=3):
        filters = [{w for w in range(256) if any((opt>>b)&1 and w&plane==plane
                                                  for b,plane in enumerate(pair))}
                   for opt,pair in zip(options,planes)]
        counts.append(verify_cells(8,filters))
    print('11 physical points: all nonempty plane menus on 2x2x2',
          len(counts),'min/max rows',min(counts),max(counts))


def certificate():
    # The input is an honest one-bit powerset. All error bounds are counts.
    m,k,n = 24,2,1
    choices = (5,2,2)
    sizes = []
    for a in choices:
        masks = {frozenset((i,(i+d)%m)) for d in range(1,a+1) for i in range(m)}
        assert len(masks)==m*a and all(sum(i in w for w in masks)==k*a for i in range(m))
        sizes.append(len(masks))
    B = 1 << ((m-k)*m*m*n)
    pair = 1 << ((m-k)**2*m*n)
    triple = 1 << ((m-k)**3*n)
    singleton_lo = [s*B-comb(s,2)*(B >> (m*m*n)) for s in sizes]
    multi_hi = sum(a*b*pair for a,b in combinations(sizes,2))+prod(sizes)*triple
    total_lo, total_hi = sum(singleton_lo), sum(sizes)*B+multi_hi
    # Count each pinned data bit exactly across the single-face multiset.
    data_hi = sum(sizes)*B*(m+k)//(2*m)+multi_hi
    x_lo, x_hi = singleton_lo[0], sizes[0]*B+multi_hi
    assert 5555*total_hi < 10000*x_lo and 10000*x_hi < 5556*total_lo
    assert 1000*data_hi<542*total_lo and sizes[1]*B+multi_hi < x_lo
    assert all(6*s>total_hi for s in singleton_lo)
    assert multi_hi*(1<<1000)<total_lo
    print('integer 24x24x24 grid certificate: 0.5555 < p_x < 0.5556, data < 0.542, '
          'all multi-tag rows < N/2^1000; N bit length',total_lo.bit_length())
    assert total_lo.bit_length()==total_hi.bit_length()


if __name__=='__main__':
    seven()
    actual_grid()
    certificate()
