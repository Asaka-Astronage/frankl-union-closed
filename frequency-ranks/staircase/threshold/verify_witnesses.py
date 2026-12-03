"""Build the listed finite families from generators and check their actual rows."""
import json
from fractions import Fraction
from functools import reduce
from itertools import combinations
from operator import or_
from pathlib import Path


def cyclic_rules(spec):
    h, s = spec['h'], spec['s']
    permutation = []
    for length in spec['cycles']:
        start = len(permutation)
        permutation.extend(start+(i+1)%length for i in range(length))
    assert len(permutation) == h
    seeds = spec['generators']
    out = []
    for i in range(s):
        out.append(seeds)
        seeds = [sum(1 << permutation[j] for j in range(h) if x >> j & 1) for x in seeds]
    assert seeds == spec['generators']
    return out


def graph_rules(spec):
    h, q, r, u = (spec[key] for key in ('h','q','r','u'))
    gate = ((1 << h)-1) ^ ((1 << (q*r+u))-1)
    blocks = [((1 << r)-1) << (i*r) for i in range(q)]
    return [[gate | a | b] for a,b in combinations(blocks, 2)]


def check(spec, rules):
    h, b, s = spec['h'], spec['b'], len(rules)
    assert b >= s
    # Adjoining all unions with each generator gives exactly its generated semilattice.
    rows = set(range(1 << h))
    for i, seeds in enumerate(rules):
        for a in seeds:
            g = a | (1 << (h+i))
            rows.update([x | g for x in rows])
    assert len(rows) == (1 << h) + spec['R']
    actual_degree = max(sum((x >> (h+i)) & 1 for x in rows) for i in range(s))
    assert actual_degree == spec['D']
    for size in range(h+s+1,h+b+1):
        rows.add((1 << size)-1)
    # Independent pairwise check. Above the core all rows are comparable
    # to each other and contain every core row.
    core_top = (1 << (h+s))-1
    core = {x for x in rows if x <= core_top}
    chain = sorted(rows-core)
    assert core_top in core
    assert all(x | y in core for x in core for y in core)
    assert all(x | y == y for x,y in zip([core_top]+chain,chain))
    n = h+b
    assert reduce(or_,rows) == (1 << n)-1
    ordered = sorted(rows)
    # Column vectors are compared as exact integers, including long chain columns.
    cols = [sum(1 << j for j,x in enumerate(ordered) if x >> i & 1) for i in range(n)]
    assert all(cols) and len(set(cols)) == n
    degrees = sorted((c.bit_count() for c in cols),reverse=True)
    m, d = len(rows), degrees[h]
    chain_value = Fraction(b,(1<<h)+b+1)
    assert Fraction(d,m) < chain_value
    return h+1,b,n,m,d,Fraction(d,m),chain_value


def main():
    for file, rules in [('search_results.json',cyclic_rules),('graph_results.json',graph_rules)]:
        path = Path(__file__).with_name(file)
        print(file, '\nk b n M d f_k chain',sep='')
        for spec in json.loads(path.read_text()):
            print(*check(spec, rules(spec)))


if __name__ == '__main__':
    main()
