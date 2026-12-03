"""Exact independent reconstruction of a two-point join matrix and its inertia."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import reduce
from itertools import combinations
from math import gcd


def rank(rows):
    """Integer row reduction over Q. Divide by row content to limit growth."""
    basis = {}
    for row in rows:
        v = list(row)
        for j in sorted(basis):
            if v[j]:
                u = basis[j]
                a, b = u[j], v[j]
                v = [a*x-b*y for x, y in zip(v, u)]
                common = reduce(gcd, v, 0)
                if common > 1:
                    v = [x//common for x in v]
        pivot = next((j for j,x in enumerate(v) if x), None)
        if pivot is not None:
            basis[pivot] = v
    return len(basis)


def certificate(rows, i, j):
    both = [z for z in rows if z&i and z&j]
    edges = defaultdict(dict)
    for z in both:
        lower = [x for x in rows if x|z == z]
        u = reduce(int.__or__, (x for x in lower if not x&j), 0)
        v = reduce(int.__or__, (x for x in lower if not x&i), 0)
        if u&i and v&j:
            edges[u][v] = z
    mate = {}
    def augment(u, seen):
        for v in edges[u]:
            if v not in seen:
                seen.add(v)
                if v not in mate or augment(mate[v], seen):
                    mate[v] = u
                    return True
        return False
    for u in edges:
        augment(u, set())
    chosen = {edges[u][v] for v,u in mate.items()}
    return {z: -len(both) if z in chosen else 1 for z in both}, len(chosen)


def direct(rows, i, j, weights):
    # Work directly with the definition h(X union Y), without avoidance parents.
    h = {x: sum(v for z,v in weights.items() if x|z == z) if x&i and x&j else 0
         for x in rows}
    diag = {}
    for x in sorted(rows, reverse=True):
        diag[x] = h[x]-sum(v for z,v in diag.items() if x|z == z)
    plus = sum(v>0 for v in diag.values())
    minus = sum(v<0 for v in diag.values())
    cross = [[h[x|y] for y in rows if y&j and not y&i]
             for x in rows if x&i and not x&j]
    return plus, minus, rank(cross)


def check(rows, i, j):
    weights, matching = certificate(rows, i, j)
    d = len(weights)
    p,n,b = direct(rows, i,j, dict.fromkeys(weights,1))
    assert d <= 2*(max(p,n)-b) <= 2*d
    sp,sn,sb = direct(rows, i,j, weights)
    assert sb == matching and sp-sb == d
    fixed_scale={z: -len(rows) if s<0 else 1 for z,s in weights.items()}
    mp,_,mb=direct(rows,i,j,fixed_scale)
    assert mp-mb==d and mb==matching
    return d,p,n,b,sp,sn,sb


def counts():
    stats=Counter()
    for mask in range(1,1<<16):
        rows=[x for x in range(16) if mask>>x&1]
        if any(not (mask>>(x|y)&1) for x,y in combinations(rows,2)):
            continue
        stats['families']+=1
        cols = {}
        for i in (1,2,4,8):
            col=tuple(x for x in rows if x&i)
            if col: cols.setdefault(col,i)
        for i,j in combinations(cols.values(),2):
            d,p,n,b,*_ = check(rows,i,j)
            stats['pairs']+=1
            stats['positive_inexact']+= max(p,n)-b<d
            stats['attained_half']+= 2*(max(p,n)-b)==d
    print('4 labels, all union-closed nonempty families:',dict(stats))


if __name__=='__main__':
    counts()
    for name,rows in [('Boolean',range(16)),('sharp',[3,5,6,7]),
                      ('scout',[0,8,11,13,14,15])]:
        print(name,'(d,+,-,rank,signed+,signed-,signed rank)',check(rows,1,2))
