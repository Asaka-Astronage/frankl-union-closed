"""Construct an exactly fair four-cell set system, dropping within-arm closure."""
from itertools import product


def parts(mask):
    value = mask
    while True:
        yield value
        if not value:
            return
        value = (value-1) & mask


def model(b):
    d, r = 2**b, 4**b
    t = 2*d
    c, e = (1 << b)-1, ((1 << b)-1) << b
    p = ((1 << r)-1) << (2*b)
    q = p << r
    pts_p = [1 << (2*b+i) for i in range(r)]
    pts_q = [v << r for v in pts_p]

    def arm(centre, active, points, other):
        groups = [sum(points[i::t]) for i in range(t)]
        regular = {flag | value | point | other
                   for flag, value, point in product((0,centre), parts(active), points)}
        special = {centre} | {centre | group for group in groups}
        return regular | special

    a = arm(c,e,pts_p,q)
    right = arm(e,c,pts_q,p)
    size = 2*d*r+t+1
    assert len(a) == len(right) == size
    j = {x | y for x in a for y in right}
    assert len(j) == d*d+4*r+(t+1)**2
    n = 2*b+2*r
    universe = (1 << n)-1
    lower = {universe ^ z for z in j}
    u,v = 1 << n, 2 << n
    cells = lower | {u|x for x in a} | {v|y for y in right} | {u|v|z for z in j}
    m = size+len(j)
    assert len(cells) == 2*m
    assert all(sum(bool(x & (1 << i)) for x in cells) == m for i in range(n+2))
    assert {z & universe for z in cells if z & (u|v) == u|v} == j
    for f, centre in ((a,c),(right,e)):
        leaves = [x for x in f if not x & centre]
        assert len(leaves) == d*r
        assert len({x | centre for x in leaves}) == len(leaves)
        assert all(x | centre in f for x in f)
    # Missing unions in the left 10 cell. For the same D trace, two distinct P letters are used.
    assert (q|pts_p[0]) in a and (q|pts_p[1]) in a
    assert u|q|pts_p[0]|pts_p[1] not in cells
    # Leaf-leaf unions: exactly d choices on D and 1 or 2 P letters, Q always full.
    leaf_join = {x|y for x in a if not x&c for y in a if not y&c} if b <= 3 else None
    if leaf_join is not None:
        assert len(leaf_join) == d*r*(r+1)//2
    # Distribution of the two residual projections: singleton against full in each block.
    assert {(x|y)&(p|q) for x in a if not x&c for y in right if not y&e} == {p|q}
    print('b,data points,arm,j,leaves per centre,m,distinct leaf unions:',
          b,n,size,len(j),d*r,m,d*r*(r+1)//2,flush=True)


if __name__ == '__main__':
    for width in (1,2,3):
        model(width)
