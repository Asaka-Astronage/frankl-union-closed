"""Independent block encoding of the 220-point example, and literal unions of its 00 cells."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from verify_cubic_fibres import balanced_slice


def block(start, size):
    return ((1 << size) - 1) << start


def material_rows():
    main = (block(0, 60), block(60, 60))
    secondary = (block(120, 12), block(132, 12))
    old = (block(144, 12), block(156, 12))
    keys = block(168, 2)
    common = block(170, 10)
    flag1 = block(180, 2)
    flag2 = block(182, 1)
    top = block(0, 220)
    rows = {top} | {top ^ (1 << x) for x in range(220)}
    both_main = main[0] | main[1]
    both_secondary = secondary[0] | secondary[1]
    both_old = old[0] | old[1]
    main_options = [[side ^ block(60*i + 20*j, 20) for j in range(3)] + [side]
                    for i, side in enumerate(main)]
    sec_options = [[side ^ block(120 + 12*i + 4*j, 4) for j in range(3)] + [side]
                   for i, side in enumerate(secondary)]
    for side in range(2):
        variable_start = 156 - 12*side
        for rank, amount, fixed_options in (
            (6, 2000, [main[side] | secondary[side]]),
            (8, 682, [main[side] | s | flag1 for s in sec_options[side]]),
            (9, 134, [m | both_secondary | flag1 | flag2 | keys for m in main_options[side]]),
        ):
            slice_rows = balanced_slice(12, rank, amount)
            for fixed, x in product(fixed_options, slice_rows):
                rows.add(common | old[side] | fixed | (x << variable_start))
    rows.add(common | both_main | both_secondary | both_old)
    for l, r in product(*sec_options):
        rows.add(common | both_main | both_old | flag1 | l | r)
    for l, r in product(*main_options):
        for k in range(4):
            rows.add(common | both_secondary | both_old | flag1 | flag2 | l | r | (k << 168))
    assert len(rows) == 10830 and sum(z.bit_count() for z in rows) == 1134130
    return rows


def run():
    rows = material_rows()
    key = block(168, 2)
    columns = [{x for x in rows if not x & (1 << i)} for i in range(120)]
    cells = [columns[20*i] & columns[60 + 20*j] for i, j in product(range(3), repeat=2)]
    for i, j in product(range(60), repeat=2):
        assert columns[i] & columns[60 + j] == cells[3*(i//20) + j//20]
    assert all(len(cell) == 272 for cell in cells)
    high = {x for x in rows if x.bit_count() >= 135}
    high_incidence = sum(len(cell & high) for cell in cells) * 400
    other_count = sum((60-(z & block(0, 60)).bit_count()) *
                      (60-(z & block(60, 60)).bit_count()) for z in high)
    assert high_incidence == other_count
    print('parent rows, both-key rows, individual-key rows', len(rows),
          sum(z & key == key for z in rows), sum(bool(z & (1 << 168)) for z in rows), flush=True)
    print('physical pairs, logical cells, rows per cell, rows of size >=135, high missing-pair incidences',
          3600, len(cells), len(cells[0]), len(high), high_incidence, flush=True)
    results = {0: set()}
    counts = Counter()
    minima = {}
    for subset in range(1, 512):
        bit = subset & -subset
        old = results[subset ^ bit]
        cell = cells[bit.bit_length()-1]
        closed = cell | old | {x|y for x in old for y in cell}
        assert closed <= rows
        results[subset] = closed
        groups = defaultdict(set)
        for x in closed:
            groups[x & ~key].add((x & key) >> 168)
        assert all(s in ({3}, {0, 1, 2, 3}) for s in groups.values())
        common = sum(x & key == key for x in closed)
        fraction = Fraction(common, len(closed))
        graph = [divmod(i, 3) for i in range(9) if subset & (1 << i)]
        deg_l, deg_r = (Counter(e[side] for e in graph) for side in range(2))
        a, c = len(deg_l), len(deg_r)
        al = a + (a >= 2)
        cr = c + (c >= 2)
        h = (len(graph) + sum(k >= 2 for k in deg_l.values()) +
             sum(k >= 2 for k in deg_r.values()) + (a >= 2 and c >= 2))
        assert common == 134*(al + cr) + al*cr
        assert len(closed) == common + 3*h
        assert sum(bool(x & (1 << 168)) for x in closed) == len(closed) - 2*h
        for xset in groups.values():
            assert 3 in xset
        counts[len(closed), common] += 1
        k = subset.bit_count()
        minima[k] = min(minima.get(k, fraction), fraction)
        if subset in (1, 511):
            print('chosen pairs, literal closure size, both-key count, individual-key count, nonkey classes',
                  k, len(closed), common, sum(bool(x & (1 << 168)) for x in closed), len(groups), flush=True)
    assert minima[9] == min(minima.values()) == Fraction(68, 71)
    print('literal count matched the graph formula on every selection')
    print('all 511 subsets; number of distinct (closure size, both-key count) outcomes',len(counts))
    print('minimum simultaneous frequency by number 1..9 of chosen pairs',*[str(minima[k]) for k in range(1,10)])

if __name__ == '__main__':
    run()
