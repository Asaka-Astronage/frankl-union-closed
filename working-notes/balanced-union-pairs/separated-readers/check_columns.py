"""All downsets, their least possible zero supports, and exact counting bounds."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import prod
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows


def members(bits):
    while bits:
        bit = bits & -bits
        yield bit.bit_length() - 1
        bits -= bit


def order_data(alphabet, repeat):
    width = max(alphabet).bit_length()
    words = sorted(sum(x << (i * width) for i, x in enumerate(letters))
                   for letters in product(alphabet, repeat=repeat))
    where = {x: i for i, x in enumerate(words)}
    ideals = [sum(1 << j for j, y in enumerate(words) if x | y == x) for x in words]
    ups = [sum(1 << j for j, y in enumerate(words) if x | y == y) for x in words]
    table = [[where[x | y] for y in words] for x in words]
    return words, ideals, ups, table


def all_downsets(ideals, i=0, chosen=0):
    if i == len(ideals):
        yield chosen
        return
    yield from all_downsets(ideals, i + 1, chosen)
    bit = 1 << i
    if not (ideals[i] ^ bit) & ~chosen:
        yield from all_downsets(ideals, i + 1, chosen | bit)


def closure(bits, joins):
    current = 0
    for i in members(bits):
        current |= (1 << i) | sum(1 << j for j in {joins[i][b] for b in members(current)})
    return current


def test_alphabet(name, alphabet, repeat):
    words, ideals, ups, joins = order_data(alphabet, repeat)
    size, d = len(words), len(alphabet)
    width = max(alphabet).bit_length()
    mask = (1 << width) - 1
    coordinates = [tuple((x >> (j * width)) & mask for j in range(repeat)) for x in words]
    # P_s(x) / P_0(x) at s=1/2 has denominator (2(d-1))^t.
    denom = (2 * (d - 1)) ** repeat
    tilted = [prod(d - 1 if v == max(alphabet) else 2*d - 1 for v in w) for w in coordinates]
    assert sum(tilted) == denom * size
    stats = Counter()
    worst = Fraction(0)
    for down in all_downsets(ideals):
        z = closure(down, joins)
        amb = (z ^ down).bit_count()
        if down:
            err = min((down ^ h).bit_count() for h in ideals)
            if amb:
                worst = max(worst, Fraction(err, amb))
            else:
                assert err == 0
        q = size - down.bit_count()
        qs = sum(tilted[j] for j in range(size) if not (down >> j) & 1)
        assert 2 * qs >= (q - amb) * denom
        up = 0
        for i in members(down):
            up |= ups[i]
        assert d * size * (up ^ down).bit_count() >= q * (size - q)
        for i in range(size):
            if (z >> i) & 1:
                continue
            smaller = ideals[i] & down
            if smaller:
                assert any(all(coordinates[j][c] != coordinates[i][c] for j in members(smaller))
                           for c in range(repeat))
                stats['certificates'] += 1
        stats['downsets'] += 1
        stats['positive_min_overlap'] += bool(amb)
    print(name, 't', repeat, 'words', size, dict(stats), 'max nearest nonempty ideal / min overlap', worst)


def real_census(n):
    """For every projection hiding one point test all product decompositions into two blocks."""
    totals = Counter()
    for mask, weight, _ in census(n):
        f = rows(mask)
        if f[-1] != (1 << n) - 1:
            continue
        totals['families'] += weight
        for i in range(n):
            hid = 1 << i
            keep = f[-1] ^ hid
            # Representatives of the census are modulo labels, so count every bipartition.
            z = {x for x in f if not x & hid}
            o = {x ^ hid for x in f if x & hid}
            support = z | o
            down = support - o
            assert all(a | b in z for a in z for b in z)
            assert all(a | b in o for a in o for b in support)
            left = (keep - 1) & keep
            while left:
                right = keep ^ left
                if left < right and len({x & left for x in support}) * len({x & right for x in support}) == len(support):
                    totals['product_settings'] += weight
                    totals['with_overlap'] += weight * bool(z & o)
                    for x in support - z:
                        smaller = [y for y in down if x | y == x]
                        assert any(all(y & side != x & side for y in smaller) for side in (left, right))
                        totals['exclusive_one_rows'] += weight
                left = (left - 1) & keep
    print('physical points', n, dict(totals), flush=True)


if __name__ == '__main__':
    for n in range(2, 6):
        real_census(n)
    for name, v, ts in [('chain2', (0, 1), (1, 2, 3, 4)),
                        ('chain3', (0, 1, 3), (1, 2, 3)),
                        ('bottomless3', (1, 2, 3), (1, 2, 3)),
                        ('bottomless4', (3, 5, 6, 7), (1, 2))]:
        for t in ts:
            test_alphabet(name, v, t)


def menus(alphabet, repeat, max_menu):
    words, ideals, _, _ = order_data(alphabet, repeat)
    top = max(alphabet)
    width = top.bit_length()
    coords = [{s for s in range(repeat) if (word >> (s*width)) & ((1 << width)-1) != top}
              for word in words]
    d, n, tested = len(alphabet), len(words), 0
    for k in range(1, max_menu+1):
        for menu in combinations(range(n-1), k):
            active = len(set.union(*(coords[i] for i in menu)))
            arity = max(len(coords[i]) for i in menu)
            smallest = min(ideals[i].bit_count() for i in menu)
            counts = Counter(tuple((ideals[i] >> x) & 1 for i in menu) for x in range(n))
            numerator = n**n
            denominator = prod(s**s for s in counts.values())
            assert (numerator**(arity*d) * (d-1)**((d-1)*active*smallest) >=
                    denominator**(arity*d) * d**(d*active*smallest))
            tested += 1
    print('entropy inequality, d,t,menu size bound,all menus', d, repeat, max_menu, tested)


if __name__ == '__main__':
    menus((0,1), 3, 7)
    menus((1,2,3), 3, 3)
    for t in (1,2,3,4):
        words, ideals, _, joins = order_data((3,7,12,14,15), t)
        low = {sum(z << (i*4) for i,z in enumerate(w)) for a in ((3,7),(12,14))
               for w in product(a,repeat=t)}
        down = sum(1 << i for i,x in enumerate(words) if x in low)
        amb = (closure(down, joins) ^ down).bit_count()
        err = min((down ^ ideal).bit_count() for ideal in ideals)
        assert amb == 1 and err == (1 if t == 1 else 2**t)
        print('two branches, t,words,zeros,overlap,error', t, 5**t, len(low), amb, err)
