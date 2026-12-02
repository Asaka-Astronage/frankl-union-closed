"""Verify the supplied five-point cover by gluing two four-point families."""
import argparse
from collections import Counter
from hashlib import sha256
from itertools import combinations, permutations
import json
import os
from pathlib import Path

for variable in ("OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "VECLIB_MAXIMUM_THREADS",
                 "MKL_NUM_THREADS", "BLIS_NUM_THREADS"):
    os.environ[variable] = "1"

import numpy as np


def insist(test, message):
    if not test:
        raise ValueError(message)


def glue_layers():
    # Enumerate all 2^15 choices on four points without the empty subset.
    pool = np.arange(0, 1 << 16, 2, dtype=np.uint32)
    valid = np.ones(len(pool), dtype=bool)
    for a, b in combinations(range(1,16), 2):
        valid &= ((pool & (1<<a)) == 0) | ((pool & (1<<b)) == 0) | (
            (pool & (1<<(a|b))) != 0)
    lower = pool[valid]
    upper = np.concatenate([lower, lower | 1])  # The upper half may contain projection 0.
    forbidden = np.zeros(len(upper), dtype=np.uint32)
    for a in range(1,16):
        for b in range(16):
            fail = ((upper & (1<<b)) != 0) & ((upper & (1<<(a|b))) == 0)
            forbidden[fail] |= 1<<a
    layers = np.concatenate([u | (upper[(forbidden & u) == 0] << 16) for u in lower])
    insist(len(np.unique(layers)) == len(layers), "duplicate layer from gluing")
    return len(lower), len(upper), layers[layers != 0]


def orbit(pivot):
    result = set()
    labels = [s for s in range(1,32) if pivot & (1<<s)]
    for perm in permutations(range(5)):
        transformed = [sum(1<<j for i,j in enumerate(perm) if s & (1<<i)) for s in labels]
        result.add(sum(1<<s for s in transformed))
    return result


def index_bits(bools):
    return int.from_bytes(np.packbits(bools, bitorder="little").tobytes(), "little")


def subgroup_checks(pivot, tree, masks, margins, stats, sums):
    # A bit now labels a candidate FAMILY, not a point or a subset of points.
    length = len(masks)
    all_bits = (1<<length) - 1
    included = [index_bits((masks & (1<<s)) != 0) for s in range(32)]
    covered = {}

    def visit(node, possible, depth):
        insist(type(node) is list and len(node) >= 2, "invalid node")
        stats["nodes"] += 1
        stats["depth"] = max(stats["depth"], depth)
        if node[0] == "split":
            insist(len(node)==5, "invalid split")
            _, a, b, left, right = node
            insist(all(type(s) is int and 1<=s<=31 for s in (a,b)) and a != b,
                   "invalid compared subsets")
            # w(a)>=w(b) implies that every positive level containing b contains a.
            l = possible & ~(included[b] & ~included[a])
            r = possible & ~(included[a] & ~included[b])
            insist((l | r) == possible, "split lost candidate")
            visit(left,l,depth+1)
            visit(right,r,depth+1)
        else:
            insist(len(node)==2 and node[0]=="dual", "invalid leaf type")
            y = node[1]
            insist(type(y) is list and len(y)==5 and
                   all(type(k) is int and k>=0 for k in y) and sum(y)>0, "invalid dual")
            y = tuple(y)
            stats["leaves"] += 1
            stats["leaf_incidences"] += possible.bit_count()
            stats["empty_leaves"] += int(not possible)
            sums.add(y)
            covered[y] = covered.get(y,0) | possible

    visit(tree,all_bits,0)
    # Group leaves sharing exactly the same integer witness before taking dot products.
    for y, bits in covered.items():
        packed = bits.to_bytes((length+7)//8,"little")
        select = np.unpackbits(np.frombuffer(packed,dtype=np.uint8),count=length,
                               bitorder="little").astype(bool)
        # Each |31 deg_i(F)-16 |F|| <= 496 for |F| <= 31.
        dtype = np.int64 if 496*sum(y) < 2**63 else object
        dot = margins[select] @ np.array(y,dtype=dtype)
        if np.any(dot < 0):
            idx = np.flatnonzero(dot<0)[0]
            raise ValueError(f"negative leaf product: pivot={pivot}, "
                             f"family={masks[select][idx]}, y={y}, dot={dot[idx]}")
        stats["integer_tests_after_grouping"] += len(dot)


def unique_dict(items):
    result = dict(items)
    insist(len(result)==len(items), "duplicate JSON key")
    return result


def main(path):
    data = path.read_bytes()
    cert = json.loads(data, object_pairs_hook=unique_dict)
    insist(cert["n"]==5 and cert["q"]=="16/31", "wrong problem or threshold")
    lower, upper, masks = glue_layers()
    size = np.bitwise_count(masks).astype(np.int16)
    margins = np.empty((len(masks),5), dtype=np.int16)
    for i in range(5):
        column = sum(1<<s for s in range(1,32) if s & (1<<i))
        margins[:,i] = 31*np.bitwise_count(masks & column).astype(np.int16) - 16*size
    negatives = set(map(int,masks[margins.sum(axis=1)<0]))
    roots = cert["cover"]
    covered = set()
    for key in roots:
        p = int(key)
        insist(str(p)==key and p in negatives, "invalid pivot")
        group = orbit(p)
        insist(covered.isdisjoint(group), "duplicate pivot orbit")
        covered.update(group)
    insist(covered == negatives, "incomplete coverage of negative uniform margins")
    stats, sums = Counter(), set()
    for key, tree in roots.items():
        p = int(key)
        inter = masks & p
        matches = (inter==masks) | (inter==p)
        stats["pivot_incidences"] += int(np.count_nonzero(matches))
        subgroup_checks(p,tree,masks[matches],margins[matches],stats,sums)
    print(f"cover_sha256={sha256(data).hexdigest()} lower_halves={lower} upper_halves={upper}")
    print(f"nonempty_layers={len(masks)} negative_layers={len(negatives)} pivot_orbits={len(roots)}")
    print(" ".join(f"{k}={v}" for k,v in sorted(stats.items())))
    print(f"distinct_duals={len(sums)} all_integer_inequalities_passed")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    main(parser.parse_args().certificate)
