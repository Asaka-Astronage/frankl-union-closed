"""Exhaust seven-point two-block constructions. Compare cell formulas to the actual join closure."""
from collections import Counter
from itertools import product
from check_cells import closure_from_generators


def labeled_tables():
    for mask in range(1, 16):
        f = {j for j in range(4) if mask >> j & 1}
        if all(x | y in f for x in f for y in f):
            yield f


def join(a, b):
    return {x | y for x in a for y in b}


def rectangle(tag, a, b):
    return {tag << 4 | u << 2 | v for u in a for v in b}


def generate(rows):
    out = set()
    for row in sorted(rows):
        out |= {v | row for v in out} | {row}
    return out


def census():
    counts = Counter()
    for p, q in product(labeled_tables(), repeat=2):
        if len(p) != len(q) or len(p) < 2:
            continue
        j = join(p,q)
        g = p | q | j
        cells = [rectangle(tag, a, b) for tag, a, b in (
            (1,p,g),(2,q,p),(4,q,q),(6,q,j),(3,j,p|j),(5,j,q|j),(7,j,j))]
        rows = set.union(*cells)
        assert rows == generate(set.union(*cells[:3]))
        expected = (len(j)*(len(p|j)+len(q|j)+len(j)),
                    (len(q)+len(j))*len(j), len(j)**2)
        part = sorted(cells[0], key=lambda v:(v.bit_count(),v))
        for r in range(len(part)):
            f = rows - set(part[:r])
            closure_from_generators(f)
            observed = (sum(bool(v&16 and v&96) for v in f),
                        sum(v&96==96 for v in f),sum(v&112==112 for v in f))
            assert observed == expected
            if {((v&1)<<1) | (v>>1) for v in p} == q:
                assert sum(bool(v&32) for v in f)==sum(bool(v&64) for v in f)
            counts['deletions_including_zero'] += 1
        counts['input_pairs'] += 1
        if len(j)<len(p):
            counts['compressing_input_pairs'] += 1
    print('7-point exhaustive two-block census',dict(counts))


def compressed(t, u):
    # P={01,11}, Q={10,11}, J={11}; all intersections are inside J.
    # A data coordinate is present on one entire side, so this is a negative
    # control for the strict-marginal input, while its join saving is genuine.
    B = 2**(t+u)
    a, b = 2**t, 2**u
    sizes = (a*(2*b-1),B,B,a,b,b,1)
    r = B//8
    total = sum(sizes)-r
    print('compressing control: t,u,N,b3,h_yz,h_xyz',t,u,total,2*b+1,a+1,1)


if __name__ == '__main__':
    census()
    for t,u in [(1,1),(6,2),(10,5),(20,10)]:
        compressed(t,u)
