"""Landscape of p_max under single moves (add an addable set / remove a join-irreducible member),
ground set fixed = [n], families contain the empty set or not (both allowed), support = [n].
Reports the local minima (no single move strictly lowers p_max)."""
import sys
from fractions import Fraction as Fr
from collections import Counter
n = int(sys.argv[1]); full = (1 << n) - 1
order = sorted(range(0, 1 << n), key=lambda s: -bin(s).count("1"))
fams = []
def rec(i, F):
    if i == len(order):
        s = 0
        for a in F: s |= a
        if s == full and len(F) >= 2: fams.append(frozenset(F))
        return
    S = order[i]
    rec(i + 1, F)
    Fs = set(F)
    if all((S | a) in Fs for a in F):
        F.append(S); rec(i + 1, F); F.pop()
rec(0, [])
def pmax(F):
    return max(Fr(sum(a >> i & 1 for a in F), len(F)) for i in range(n))
def uc(F):
    return all((a | b) in F for a in F for b in F)
P = {F: pmax(F) for F in fams}
loc = Counter(); examples = {}
for F in fams:
    v = P[F]; ismin = True
    for B in range(1 << n):
        if B in F:
            G = F - {B}
        else:
            G = F | {B}
        if G in P and P[G] < v:   # G in P  <=> union-closed, support [n], >=2 members
            ismin = False; break
    if ismin:
        loc[v] += 1; examples.setdefault(v, sorted(F))
print("n", n, "families", len(fams), "local minima by p_max:")
for v in sorted(loc): print("  ", v, loc[v], "e.g.", examples[v])
