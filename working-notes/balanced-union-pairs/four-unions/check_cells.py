"""Check the two deficits before the shared hole correction in actual tagged arrays."""
from collections import Counter, defaultdict
from itertools import product
from check_corners import cube_families
from check_projection import closed


def words(letters,width):
    def pack(seq):
        return sum(x << (width*i) for i,x in enumerate(seq))
    full = {pack(seq) for seq in product(letters, repeat=3)}
    single = {pack([0 if j == i else x for j in range(3)])
              for i,x in product(range(3), letters)}
    assert full.isdisjoint(single)
    return full | single, full


def cases(n):
    families = [a for a in cube_families(n) if len(a) >= 2 and closed(a)]
    def degrees(a):
        return tuple(sum(x >> i & 1 for x in a) for i in range(n))
    by_degree = defaultdict(list)
    for b in families:
        by_degree[len(b), degrees(b)].append(b)
    for a in families:
        m = len(a)
        for b in by_degree[m,tuple(m-k for k in degrees(a))]:
            yield a,b


def run(n):
    stats = Counter()
    for a,b in cases(n):
        m = len(a)
        lt,rt = 1 << n, 2 << n
        left,bulk_l = words(tuple(x | lt for x in a),n+2)
        right,bulk_r = words(tuple(x | rt for x in b),n+2)
        c = {x | y for x,y in product(left,right)}
        assert not (c & left or c & right or left & right)
        g = left | right | c
        assert len(left) == len(right) == m**3+3*m
        assert all(x & (lt | rt) == lt for x in bulk_l)
        assert all(x & (lt | rt) == rt for x in bulk_r)
        assert all(x in c for x in g if x & (lt | rt) == (lt | rt))
        for i in range(3*(n+2)):
            data = 1 << i
            fc = sum(bool(x & data) for x in c)
            physical = len(g)-2*sum(bool(x & data) for x in g)
            pair = len(left)+len(c)-sum(bool(x & data) for x in left|c)-sum(bool(x & data) for x in right|c)
            assert physical == 2*m+len(c)-2*fc and pair == physical-m
            stats['coordinate audits'] += 1
        stats['inputs'] += 1
    print('all closed balanced ordered inputs, constants allowed; n',n,dict(stats),flush=True)


if __name__ == '__main__':
    for n in range(1,4):
        run(n)
