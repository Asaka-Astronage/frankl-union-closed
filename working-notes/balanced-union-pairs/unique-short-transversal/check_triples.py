"""Direct set-level tests of the transversal reduction and its converse."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'fiber-entropy' / 'finite-probes'))
from check_f1 import census, rows


def all_union_closed(n):
    full = (1 << n)-1
    for mask in range(1 << (1 << n)):
        f = rows(mask)
        if f and f[-1] == full and 0 not in f and all(u|v in f for u in f for v in f):
            yield f


def powers(f, n, t):
    return {sum(word << (n*i) for i,word in enumerate(ws)) for ws in product(f, repeat=t)}


def direct_check(n, t):
    choices = list(all_union_closed(n))
    count = Counter()
    for p,q in product(choices, repeat=2):
        if len(p) != len(q):
            continue
        minima = [row for row in q if not any(v != row and v | row == row for v in q)]
        for lo,hi in combinations(minima,2):
            x,y,z = (1 << (n*t+i) for i in range(3))
            cut = (1 << n)-1
            def add_tags(v):
                words = [(v >> (n*i)) & cut for i in range(min(t,2))]
                return v | (y if any(w & ~lo for w in words) else 0) | (z if any(w & ~hi for w in words) else 0)
            A = {v|x for v in powers(p,n,t)}
            B = {add_tags(v) for v in powers(q,n,t)}
            J = {u|v for u in A for v in B}
            assert len(J) <= 3*len({u|v for u in p for v in q})**t
            assert all(w & (y|z) for w in B)
            ordered = sorted(A, key=lambda w: (w.bit_count(),w))
            for r in range(len(A)):
                fam = (A - set(ordered[:r])) | B | J
                assert all(u|v in fam for u in fam for v in fam)
                assert sum(bool(v&x and v&(y|z)) for v in fam) == len(J)
                assert len(fam)-2*sum(bool(v&x) for v in fam) == r-len(J)
                count['families_after_deletion'] += 1
                count['ordered_joins'] += len(fam)**2
            count['ordered_inputs_and_minima_pair'] += 1
    print('direct construction data,t,actual ground:',n,t,n*t+3,dict(count),flush=True)


def converse(n):
    stat = Counter()
    for mask, weight, _ in census(n):
        f = rows(mask)
        if not f or f[-1] != 2**n-1:
            continue
        stat['families'] += weight
        bits = [1<<i for i in range(n)]
        deg = {i:sum(bool(v&i) for v in f) for i in bits}
        for x in bits:
            if deg[x] != max(deg.values()):
                continue
            for y,z in combinations([i for i in bits if i!=x],2):
                if any(not v & (x|y|z) for v in f):
                    continue
                p = [v for v in f if v & (x|y|z) == x]
                q = [v for v in f if not v&x]
                if not 0 < len(p) <= len(q):
                    continue
                both = {v for v in f if v&x and v & (y|z)}
                # The R=0 specialization is the numerically strongest case of
                # TRIPLE (1). Test it on these controls without assuming R=0.
                a, b, h = len(p), len(q), len(both)
                if a > 2*h:
                    assert h**(2*a) >= (a*b)**(a-2*h)
                    stat['R0_positive_power_checks'] += weight
                assert len(both) == deg[x]-len(p)
                assert all(u|v in both for u in p for v in q)
                for i in bits:
                    lhs = len(q)*sum(bool(v&i) for v in p) + len(p)*sum(bool(v&i) for v in q)
                    assert lhs <= deg[i]*len(q) <= (len(p)+len(both))*len(q)
                stat['marked_tests'] += weight
                if deg[x]*2<len(f):
                    stat['strict_counterexample_tests'] += weight
    print('converse census', n,dict(stat),flush=True)


def missing_max(t):
    # Left and right mask each other's private words completely.
    n = 2*t
    top = (1<<n)-1
    x,y,z = (1<<(2*n+i) for i in range(3))
    words = powers([1,2,3],2,t)
    left = {x | v | (top << n) for v in words}
    right = {top | (v << n) | (y if v&2 else 0) | (z if v&1 else 0) for v in words}
    j = {x | top | (top << n) | tag for tag in (y,z,y|z)}
    if t<=4:
        assert j == {u|v for u in left for v in right}
    r = len(left)//8
    fam = (left - set(sorted(left,key=lambda w:(w.bit_count(),w))[:r])) | right | j
    if t<=4:
        assert all(u|v in fam for u in fam for v in fam)
    assert all(v & (x|y|z) for v in fam)
    deg = [sum(bool(v & (1<<i)) for v in fam) for i in range(2*n+3)]
    assert sum(bool(v & x and v & (y|z)) for v in fam) == 3
    if t>=4:
        assert 2*deg[-3]<len(fam)<2*max(deg)
    print('three-cover control: t,N,b3,d_x,max degree',t,len(fam),3,deg[-3],max(deg))


if __name__ == '__main__':
    direct_check(2,2)
    direct_check(3,1)
    for n in range(3,6):
        converse(n)
    for t in (1,4,8):
        missing_max(t)
