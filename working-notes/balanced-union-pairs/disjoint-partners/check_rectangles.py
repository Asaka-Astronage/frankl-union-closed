"""Exact conditional-product couplings; every nonzero atom is verified as a Fraction."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import cache
from itertools import combinations_with_replacement, product
from check_stars import shapes, column_systems


def is_closed(rows):
    return all(x | y in rows for x in rows for y in rows)


@cache
def coupling(a,b):
    a, b = frozenset(a), frozenset(b)
    assert is_closed(a) and is_closed(b)
    before = [{x:Fraction(1,len(f)) for x in f} for f in (a,b)]
    rest = [w.copy() for w in before]
    recovered = [Counter(), Counter()]
    labels = []
    outputs = {x|y for x in a for y in b}
    for z in sorted(outputs,key=lambda w:(w.bit_count(),w)):
        axes = [tuple(x for x,w in side.items() if w and x | z == z) for side in rest]
        if not all(axes):
            continue
        assert all(x|y == z for x,y in product(*axes))
        assert all(is_closed(set(axis)) for axis in axes)
        mass = [sum(side[x] for x in axis) for side,axis in zip(rest,axes)]
        amount = min(mass)
        laws = [{x:side[x]/s for x in axis} for side,axis,s in zip(rest,axes,mass)]
        for law,source,f in zip(laws,before,(a,b)):
            assert sum(law.values()) == 1 and len(law) >= amount*len(f)
            assert all(amount*q <= source[x] for x,q in law.items())
        for side,law in zip(rest,laws):
            for x,q in law.items():
                side[x] -= amount*q
        for x,y in product(*axes):
            w = amount*laws[0][x]*laws[1][y]
            recovered[0][x] += w
            recovered[1][y] += w
        labels.append((z,amount,len(axes[0]),len(axes[1])))
    assert all(not sum(w.values()) for w in rest)
    assert recovered == before and sum(t for _,t,_,_ in labels) == 1
    assert len({z for z,_,_,_ in labels}) == len(labels) <= len(outputs)
    return tuple(labels)


def key(f):
    return tuple(sorted(f))


def integer_partition(a,b):
    left,right = set(a),set(b)
    assert len(left) == len(right)
    blocks = []
    outputs = {x|y for x in a for y in b}
    for z in sorted(outputs,key=lambda w:(w.bit_count(),w)):
        l = sorted(x for x in left if x|z == z)
        r = sorted(y for y in right if y|z == z)
        k = min(len(l),len(r))
        if k:
            l,r = l[:k],r[:k]
            assert all(x|y == z for x,y in product(l,r))
            left.difference_update(l)
            right.difference_update(r)
            blocks.append(k)
    assert not left and not right and sum(blocks) == len(a)
    return blocks


def small():
    for n in (1,2,3):
        fams = [tuple(x for x in range(1<<n) if mask>>x&1) for mask in range(1,1<<(1<<n))]
        fams = [f for f in fams if is_closed(set(f))]
        counts = Counter()
        for a,b in product(fams,repeat=2):
            rec = coupling(a,b)
            if len(a) == len(b):
                counts['integral partitions'] += 1
                counts['integral blocks'] += len(integer_partition(a,b))
            counts['pairs'] += 1
            counts['positive labels'] += len(rec)
            counts['both axes nontrivial'] += sum(l>1 and r>1 for _,_,l,r in rec)
        print('all nonempty union-closed pairs',n,dict(counts), flush=True)


def catalogue():
    counts = Counter()
    for size in range(2,9):
        for l,r in combinations_with_replacement(shapes(size),2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(size,l,r):
                a,b = [key(sum(1<<k for k, col in enumerate(cols) if not col[s]>>i&1)
                           for i in range(size)) for s in (0,1)]
                whole = coupling(a,b)
                counts['pairs'] += 1
                counts['whole-table labels'] += len(whole)
                for c,d in product(a,b):
                    if not c or not d:
                        continue
                    left = defaultdict(list)
                    right = defaultdict(list)
                    for x in a:
                        if not x&c:
                            left[x&d].append(x)
                    for y in b:
                        if not y&d:
                            right[y&c].append(y)
                    if not left or not right:
                        continue
                    counts['centre pairs'] += 1
                    for xs,ys in product(left.values(),right.values()):
                        rec = coupling(key(xs),key(ys))
                        counts['trace pairs'] += 1
                        counts['positive labels'] += len(rec)
                        counts['both axes nontrivial'] += sum(l>1 and r>1 for _,_,l,r in rec)
    print('balanced catalogue (one orientation)',dict(counts),flush=True)


def closed_star(width):
    # Round 7's closed, unbalanced star, before adjoining J. Test only the new rectangles.
    from check_model import parts
    d = 1<<width
    left_bits = d-1
    right_bits = left_bits << width
    p = (d*d-1) << (2*width)
    q = p << (2*width)
    a = {right_bits} | {s|t|q|flag for s,t,flag in product(parts(left_bits),parts(p),(0,right_bits))}
    b = {left_bits} | {s|t|p|flag for s,t,flag in product(parts(right_bits),parts(q),(0,left_bits))}
    ls,rs = defaultdict(list),defaultdict(list)
    for x in a:
        if not x&right_bits:
            ls[x&left_bits].append(x)
    for y in b:
        if not y&left_bits:
            rs[y&right_bits].append(y)
    outputs = set()
    for xs,ys in product(ls.values(),rs.values()):
        ((z,m,l,r),) = coupling(key(xs),key(ys))
        assert m == 1 and l == r == d*d
        outputs.add(z)
    assert len(outputs) == d*d
    print('closed unbalanced model: width,arm,leaves,outputs,axis lengths',width,len(a),d**3,len(outputs),d*d, flush=True)


if __name__ == '__main__':
    small()
    catalogue()
    for width in (1,2,3):
        closed_star(width)
