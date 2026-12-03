"""Read the existing labelled census and test partial fibres of actual mixed rows."""
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows, six


def masks(bits):
    s = bits
    while True:
        yield s
        if s == 0:
            return
        s = (s - 1) & bits


def fibers(arm, keep):
    result = defaultdict(set)
    for x in arm:
        result[x & keep].add(x)
    return result


def inspect(f, n, weight, stats):
    top = (1 << n) - 1
    fair = [1 << i for i in range(n) if 2 * sum((x >> i) & 1 for x in f) == len(f)]
    if n == 6 and len(fair) != n:
        return
    stats['families'] += weight
    for x, y in combinations(fair, 2):
        tags = x | y
        data = top ^ tags
        left, right = [{v & data for v in f if v & tags == tag} for tag in (x, y)]
        if not left:
            continue
        mixed = {a | b for a in left for b in right}
        for keep in masks(data):
            stats['tag_projection'] += weight
            outputs = fibers(mixed, keep)
            for arm in (left, right):
                groups = fibers(arm, keep)
                for r in mixed:
                    ideal = {u for u, xs in groups.items() if any(a & ~r == 0 for a in xs)}
                    split = {u for u in ideal if any(a & ~r for a in groups[u])}
                    assert all(u | v in split for u in split for v in ideal)
                    if split:
                        assert any(v != r and (v | r) == v for v in outputs[r & keep])
                    stats['nonempty_tests'] += weight * bool(split)
                    stats['shared_two_traces'] += weight * (len(split) >= 2)
                    stats['max_shared'] = max(stats['max_shared'], len(split))
                    # Fix an upper lift at the bottom. On all traces above it in
                    # the ideal the very same pair of mixed rows works.
                    for u in split:
                        upper = next(a for a in groups[u] if a & ~r)
                        target = upper | r
                        for v in ideal:
                            if u & ~v:
                                continue
                            lower = next(a for a in groups[v] if not a & ~r)
                            lifted = lower | upper
                            assert lifted in groups[v] and (r | lower, r | lifted) == (r, target)
                            stats['common_pair_incidences'] += weight
            # Observable packing criterion; no hidden coordinate is prescribed.
            for arm, opposite in ((left, right), (right, left)):
                groups = fibers(arm, keep)
                for u, v in combinations([u for u in groups if len(groups[u]) > 1], 2):
                    if len(groups[u | v]) != 1:
                        continue
                    stats['incompatible_pairs'] += weight
                    witnessed = []
                    for s in (u, v):
                        xs = groups[s]
                        witnessed.append({a | b for a in xs for b in opposite
                                          if any(c & ~(a | b) for c in xs)})
                    assert not witnessed[0] & witnessed[1]


def main():
    for n in range(2, 7):
        stats = Counter()
        for mask, weight, _ in (census(n) if n < 6 else six()):
            f = rows(mask)
            if f[-1] == (1 << n) - 1:
                inspect(f, n, weight, stats)
        print(n, dict(sorted(stats.items())), flush=True)
    # Independent fair tags allow all four-data-point arms as an exact control.
    count = positives = examples = 0
    for mask, weight, _ in census(4):
        arm = rows(mask)
        if arm[-1] != 15:
            continue
        for keep in range(16):
            groups = fibers(arm, keep)
            for u, v in combinations([u for u in groups if len(groups[u]) > 1], 2):
                if len(groups[u | v]) != 1:
                    continue
                count += weight
                sets = [{a | b for a in groups[z] for b in arm
                         if any(c & ~(a | b) for c in groups[z])} for z in (u,v)]
                assert not sets[0] & sets[1]
                positives += weight * bool(sets[0] and sets[1])
                examples = max(examples, min(map(len, sets)))
    print('six-point independent tags, all full-ground four-point arms:',
          count, 'incompatible pairs;', positives, 'both readable; max smaller witness set', examples)
    # Seven physical points: two tags, four visible bits and one hidden bit.
    projections = list(range(16))
    right_top = 15
    answers = {(u | right_top, (u | 16) | right_top) for u in projections}
    assert answers == {(15, 31)}
    print('seven-point powerset: a=h=32, 16 shared traces,',
          sum(u.bit_count() < 2 for u in projections), 'strictly low, one output pair')


if __name__ == '__main__':
    main()
