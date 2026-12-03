"""Verify the balanced alphabets, transcript collisions, and typewise hole orbits."""
from collections import Counter
from itertools import combinations_with_replacement, product
from pathlib import Path
import sys

from check_corners import column_systems, shapes

def alphabet(q):
    count = 1 << (q-1)
    u = (1 << q)-1
    v = u << q
    s = ((1 << (q*count))-1) << (2*q)
    t = s << (q*count)
    full = u | v | s | t

    def arm(fixed, extras, shift):
        root = fixed | extras
        out = {root | (z << shift) for z in range(1 << q)} | {full}
        for i in range(q):
            top = root ^ (1 << ((0 if shift else q)+i))
            out.add(top)
            for h in range(count):
                out.add(top ^ (1 << (2*q+(q*count if shift else 0)+i*count+h)))
        return tuple(sorted(out)), root

    a, x = arm(v,s,0)
    b, y = arm(u,t,q)
    return a,b,x,y,u,v,full


def audit_alphabet(q):
    a,b,x,y,u,v,full = alphabet(q)
    size = q*((1 << (q-1))+1) + (1 << q)+1
    assert len(a) == len(b) == size
    assert all(sum(z >> i & 1 for z in a+b) == size for i in range(full.bit_length()))
    trials = 0
    for arm, opposite, root, data in ((a,b,x,u),(b,a,y,v)):
        assert all(z | w in arm for z,w in product(arm, repeat=2))
        blockers = [next(w for w in opposite if data & ~w == 1 << i)
                    for i in range(full.bit_length()) if data >> i & 1]
        assert len(blockers) == q
        assert all(z == root or any(z | root | w != root | w for w in blockers)
                   for z in arm if z | root == z)
        for probes in combinations_with_replacement(opposite, q-1):
            free = data
            for w in probes:
                free &= w
            assert free
            upper = root | (free & -free)
            assert upper in arm and upper != root
            assert all(upper | w == root | w for w in probes)
            trials += 1
    print('gadget q,n,m,j,lists both arms', q,full.bit_length(),size,
          len({z | w for z,w in product(a,b)}),trials,flush=True)


def catalogue():
    # Exact two-probe recovery of a given root: look for an interval with no
    # strict same-arm extension, allowing both probes to coincide.
    counts = Counter()
    for m in range(2,9):
        for l,r in combinations_with_replacement(shapes(m),2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(m,l,r):
                a,b = [tuple(sum(1 << k for k,c in enumerate(cols) if not c[side] >> i & 1)
                             for i in range(m)) for side in (0,1)]
                counts['pairs'] += 1
                for arm, opp in ((a,b),(b,a)):
                    intersections = {v & w for v,w in combinations_with_replacement(opp,2)}
                    for x in arm:
                        deltas = [z ^ x for z in arm if z != x and z | x == z]
                        recover = any(all(d & ~h for d in deltas) for h in intersections)
                        witness = 0
                        for delta in deltas:
                            witness |= delta
                        for i in range(len(cols)):
                            smaller = witness & ~(1 << i)
                            if all(delta & smaller for delta in deltas):
                                witness = smaller
                        assert (1 << witness.bit_count()) <= m
                        probes = [next(y for y in opp if not (y >> i & 1))
                                  for i in range(len(cols)) if witness >> i & 1]
                        assert all(any(delta & ~y for y in probes) for delta in deltas)
                        counts['roots'] += 1
                        counts['never recovered'] += not recover
    print('two actual probes, balanced catalogue', dict(counts), flush=True)


def empty_slots():
    # Allowed omissions of the three move coordinates in each slot.
    small = (0,1,2,4)
    lists = [w for w in product((*small,7), repeat=4) if w.count(7) <= 1]
    count = 0
    for p,q in combinations_with_replacement(lists, 2):
        alternatives = [7 & ~(u | v) for u,v in zip(p,q)]
        assert sum(bool(z) for z in alternatives) >= 2
        count += 1
    print('four good slots, two probes, unordered profile pairs', count, flush=True)


def typed_holes(types, width):
    prior = Path(__file__).resolve().parent.parent / '../two-arm-bounds'
    sys.path.insert(0, str(prior))
    from verify_exact_balance import clone_cluster, coarse_orbits
    n = types*width
    holes = set()
    residual = 0
    for i in range(n):
        switched = (5*i+3) % 43
        residual += switched
        holes.update(sum(1 << (42*i+k) for k in h) for h in clone_cluster(switched))
    score = 378*n-38
    lower = score
    for size in range(2,width+1):
        for orbit in coarse_orbits(width,size):
            step = 42*types*len(orbit)-2*(size*len(orbit)//width)
            assert size*len(orbit) % width == 0 and 0 < step <= 42*n
            score += step
            for h,k,i in product(orbit, range(42), range(types)):
                holes.add(sum(1 << (42*(i*width+v)+k) for v in h))
    degrees = Counter()
    for hole in holes:
        bits = hole
        touched = set()
        while bits:
            bit = bits & -bits
            idx = bit.bit_length()-1
            touched.add(idx//(42*width))
            degrees[idx] += 1
            assert hole == bit or hole ^ bit in holes
            bits ^= bit
        assert len(touched) == 1
    degree, = set(degrees.values())
    assert len(degrees) == 42*n and len(holes)-2*degree == score+residual
    print('typewise repair: types,width,reachable interval,actual holes,degree',
          types,width,(lower,score+42*n),len(holes),degree,flush=True)


def guard_membership():
    # A=1,3,5,7 and B=4,6,5,7 form a three-bit absorbing pair.
    # The move from 1 to 3 is between comparable pure letters.
    a, b = (1,3,5,7), (4,6,5,7)
    common = {x | y for x,y in product(a,b)}
    assert common == set(a) & set(b) == {5,7}
    # A 2x2 torus with two slots per cell and a 3-slot translated core.
    index = lambda i,j,h: 4*(i%2)+2*(j%2)+h%2
    cores = {tuple(sorted((index(i,j,h), index(i,j,h+1), index(i,j+1,h))))
             for i,j,h in product(range(2), repeat=3)}
    cores |= {tuple(sorted(index((v//2)%2,v//4,v%2) for v in c)) for c in cores}
    def classified(word):
        return (sum(v not in common for v in word) <= 2 or
                any(all(word[i] == 7 for i in c) for c in cores))
    count = 0
    for word in product(a, repeat=8):
        if classified(word):
            continue
        for i, v in enumerate(word):
            if v == 1:
                raised = word[:i]+(3,)+word[i+1:]
                assert not classified(raised)
                count += 1
    print('pure single-letter moves preserving band classification', count, flush=True)


if __name__ == '__main__':
    for q in (2,3,4):
        audit_alphabet(q)
    catalogue()
    empty_slots()
    guard_membership()
    for k, w in ((2,3),(3,4),(4,5)):
        typed_holes(k,w)
