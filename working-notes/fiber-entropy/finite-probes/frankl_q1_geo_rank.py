import sys, math
from itertools import combinations_with_replacement
from collections import Counter
from check_small_shapes import shapes, column_systems
from check_q1 import degrees, side
best = {}
for m in range(2, 9):
    lo = None; cnt = Counter()
    for l, r in combinations_with_replacement(shapes(m), 2):
        if not (l[3] <= r[2] and r[3] <= l[2]): continue
        for cols in column_systems(m, l, r):
            n = len(cols)
            a, b = [tuple(sum(1 << k for k, c in enumerate(cols) if not c[s] >> x & 1) for x in range(m)) for s in (0, 1)]
            j = {x | y for x in a for y in b}
            ar = side(a, b, j, n)[2]; br = side(b, a, j, n)[2]
            e = math.log(ar * br) / (2 * math.log(m))
            cnt[(min(ar, br), max(ar, br))] += 1
            w = (e, ar, br, len(j), n, a, b)
            if lo is None or w < lo: lo = w
    print(m, 'min exponent', round(lo[0], 4), 'rA,rB,|J|,n =', lo[1:5], 'A=', lo[5], 'B=', lo[6], flush=True)
    print('   (min,max) hist', dict(sorted(cnt.items())), flush=True)
