#!/usr/bin/env python3
"""Enumerate reduced balanced column systems with <=7 points and <=8 arm rows."""
import csv
from collections import Counter
from itertools import combinations_with_replacement
from math import prod
from check_balanced_catalog import DATA
from check_q1 import degrees, side


def shapes(m):
    with (DATA / f"shapes_{m}.csv").open() as f:
        for row in csv.DictReader(f):
            ideals = tuple(map(int, row["principal_ideal_row_masks"].split()))
            assert ideals[-1] == (1 << m) - 1
            need = int(row["required_bits"])
            if need.bit_count() <= 7:
                sizes = tuple(v.bit_count() for v in ideals[:-1])
                available = frozenset(sizes)
                required_sizes = {m-v for i,v in enumerate(sizes) if need >> i & 1}
                yield need, ideals[:-1], available, required_sizes


def column_systems(m,l,r):
    need = l[0] | (r[0] << m)
    cols = [(ha,hb,(1<<i)|(1<<(m+j))) for i,ha in enumerate(l[1])
            for j,hb in enumerate(r[1]) if ha.bit_count()+hb.bit_count() == m]
    suffix = [0] * (len(cols)+1)
    for i in reversed(range(len(cols))):
        suffix[i] = suffix[i+1] | cols[i][2]

    selected = []
    def visit(i, missing):
        if missing & ~suffix[i]:
            return
        slots = 7 - len(selected)
        if max((missing >> m).bit_count(), (missing & ((1<<m)-1)).bit_count()) > slots:
            return
        if i == len(cols) or not slots:
            if not missing:
                yield tuple(selected)
            return
        yield from visit(i+1, missing)
        selected.append(cols[i][:2])
        yield from visit(i+1, missing & ~cols[i][2])
        selected.pop()
    yield from visit(0, need)


def main():
    smallest = None
    for m in range(2,9):
        count = Counter()
        hist = Counter()
        for l,r in combinations_with_replacement(shapes(m),2):
            if not (l[3] <= r[2] and r[3] <= l[2]):
                continue
            for cols in column_systems(m,l,r):
                n = len(cols)
                a,b = [tuple(sum(1<<k for k,c in enumerate(cols) if not c[s] >> x & 1)
                             for x in range(m)) for s in (0,1)]
                assert len(set(a)) == len(set(b)) == m
                assert all(u+v == m for u,v in zip(degrees(a,n),degrees(b,n)))
                assert all({x|y for x in arm for y in arm} == set(arm) for arm in (a,b))
                fibers = Counter(x|y for x in a for y in b)
                inter = len({x&y for x in a for y in b})
                j = set(fibers)
                (al,ad,ar),(bl,bd,br) = side(a,b,j,n), side(b,a,j,n)
                control = max(al,ad,bl,bd,(m*m+inter-1)//inter)
                rank = max(ar,br)
                count["all"]+=1
                hist[n]+=1
                if rank>control:
                    count["better"]+=1
                    count[f"better_{n}pt"]+=1
                    witness = (n,m,a,b,control,rank,len(j))
                    if smallest is None or witness < smallest:
                        smallest = witness
                    # rank > 2^H(Q) iff rank^(m^2) prod N_z^N_z > (m^2)^(m^2).
                    if pow(rank,m*m)*prod(pow(v,v) for v in fibers.values()) > pow(m*m,m*m):
                        count["better_also_than_Shannon"]+=1
                count["rank_deficient"] += rank<m
                count["rank_equals_J"] += rank==len(j)
        print(m,dict(sorted(hist.items())),dict(count),flush=True)
    print("smallest strict gain, n,m,A,B,baseline,rank,J",smallest)


if __name__ == "__main__":
    main()
