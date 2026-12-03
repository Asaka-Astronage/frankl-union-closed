"""Classify nonzero three-bit reversal discrepancies on uniform union-closed tables."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import census, rows


def tag_first(row, order):
    return sum(((row >> i) & 1) << j for j, i in enumerate(order))


def main():
    for n in range(3, 6):
        total = Counter()
        best = {}
        for mask, multiplicity, _ in census(n):
            family = rows(mask)
            if max(family) != (1 << n) - 1:
                continue
            total['families'] += multiplicity
            fair = [i for i in range(n) if 2 * sum(x >> i & 1 for x in family) == len(family)]
            for tag in combinations(fair, 3):
                total['fair triples'] += multiplicity
                others = tuple(i for i in range(n) if i not in tag)
                f = sorted(tag_first(x, tag + others) for x in family)
                c = tuple(sum(x % 8 == u for x in f) for u in range(8))
                if c[0] == c[7]:
                    continue
                for case, ok in (('any skew', True), ('full support', min(c) > 0),
                                 ('finite KL', all((c[u] == 0) == (c[7-u] == 0) for u in range(4)))):
                    if not ok:
                        continue
                    total[case] += multiplicity
                    # Lexicographic choice after putting the fixed tags first.
                    key = (len(f), f, c)
                    if case not in best or key < best[case]:
                        best[case] = key
        print(n, dict(total), best, flush=True)

if __name__ == '__main__':
    main()
