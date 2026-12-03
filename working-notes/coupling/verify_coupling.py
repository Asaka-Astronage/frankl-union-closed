from collections import Counter
from itertools import product
from math import comb

def fano_test(j):
    # A strictly sub-half regular intersecting system, with union closure relaxed.
    lines = [[(i+k)%7 for k in (0,1,3)] for i in range(7)]
    assert min(len(set(a)&set(b)) for a in lines for b in lines) == 1
    old_count = 7**j
    d = 7**(j-1) + 1  # the old system also needs a top row
    copies = [0]*(7*j)
    for i in range(d):
        copies[i%(7*j)] |= 1<<i
    blocks = [[sum(copies[7*k+i] for i in line) for line in lines] for k in range(j)]
    old = {sum(row) for row in product(*blocks)}
    top = (1<<d)-1
    coats = {top^(1<<i) for i in range(d)}
    g = list(old | coats | {top})
    assert len(g) == old_count + d + 1
    assert all(2*sum(row>>i & 1 for row in g) == len(g) for i in range(d))
    assert any(x|y not in old|coats|{top} for x in list(old)[:1] for y in old)
    v = min(j*(d//(7*j))-1,d-2)
    actual = min((x&y).bit_count() for x in g for y in g)
    assert actual >= v
    # Exact test of H(uniform full row | trace)>=2/g on deleting any one point.
    fewest = min(sum(n for n in Counter(x&(top^(1<<i)) for x in g).values() if n==2)
                 for i in range(d))
    assert fewest >= 2
    assert all((top^(x|y)).bit_count() >= v+d-x.bit_count()-y.bit_count() for x in g for y in g)
    print('copies',j,'d',d,'g',len(g),'v lower/actual',v,actual,'min collision mass numerator',fewest)
    return g,d,v

def tail(g,d,v,t):
    sizes = Counter(x.bit_count() for x in g)
    # Exact law of the single-arm sum of sizes across t independent blocks.
    hist = [1]
    for _ in range(t):
        new = [0]*(len(hist)+d)
        for s,n in enumerate(hist):
            if n:
                for size,ways in sizes.items():
                    new[s+size] += n*ways
        hist = new
    assert sum(hist) == len(g)**t
    bad = sum(n for s,n in enumerate(hist) if 4*s>2*t*d+t*v)
    # Coupling-independent exceptional mass is at most 2*bad/g^t.
    scale = 10**9
    ceiling = (2*bad*scale+len(g)**t-1)//len(g)**t
    print('t',t,'arms sum tail union bound <=',ceiling,'/ 10^9; common holes >=', t*v//2)
    return ceiling

g,d,v = fano_test(3)
bounds = [tail(g,d,v,t) for t in (16,64,256)]
assert bounds[-1] < bounds[0]
fano_test(4)
