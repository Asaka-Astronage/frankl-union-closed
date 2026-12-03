#!/usr/bin/env python3
"""Decode one saved balanced pair per (a, |J|, top matching, top pairs) cell."""
from collections import Counter
import csv
from check_f1 import WORK
from check_q1 import degrees, side

DATA = WORK / "data"


def witnesses(m):
    with (DATA / f"allcodes_{m}.csv").open() as file:
        records = list(csv.DictReader(file))
    needed = {int(r[key]) for r in records for key in ("left_shape", "right_shape")}
    with (DATA / f"shapes_{m}.csv").open() as file:
        ideals = {}
        for i, row in enumerate(csv.DictReader(file)):
            shape_id = int(row.get("shape_id", i))
            if shape_id in needed:
                ideals[shape_id] = list(map(int, row["principal_ideal_row_masks"].split()))[:-1]
    for r in records:
        cols = [(ha, hb) for ha in ideals[int(r["left_shape"])]
                for hb in ideals[int(r["right_shape"])] if ha.bit_count() + hb.bit_count() == m]
        select = int(r["column_subset"])
        assert select >> len(cols) == 0
        cols = [c for k,c in enumerate(cols) if select >> k & 1]
        arms = [tuple(sorted(sum(1 << k for k,c in enumerate(cols) if not (c[side_id] >> x & 1))
                             for x in range(m))) for side_id in (0,1)]
        a,b = arms
        assert all(len(set(f)) == m and {x|y for x in f for y in f} == set(f) for f in arms)
        assert all(p+q == m for p,q in zip(degrees(a,len(cols)), degrees(b,len(cols))))
        j = {x|y for x in a for y in b}
        assert len(j) == int(r["c"])
        yield a, b, len(cols), j


def main():
    count = Counter()
    sym = Counter()
    first = {}
    worst = (2.,)
    from math import log
    for m in range(2,12):
        for a,b,n,j in witnesses(m):
            l, r = side(a,b,j,n), side(b,a,j,n)
            inter = len({x&y for x in a for y in b})
            ad = (m*m+inter-1)//inter
            base = max(l[0],r[0],l[1],r[1],ad)
            rank = max(l[2],r[2])
            base_sq = max(l[0]*r[0],l[1]*r[1],(m**4+inter**2-1)//inter**2)
            rank_sq = l[2]*r[2]
            for c,values in [(count, (base,rank,m)),(sym,(base_sq,rank_sq,m*m))]:
                k, rr, size = values
                c["all"]+=1
                c["strict"]+=rr>k
                c["rank_deficient"]+=rr<size
                c["at_or_below_2/3"]+=rr**3<=size**2
            witness = (n,m,a,b,l,r,inter,len(j))
            if rank > base:
                key = ("direct",)
                first[key] = min(first.get(key,witness),witness)
            if rank_sq > base_sq:
                key = ("swapped square",)
                first[key] = min(first.get(key,witness),witness)
            if rank < m:
                key = ("direct deficient",)
                first[key] = min(first.get(key,witness),witness)
            worst = min(worst,(log(rank_sq)/log(m*m),witness))
    print("catalogue original", dict(count))
    print("catalogue swapped squares", dict(sym))
    print("witness format n,m,A,B,(fixed,disjoint,rank) from each side,intersection size,union size")
    for k,v in first.items():print(k,v)
    print("smallest exponent for swapped square",worst)


if __name__ == "__main__":
    main()
