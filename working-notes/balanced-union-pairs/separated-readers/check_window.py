"""Small physical models of the crossed window, degree schedule, and collision cost."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


def stats_catalog():
    # Counts of all separated (i.e. distinct column), fair families with any
    # shattering set of size >=2. Verify the entropy reference without logs.
    for n in range(2, 7):
        counts = Counter()
        for mask, weight, _ in (six() if n == 6 else census(n)):
            f = rows(mask)
            if f[-1] != (1 << n)-1:
                continue
            columns = {tuple((x >> i) & 1 for x in f) for i in range(n)}
            if not all(2*sum(col) == len(f) for col in columns):
                continue
            counts['fair_any_twins'] += weight
            for k in range(2, len(columns)+1):
                for selected in combinations(sorted(columns), k):
                    c = Counter(zip(*selected))
                    assert len(c) == 2**k and len(set(c.values())) == 1
                    counts['distinct_column_choices'] += weight
                    for first, second in combinations(range(k), 2):
                        double_zero = Counter(w for w in c if not (w[first] or w[second]))
                        assert len(double_zero) == 2**(k-2)
                        counts['tag_within_choice'] += weight
        print('fair census', n, dict(counts), flush=True)


def full_models(k):
    # Binary symbol has an empty word, so (1)'s exponential saving is tested
    # separately on the bottomless 8-point pair below. All other cell rules apply.
    cs = 6
    idx = cs-1
    half = cs//2
    split = range(idx)
    # First slot is read on the left. The k right slots are distinct from it.
    # Two dedicated slots encode the independent binary parameter in every index.
    # k=2 uses one additional free slot per index, paired frequency balances
    # over two successive slots. k=1 needs only the binary parameter.
    guards = k+1
    normal_count = 2 if k == 2 else 0
    t = guards+2+normal_count
    size = 1 << t
    top = size-1
    h = 1 << k
    p_offset = t
    q_offset = p_offset+idx
    w_offset = q_offset+idx
    tag_offset = w_offset+k
    p = ((1 << idx)-1) << p_offset
    q = ((1 << idx)-1) << q_offset
    w = ((1 << k)-1) << w_offset
    left, right = 1 << tag_offset, 2 << tag_offset

    def bit_source(side, x):
        return sum(((x >> (0 if side == 0 else 1+j)) & 1) << (w_offset+j)
                   for j in range(k))

    pure, main, cohorts = [], [], []
    for side, (tag, own, shift) in enumerate(((left, p, p_offset), (right, q, q_offset))):
        regular = {tag | own | x | bit_source(side, x) for x in range(size)}
        main.append(regular)
        pure.append(set(regular))
        cohorts.append([])
        # Each entry is a pair of values at binary parameter b=0,1,
        # or None when the independent free variable is read.
        layouts = []
        for j in range(t):
            line = [(0, 0)]*half + [(1, 1)]*(half-1)
            if j == 0:
                line[0 if side == 0 else -1] = (0, 1)
            if guards <= j < guards+2:
                # Four of the five indices vary per slot, with a different
                # constant zero index in each, so all encode the binary flag.
                frozen = j-guards
                line = [(0, 0) if i == frozen else (0, 1) for i in split]
            if j >= guards+2:
                # Every index reads the variable at least once. Four free + one
                # constant zero per position preserves the target 2 ones.
                frozen = j-guards-2
                line = [(0, 0) if i == frozen else None for i in split]
            layouts.append(line)
        for i in split:
            family = set()
            for b, letter in product(range(2), range(2 if k == 2 else 1)):
                x = sum((letter if line[i] is None else line[i][b]) << j
                        for j, line in enumerate(layouts))
                family.add(x)
            assert len(family) == h and all(x | y in family for x in family for y in family)
            cohorts[-1].append(family)
            pure[-1].update(tag | (own ^ (1 << (shift+i))) | x | bit_source(side, x)
                            for x in family)
    window = [u << w_offset for u in range(h)]
    d = {top | p | q | u for u in window}
    baseline = d | pure[0] | pure[1]
    for i in range(tag_offset+2):
        assert len(baseline)-2*sum((x >> i)&1 for x in baseline) == h
    observed_main = {x & top for x in pure[0]}
    assert len(observed_main) == size
    u = {xx for xx in window if any((x & w) | xx == xx for x in (main[0] | main[1]))}
    bank = [{tag | top | p | q | xx for xx in u} |
            {tag | top | ((p | q) ^ (1 << (shift+i))) | w for i in split}
            for tag, shift in ((left, p_offset), (right, q_offset))]
    prefixes = [p]+[p ^ (1 << (p_offset+i)) for i in split]
    suffixes = [q]+[q ^ (1 << (q_offset+i)) for i in split]
    mixed = {x | y for x in pure[0] for y in pure[1]}
    mixed_main = {x | y for x in main[0] for y in main[1]}
    bank_both = {left | right | top | pp | qq | xx for pp, qq, xx in product(prefixes, suffixes, u)}
    full = baseline | bank[0] | bank[1] | mixed | bank_both
    if k == 1:
        assert all(x | y in full for x in full for y in full)
    else:
        # Verify closure against generators. Prove the generated family equals full
        # by including each initial bank or pure row, and their mixed sums.
        generators = d | pure[0] | pure[1] | bank[0] | bank[1] | bank_both
        assert all(x | y in full for x in full for y in generators)
    for side, (tag, shift) in enumerate(((left, p_offset), (right, q_offset))):
        opposite = right if side == 0 else left
        for i, family in enumerate(cohorts[side]):
            bit = 1 << (shift+i)
            assert sum(not (r & (opposite | bit)) for r in full) > h
            for x in family:
                low = tag | ((p if side == 0 else q) ^ bit) | x | bit_source(side, x)
                assert low in full and (low | bit) in full
                assert all((low | y) == (low | bit | y) for y in main[side])
    assert len({x & w for x in d}) == h and len({x & (p | q) for x in d}) == 1
    # Physical rows before final repair: no claim of strict deficiency at this size.
    deficits = [len(full)-2*sum((x >> i)&1 for x in full) for i in range(tag_offset+2)]
    print('binary model k,t,S,h,physical rows,deficit range,main mixed,all mixed',
          k, t, size, h, len(full), (min(deficits), max(deficits)), len(mixed_main), len(mixed), flush=True)


def mixed_letter_tests():
    # Every nonconstant top-containing balanced pair on <=3 data points.
    for n in range(1, 4):
        top = (1 << n)-1
        groups = {}
        for s in range(1 << top):
            f = [v for v in range(top) if (s >> v)&1]+[top]
            if len(f) < 2 or any(x | y not in f for x in f for y in f):
                continue
            degs = tuple(sum((x >> i)&1 for x in f) for i in range(n))
            groups.setdefault((len(f), degs), []).append(f)
        count = tests = 0
        for (a, degs), lefts in groups.items():
            for f, g in product(lefts, groups.get((a, tuple(a-x for x in degs)), [])):
                count += 1
                for i in range(n):
                    bit = 1 << i
                    first = {(x | y, bool(x & bit)) for x in f for y in g}
                    second = {(x | y, bool(y & bit)) for x in f for y in g}
                    image = {(x, y, u or v) for (x,u), (y,v) in product(first, second)}
                    j = len({x | y for x in f for y in g})
                    assert len(image) >= j*j+1
                    tests += 1
        print('balanced letters / disjoint-position tests', n, count, tests)

    # Genuine nonempty 8-point letters with complete one-bit changes.
    top = 255
    faces = {top} | {top ^ (1 << i) for i in range(8)}
    f = set(range(1, 16)) | faces
    g = {x << 4 for x in range(1, 16)} | faces
    for family in (f,g):
        assert all(x | y in family for x in family for y in family)
        assert 0 not in family
    assert all(sum(bool(x & (1 << i)) for x in f)+sum(bool(x & (1 << i)) for x in g)
               == len(f) for i in range(8))
    # Allocate the exact half-unit transfer on an eight-point packet.
    # Pair entries are the two choices for the common bit, counted with
    # twice their probability to keep all operations integral.
    shifted = []
    original = []
    for side, family in enumerate((f,g)):
        baseline = [(x,x) for x in family for _ in range(10-(x == top))]
        marked = list(baseline)
        for i in range(8):
            lo = top ^ (1 << i)
            old = (lo,lo) if side == 0 else (top,top)
            marked[marked.index(old)] = (lo,top)
        def counts(pairs):
            return tuple(sum((x >> i)&1 for pair in pairs for x in pair) for i in range(8))
        original.append(counts(baseline))
        shifted.append(counts(marked))
        assert len(marked) == 10*len(family)-1
    for i in range(8):
        assert shifted[0][i] == original[0][i]+1
        assert shifted[1][i] == original[1][i]-1
        assert shifted[0][i]+shifted[1][i] == 2*(10*len(f)-2)
        assert shifted[0][i]+original[1][i] == 2*(10*len(f)-1)-1
    print('eight-point transfers, index count per side, doubled left and right differences',
          10*len(f)-1, tuple(a-b for a,b in zip(shifted[0], original[0])),
          tuple(a-b for a,b in zip(shifted[1], original[1])))
    m = {x | y for x in f for y in g}
    one = {(x | y, x) for x in f for y in g}
    two = {(x | y, y) for x in f for y in g}
    physical = {(z1, z2, a | b) for (z1,a),(z2,b) in product(one,two)}
    assert len(physical) > len(m)**2
    # At a grid side r=2 the window has 32 columns and only two letters per pure word.
    left = {a | (a<<8) | (b<<16) | (b<<24) for a,b in product(f, repeat=2)}
    right = {a | (b<<8) | (a<<16) | (b<<24) for a,b in product(g, repeat=2)}
    assert min(x.bit_count() for x in left | right) >= 4
    degrees = [sum((x >> i)&1 for x in left)+sum((x >> i)&1 for x in right) for i in range(32)]
    patterns = [[sum(((x >> i)&1)+2*((x >> j)&1)==z for family in (left,right) for x in family)
                 for z in range(4)] for i,j in combinations(range(32),2)]
    assert degrees == [len(left)]*32 and min(map(min,patterns)) > 0
    print('nonempty letters S,j; observed and lifted two-slot outputs',
          len(f), len(m), len(m)**2, len(physical))
    print('32-window uniform arms: traces L,R,union,min weight,least quadrant',
          len(left), len(right), len(left | right), min(x.bit_count() for x in left | right),
          min(map(min,patterns)), 'of', len(left)+len(right))


if __name__ == '__main__':
    stats_catalog()
    mixed_letter_tests()
    for k in (1, 2):
        full_models(k)


def biased_control(r, n):
    k = r*r
    cube = range(1 << k)
    all_u = ((1 << n)-1) << k
    all_v = all_u << n
    left, right = 1 << (k+2*n), 1 << (k+2*n+1)
    row = {sum(1 << (r*i+j) for i in range(r) for j in range(r) if s>>i&1)
           for s in range(1 << r)}
    col = {sum(1 << (r*i+j) for i in range(r) for j in range(r) if s>>j&1)
           for s in range(1 << r)}
    family = {tag | all_u | all_v | w for tag in (0,left,right,left|right) for w in cube}
    for priv in range((1 << n)-1):
        family.update(left | all_v | (priv << k) | w for w in row)
        family.update(right | all_u | (priv << (k+n)) | w for w in col)
    assert all(x | y in family for x in family for y in family)
    degrees = [sum((x >> i)&1 for x in family) for i in range(k+2*n+2)]
    assert all(2*degrees[i] == len(family) for i in [*range(k),k+2*n,k+2*n+1])
    assert all(2*freq > len(family) for freq in degrees[k:k+2*n])
    for i,j in combinations(range(len(degrees)),2):
        h = sum(bool(x & (1<<i)) and bool(x & (1<<j)) for x in family)
        assert (h == 1 << k) if (1<<i,1<<j) == (left,right) else (h > 1 << k)
    assert len({x & ((1<<k)-1) for x in family if not x & (left|right)}) == 1 << k
    print('control: r,n,total,window degree,private degree,minimum cooccurrence',
          r,n,len(family),degrees[0],degrees[k],1 << k)


if __name__ == '__main__':
    for private_size in (1, 2, 3):
        biased_control(2, private_size)
    k, n, r = 100, 200, 10
    h, extra = 1 << k, ((1 << n)-1) * (1 << r)
    assert 4*h*k < extra+2*h and 2*(r+2)+1 <= k//4
    print('r=10: 2 alpha k < 1, H < 12.5 <= k p_min by integer comparison')
