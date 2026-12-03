"""Check each reported boundary or ranked family by rational vertex enumeration."""
from fractions import Fraction as Q
from itertools import combinations
import sys


def unique_solution(matrix):
    a = [list(map(Q, row)) for row in matrix]
    for j in range(len(a)):
        k = next((k for k in range(j, len(a)) if a[k][j]), None)
        if k is None:
            return None
        a[j], a[k] = a[k], a[j]
        pivot = a[j][j]
        a[j] = [v / pivot for v in a[j]]
        for k, row in enumerate(a):
            if k != j and row[j]:
                a[k] = [v - row[j]*u for v, u in zip(row, a[j])]
    return tuple(row[-1] for row in a)


def verify(n, mask):
    members = [s for s in range(1, 1 << n) if mask >> s & 1]
    family = {0, *members}
    assert (1 << n)-1 in family and all(a | b in family for a in family for b in family)
    degree = [sum(s >> i & 1 for s in members) for i in range(n)]
    minima = [s for s in members if not any(t != s and s & t == t for t in members)]
    rows = [tuple(s >> i & 1 for i in range(n)) + (1,) for s in minima]
    rows += [tuple(int(i == j) for i in range(n)) + (0,) for j in range(n)]
    best = None
    for basis in combinations(rows, n):
        w = unique_solution(basis)
        if w is None or min(w) < 0:
            continue
        if any(sum(v for i, v in enumerate(w) if s >> i & 1) < 1 for s in minima):
            continue
        tau = sum(w)
        score = sum(a*b for a, b in zip(w, degree))
        value = (tau, -score)
        if best is None or value < best:
            best, pi = value, tuple(v/tau for v in w)
    tau, minus_score = best
    return len(family), tau, -minus_score/(len(family)*tau), pi


def main():
    n = int(sys.argv[1])
    counts = dict(near=0, positive=0)
    total = None
    for line in sys.stdin:
        if line.startswith("total="):
            total = dict(field.split("=") for field in line.split())
            continue
        tag, *fields = line.split()
        mask, size, numerator, denominator, score = map(int, fields)
        m, tau, ex, pi = verify(n, mask)
        assert (m, tau, ex) == (size, Q(numerator, denominator), Q(score, numerator*size))
        counts[tag] += 1
        print(tag, mask, m, tau, ex, ex-Q(1, 2), ",".join(map(str, pi)), flush=True)
    assert total and counts["near"] == int(total["near"])
    print(" ".join(f"{k}={v}" for k, v in total.items()), "audited="+str(sum(counts.values())))


if __name__ == "__main__":
    main()
