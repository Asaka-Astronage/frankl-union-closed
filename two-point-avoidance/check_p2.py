"""Exhaustive exact check of P2 for universes of sizes 2 through 6."""

import argparse
import os
import subprocess
from fractions import Fraction
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
# Brinkmann–Deklerck, Table 1, exact universe, with the empty set.
EXPECTED = {
    2: (3, 4),
    3: (14, 45),
    4: (165, 2271),
    5: (14480, 1373701),
    6: (108281182, 75965474236),
}
QUARTER = Fraction(1, 4)


def check(executable, n):
    lines = subprocess.check_output([executable, str(n)], text=True).splitlines()
    iso, labeled, eligible_labeled = map(int, lines[0].split())
    if (iso, labeled) != EXPECTED[n]:
        raise RuntimeError(f"Enumeration count mismatch for n={n}: {iso}, {labeled}")
    rows = [tuple(map(int, line.split())) for line in lines[1:]]
    maxima = []
    for empty in (0, 1):
        # At fixed m all families share a denominator. Minima per family
        # and maxima within a row are therefore obtained by comparing counts.
        by_size = {
            m + empty: Fraction(avoiders + empty, m + empty)
            for m, avoiders, *_ in rows
        }
        maximum = max(by_size.values())
        maxima.append(maximum)
        equality = sum(row[3 + empty] for row in rows)
        violations = sum(row[5 + empty] for row in rows)
        if bool(violations) != (maximum > QUARTER):
            raise RuntimeError(f"Fraction and integer P2 checks disagree for n={n}")
        if not violations and bool(equality) != (maximum == QUARTER):
            raise RuntimeError(f"Fraction and integer equality checks disagree for n={n}")
        sizes = ",".join(str(m) for m, q in by_size.items() if q == maximum)
        print(
            f"{n} {empty} {iso} {labeled} {sum(row[2] for row in rows)} "
            f"{eligible_labeled} {maximum} {equality} {violations} {sizes}",
            flush=True,
        )
        if violations:
            raise SystemExit(1)
    return labeled, eligible_labeled, maxima


def brute_force(n):
    """Independent tiny check with no symmetry or extension pruning."""
    top = (1 << n) - 1
    pairs = [x | y for x, y in combinations((1 << i for i in range(n)), 2)]
    all_labeled = 0
    eligible_labeled = 0
    maxima = [Fraction(0), Fraction(0)]
    for mask in range(1 << (top - 1)):
        family = [s for s in range(1, top) if mask & (1 << (s - 1))] + [top]
        members = set(family)
        if any(x | y not in members for x, y in combinations(family, 2)):
            continue
        all_labeled += 1
        if any(all(s & (1 << i) for s in family) for i in range(n)):
            continue
        eligible_labeled += 1
        numer = min(sum(not (s & pair) for s in family) for pair in pairs)
        for empty in (0, 1):
            q = Fraction(numer + empty, len(family) + empty)
            maxima[empty] = max(maxima[empty], q)
    return all_labeled, eligible_labeled, maxima


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, choices=range(2, 7), default=6)
    args = parser.parse_args()
    print("n empty all_iso all_labeled eligible_iso eligible_labeled max_q equality_iso violations_iso extremal_sizes")
    with TemporaryDirectory(prefix=".check-p2-", dir=ROOT) as temp:
        executable = Path(temp) / "check_p2"
        subprocess.run(
            [os.environ.get("CC", "cc"), "-std=c11", "-O3", "-Wall", "-Wextra",
             "-Werror", str(ROOT / "check_p2.c"), "-o", str(executable)],
            check=True,
        )
        for n in range(2, args.max_n + 1):
            results = check(executable, n)
            if n <= 4 and brute_force(n) != results:
                raise RuntimeError(f"Direct enumeration disagrees for n={n}")


if __name__ == "__main__":
    main()
