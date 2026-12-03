"""Integer census of diagonal arrivals and duplicate degrees on physical projections."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


def submasks(mask):
    part = mask
    while True:
        yield part
        if part == 0:
            break
        part = (part - 1) & mask


def check(f, n, weight, stats):
    full = (1 << n) - 1
    fair = sum(1 << i for i in range(n) if 2*sum((x >> i) & 1 for x in f) == len(f))
    for i, j in combinations((i for i in range(n) if (fair >> i) & 1), 2):
        free = full ^ (1 << i) ^ (1 << j)
        cells = [[], [], [], []]
        for x in f:
            cells[((x >> i) & 1) + 2*((x >> j) & 1)].append(x & free)
        D, A, B, H = cells
        if not A:
            continue
        assert len(A) == len(B) and len(D) == len(H)
        fixed = free
        for d in D:
            fixed &= d
        for keep in submasks(free):
            fibers = [Counter(x & keep for x in c) for c in cells]
            bottom, left, right, top = fibers
            e = fixed & keep
            k = keep ^ e
            e_size = e.bit_count()
            def score(x):
                return 2*(x & e).bit_count() - e_size
            duplicates = sum((m-1)*score(x) for arm in (left,right) for x,m in arm.items())
            bare = sum(score(x) for arm in (left,right) for x in arm)
            high = sum((x & e).bit_count()*m for x,m in top.items())
            tot = sum(score(x) for c in cells for x in c)
            assert tot == bare + duplicates + 2*high
            if not (e & ~fair):
                assert bare == -duplicates - 2*high
                if bare == 0 and high > 0:
                    assert any(m > 1 and score(x) < 0 for arm in (left,right) for x,m in arm.items())
                if e:
                    stats['nonempty fair E'] += weight
            multi = len(bottom) > 1
            shared = False
            nontrivial = False
            identical = False
            variable = 0
            for d in bottom:
                variable |= d & ~e
            for c,arm in ((A,left), (B,right)):
                dest = {x|d for x in arm for d in bottom}
                assert dest <= arm.keys()
                assert len(dest) <= 2**k.bit_count()
                assert sum(arm[x] for x in dest) <= len(c)-len(arm)+len(dest)
                if multi:
                    by_output = {u: set() for u in dest}
                    for x in arm:
                        for d in bottom:
                            by_output[x|d].add(d)
                    shared |= any(len(ds) > 1 and arm[u] > 1 for u,ds in by_output.items())
                    for x in c:
                        if (x & variable) != variable:
                            continue
                        images = [{x|d for d in D if (d & keep) == z} for z in bottom]
                        common = set.intersection(*images)
                        nontrivial |= len(common) >= 2
                        identical |= len(common) >= 2 and all(im == common for im in images)
            stats['projections'] += weight
            stats['multiple 00 traces'] += weight*multi
            stats['shared multiple arm fiber'] += weight*shared
            stats['one physical input, >=2 common physical outputs'] += weight*nontrivial
            stats['one physical input, identical image sets of size >=2'] += weight*identical
            if fair == full:
                stats['all fair projections'] += weight
                if len(H) < len(A):
                    stats['all fair with h<a'] += weight


if __name__ == '__main__':
    for n in range(2,7):
        stats = Counter()
        source = census(n) if n < 6 else six()
        for mask,w,_ in source:
            f = rows(mask)
            if max(f) != (1 << n)-1:
                continue
            if n == 6 and any(sum((x >> i) & 1 for x in f)*2 != len(f) for i in range(n)):
                continue
            stats['families'] += w
            check(f,n,w,stats)
        print(n, dict(stats), flush=True)
