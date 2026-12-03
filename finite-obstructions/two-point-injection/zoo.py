import itertools, random, sys
from inj2 import closure, analyse, holds, support
def gen_family(gens, with_empty=True):
    F = closure(set(gens))
    if with_empty: F.add(0)
    return F
def m(*pts): return sum(1 << p for p in pts)
zoo = {}
for k in range(5, 11):
    zoo[f"C{k} edges"] = gen_family([m(i, (i + 1) % k) for i in range(k)])
for k in range(6, 11):
    zoo[f"C{k} 3-arcs"] = gen_family([m(i, (i + 1) % k, (i + 2) % k) for i in range(k)])
for k in (7, 9, 10, 11):
    zoo[f"C{k} (i,i+2)"] = gen_family([m(i, (i + 2) % k) for i in range(k)])
    zoo[f"C{k} (i,i+1,i+3)"] = gen_family([m(i, (i + 1) % k, (i + 3) % k) for i in range(k)])
# Petersen
pet = [(i, (i + 1) % 5) for i in range(5)] + [(i, i + 5) for i in range(5)] + [(5 + i, 5 + (i + 2) % 5) for i in range(5)]
zoo["Petersen edges"] = gen_family([m(a, b) for a, b in pet])
zoo["K5 edges"] = gen_family([m(a, b) for a, b in itertools.combinations(range(5), 2)])
zoo["K33 edges"] = gen_family([m(a, 3 + b) for a in range(3) for b in range(3)])
zoo["K44-perfect matching"] = gen_family([m(a, 4 + b) for a in range(4) for b in range(4) if a != b])
fano = [(0,1,3),(1,2,4),(2,3,5),(3,4,6),(4,5,0),(5,6,1),(6,0,2)]
zoo["Fano lines"] = gen_family([m(*l) for l in fano])
zoo["Fano complements"] = gen_family([127 ^ m(*l) for l in fano])
zoo["cube faces(8pts)"] = gen_family([sum(1 << v for v in range(8) if (v >> d & 1) == b) for d in range(3) for b in range(2)])
oct_ = [(a, b, c) for a in (0, 1) for b in (2, 3) for c in (4, 5)]
zoo["octahedron faces"] = gen_family([m(*t) for t in oct_])
# pentagon-type on 2 levels: product-like couplings
pent = [m(i, (i + 1) % 5) for i in range(5)]
zoo["pent x pent (edge pairs)"] = gen_family([a | (b << 5) for a in pent for b in pent])
zoo["pent + pent (disjoint gens)"] = gen_family(pent + [b << 5 for b in pent])
zoo["three pentagons"] = gen_family(pent + [b << 5 for b in pent] + [b << 10 for b in pent]) if False else None
for name, F in zoo.items():
    if F is None: continue
    s, p, best = analyse(F)
    n = len(support(F))
    print(f"{name:28s} n={n:2d} m={len(F):5d} singles_ok={s:2d} pairs_ok={p:3d}/{n*(n-1)//2:3d} best_def={best} holds={s+p>0}")
