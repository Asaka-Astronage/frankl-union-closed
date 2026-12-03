import sys; sys.setrecursionlimit(100000)
"""(U_trans): for a point-transitive union-closed family F on n points, every up-set G of F has
sum_{C in G} (2|C| - n) >= 0.  Implied by Frankl (Estereg weighted form + averaging over Aut).
A violation would be a counterexample to weighted Frankl, hence to Frankl.
Exact check by min-cut (minimum-weight up-set = closure problem).  Also reports whether 2-INJ fails.
usage: utrans.py seed q trials cap"""
import random, sys
from collections import deque
from inj2 import pair_ok
seed, q, trials, cap = map(int, sys.argv[1:5])
rnd = random.Random(seed)
def closure_capped(gens, cap):
    F = set(gens); frontier = list(F)
    while frontier:
        nxt = []
        for a in frontier:
            for g in gens:
                c = a | g
                if c not in F:
                    F.add(c); nxt.append(c)
                    if len(F) > cap: return None
        frontier = nxt
    return F
def orbit(base, mults):
    return set(sum(1 << ((a * x + b) % q) for x in base) for a in mults for b in range(q))
def dinic(N, edges, s, t):
    head = [[] for _ in range(N)]; to = []; capv = []
    for u, v, c in edges:
        head[u].append(len(to)); to.append(v); capv.append(c)
        head[v].append(len(to)); to.append(u); capv.append(0)
    flow = 0
    while True:
        level = [-1] * N; level[s] = 0; dq = deque([s])
        while dq:
            u = dq.popleft()
            for e in head[u]:
                if capv[e] > 0 and level[to[e]] < 0:
                    level[to[e]] = level[u] + 1; dq.append(to[e])
        if level[t] < 0: return flow
        it = [0] * N
        def dfs(u, f):
            if u == t: return f
            while it[u] < len(head[u]):
                e = head[u][it[u]]; v = to[e]
                if capv[e] > 0 and level[v] == level[u] + 1:
                    d = dfs(v, min(f, capv[e]))
                    if d > 0:
                        capv[e] -= d; capv[e ^ 1] += d; return d
                it[u] += 1
            return 0
        while True:
            f = dfs(s, 10**18)
            if f == 0: break
            flow += f
def min_upset(F, gens, n):
    L = sorted(F); idx = {a: i for i, a in enumerate(L)}; m = len(L)
    s, t = m, m + 1; INF = 10**12
    edges = []; neg = 0
    for a in L:
        w = 2 * bin(a).count("1") - n; i = idx[a]
        if w < 0: edges.append((s, i, -w)); neg += -w
        elif w > 0: edges.append((i, t, w))
        for g in gens:
            c = a | g
            if c != a: edges.append((i, idx[c], INF))
    return dinic(m + 2, edges, s, t) - neg   # min over up-sets of sum(2|C|-n); 0 = no violation
qr = sorted(set(x * x % q for x in range(1, q)))
groups = [list(range(1, q))] + ([qr] if q % 4 == 3 else [])
tested = viol = inj2fail = 0; worst = None; seen = set(); sizes = []
for _ in range(trials):
    mults = rnd.choice(groups)
    gens = set()
    for _ in range(rnd.choice([1, 1, 2])):
        k = rnd.randint(3, q - 2)
        gens |= orbit(rnd.sample(range(q), k), mults)
    key = frozenset(gens)
    if key in seen: continue
    seen.add(key)
    F = closure_capped(gens, cap)
    if F is None: continue
    F.add(0)
    tested += 1; sizes.append(len(F))
    v = min_upset(F, gens, q)
    if len(F) <= 1500 and not pair_ok(F, 0, 0)[0] and not pair_ok(F, 0, 1)[0]: inj2fail += 1
    if v < 0:
        viol += 1; print("VIOLATION", q, len(F), v, sorted(gens)[:8]); sys.stdout.flush()
print(f"q={q} tested={tested} m range={min(sizes) if sizes else 0}..{max(sizes) if sizes else 0} U_trans violations={viol} 2-INJ failures(among m<=1500)={inj2fail}")
