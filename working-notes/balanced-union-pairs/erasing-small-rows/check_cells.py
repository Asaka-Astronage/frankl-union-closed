"""Verify transfer from bad incidences to whole rectangles and the empty-set extension."""
from collections import Counter
from functools import reduce
from itertools import combinations, product
from operator import and_
from math import comb
from check_moments import closed, subsets, six, rows


def sections(f, i, k):
    u, v = 1<<i, 1<<k
    return [tuple(x & ~(u|v) for x in f if x & (u|v) == pat)
            for pat in (0,u,v,u|v)]


def leaves(a):
    return tuple(x for x in a if any(not x & y for y in a))


def rectangles(a, b, counts):
    l, r = leaves(a), leaves(b)
    j = sorted({x|y for x in a for y in b})
    if not l or not r:
        return
    # For fixed cut the two axes are maximal. Any subrectangle is contained
    # in one of them; enumerating subrectangles as well checks the quantifier.
    by_z = {}
    for z in j:
        pairs = []
        px = [x for x in l if x|z == z]
        py = [y for y in r if y|z == z]
        for p in subsets(px):
            neighbours = [y for y in py if all(x|y == z for x in p)]
            for q in subsets(neighbours):
                assert reduce(and_, p) | reduce(and_, q) == z
                pairs.append((p,q))
        by_z[z] = pairs
    counts['rectangles'] += sum(map(len, by_z.values()))
    # All test lists of up to two different common multipliers.
    data = reduce(int.__or__, a+b, 0)
    multipliers = [s for s in range(data+1) if not s & ~data and
                   all(x|s in g for g in (a,b) for x in g)]
    for size in (1,2):
        for probes in combinations(multipliers,size):
            for rad in range(data.bit_count()+1):
                bad = lambda x: any((s&x).bit_count() <= rad for s in probes)
                bad_l = {x for x in l if bad(x)}
                bad_r = {y for y in r if bad(y)}
                thin = {z for z in j if bad(z)}
                bad_pairs = len(bad_l)*len(r) + len(bad_r)*len(l)
                for threshold in range(1,min(len(l),len(r))+1):
                    failures = set()
                    for z, rects in by_z.items():
                        for p,q in rects:
                            if min(len(p),len(q)) < threshold:
                                continue
                            if z not in thin:
                                for s in probes:
                                    hits = [(reduce(and_, t)&s).bit_count() for t in (p,q)]
                                    assert 2*max(hits) > rad
                            if 2*len(bad_l.intersection(p)) > len(p) or 2*len(bad_r.intersection(q)) > len(q):
                                failures.add(z)
                    assert len(failures-thin)*threshold**2 <= 2*bad_pairs
                    counts['finite rectangle bounds'] += 1


def extend(f, n):
    assert 0 not in f
    top = reduce(int.__or__, f)
    u, v = 1<<n, 1<<(n+1)
    g = {x|b for x in f for b in (0, u|v)} | {0, u|v, top|u, top|v}
    assert len(g) == 2*len(f)+4 and closed(g)
    for i in range(n):
        assert 2*sum(1 for x in g if x & (1<<i))-len(g) == 2*(2*sum(1 for x in f if x & (1<<i))-len(f))
    assert all(2*sum(1 for x in g if x&b)==len(g) for b in (u,v))
    return g


def audit_gadget(f, n, cnt):
    g = extend(f, n)
    cnt['empty-free families'] += 1
    for i,k in combinations(range(n), 2):
        before, after = sections(f,i,k), sections(g,i,k)
        assert [len(s) for s in after] == [2*len(s)+d for s,d in zip(before,(2,0,0,2))]
        for a,b in zip(before[1:3],after[1:3]):
            assert len(leaves(b)) == 2*len(leaves(a))
        cnt['tag pairs'] += 1


def check_power():
    # Genuine fair tagged cube on two tags and two ordinary bits.
    f = set(range(16))
    for k in (1,2,4,6):
        new = {x | (t<<4) for x in f for t in range(1<<k)}
        zero,a,b,e = sections(new,0,1)
        probes = {s<<4 for s in range(1<<k)}
        assert probes <= set(zero)
        assert all(2*sum(1 for x in new if x & (1<<i)) == len(new) for i in range(k+4))
        assert len(leaves(a))==len(a) and len(leaves(b))==len(b)
        hist = Counter()
        for x,y in product(a,b):
            z = x|y
            missed = k-(z>>4).bit_count()
            assert sum(not s&z for s in probes) == (1<<missed)
            hist[missed] += 1
        assert all(hist[t] == 16*comb(k,t)*3**(k-t) for t in range(k+1))
        total = sum(hist.values())
        print('fair cube extra bits, arm, h, pairs, pairs sharing nonempty fresh zero row',
              k,len(a),len(e),total,total-hist[0],flush=True)


if __name__ == '__main__':
    for n in (1,2):
        cnt = Counter()
        families = [f for f in subsets(range(1<<n)) if closed(f)]
        for a,b in product(families,repeat=2):
            rectangles(a,b,cnt)
        print('full nonempty labelled closed arm pairs n =',n,len(families)**2,dict(cnt),flush=True)
    for n in (2,3,4):
        cnt = Counter()
        for f in subsets(range(1,1<<n)):
            if (1<<n)-1 in f and closed(f):
                audit_gadget(f,n,cnt)
        print('all full-support empty-free inputs n =',n,dict(cnt),flush=True)
    check_power()
