"""Exhaustive check of 2-INJ over all union-closed families on [n] containing the empty set and
with support exactly [n] (labelled).  usage: exh.py n"""
import sys
from inj2 import holds, analyse
n = int(sys.argv[1])
full = (1 << n) - 1
order = sorted(range(1, 1 << n), key=lambda s: -bin(s).count("1"))
cnt = 0; bad = []
minpairs = None
def rec(i, F):
    global cnt
    if i == len(order):
        s = 0
        for a in F: s |= a
        if s != full: return
        cnt += 1
        G = set(F); G.add(0)
        if not holds(G):
            bad.append(sorted(G))
        return
    S = order[i]
    rec(i + 1, F)
    Fs = set(F)
    if all((S | a) in Fs for a in F):
        F.append(S)
        rec(i + 1, F)
        F.pop()
rec(0, [])
print("n", n, "families", cnt, "violations", len(bad))
for b in bad[:5]: print(b)
