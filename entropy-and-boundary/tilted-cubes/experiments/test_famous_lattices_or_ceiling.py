#!/usr/bin/env python3

import math
from collections import Counter
from itertools import permutations, combinations

def h2(p):
    if p <= 0.0 or p >= 1.0: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

H34 = h2(0.75)
DELTA0 = 1.0 - H34

def eval_lattice(name, n_elems, leq_matrix, join_table):

    N = n_elems
    # Find upper covers for each element
    meet_irred = []
    for x in range(N):
        strict_above = [y for y in range(N) if y != x and leq_matrix[x][y]]
        if not strict_above:
            continue # top element has 0 covers
        # Find minimal elements of strict_above
        covers = []
        for y in strict_above:
            if not any(z != y and leq_matrix[z][y] for z in strict_above):
                covers.append(y)
        if len(covers) == 1:
            meet_irred.append(x)
    down_sizes = [sum(1 for x in range(N) if leq_matrix[x][m]) for m in meet_irred]
    min_down = min(down_sizes)
    max_down = max(down_sizes)
    alpha = min_down / N
    pmax = 1.0 - alpha

    cnt = Counter()
    for i in range(N):
        cnt[join_table[i][i]] += 1
        for j in range(i + 1, N):
            cnt[join_table[i][j]] += 2
    tot = N * N
    H_or = -sum((v / tot) * math.log2(v / tot) for v in cnt.values())
    R = H_or / math.log2(N)
    bound = 1.0 - 4.0 * DELTA0 * alpha * alpha
    Q = R - bound
    print(f"  {name:24s} |L|={N:4d} |M|={len(meet_irred):3d} pmax={pmax:.5f} (alpha={alpha:.5f}) R={R:.6f} bnd={bound:.6f} Q={Q:+.6f}")
    return Q

def build_from_closure(elems, leq_fn, join_fn):
    N = len(elems)
    idx = {e: i for i, e in enumerate(elems)}
    leq = [[leq_fn(elems[i], elems[j]) for j in range(N)] for i in range(N)]
    jt = [[idx[join_fn(elems[i], elems[j])] for j in range(N)] for i in range(N)]
    return N, leq, jt

# 1. Partition lattice Pi_k (ordered by refinement: P <= Q if every block of P <= some block of Q)
def partitions(s):
    if not s:
        yield ()
        return
    first = s[0]
    rest = s[1:]
    for p in partitions(rest):
        yield ((first,),) + p
        for i in range(len(p)):
            yield p[:i] + ((first,) + p[i],) + p[i+1:]

def canon_part(p):
    return tuple(sorted(tuple(sorted(b)) for b in p))

def part_leq(p, q):
    # every block of p is subset of some block of q
    qs = [set(b) for b in q]
    for b in p:
        bs = set(b)
        if not any(bs.issubset(qb) for qb in qs):
            return False
    return True

def part_join(p, q):
    # union-find of blocks
    parent = {}
    for b in p:
        for x in b: parent[x] = x
    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    def union(a, b):
        ra, rb = find(a), find(b)
        if ra != rb: parent[ra] = rb
    for b in p:
        for x in b[1:]: union(b[0], x)
    for b in q:
        for x in b[1:]: union(b[0], x)
    groups = {}
    for x in parent:
        groups.setdefault(find(x), []).append(x)
    return canon_part(groups.values())

# 2. Subspace lattice L(F_q^d)
def subspaces_fq(q, d):
    # Represent subspace as frozenset of vectors (tuples mod q)
    vecs = []
    def gen(cur):
        if len(cur) == d:
            vecs.append(tuple(cur))
            return
        for v in range(q):
            gen(cur + [v])
    gen([])
    zero = (0,) * d
    subs = {frozenset([zero])}
    queue = [frozenset([zero])]
    while queue:
        S = queue.pop()
        for v in vecs:
            if v in S: continue
            # Span of S and v
            newS = set(S)
            for s in S:
                for c in range(1, q):
                    newS.add(tuple((s[i] + c * v[i]) % q for i in range(d)))
            fs = frozenset(newS)
            if fs not in subs:
                subs.add(fs)
                queue.append(fs)
    subs = sorted(subs, key=lambda s: (len(s), sorted(s)))
    # Precompute join via smallest containing subspace
    sub_idx = {s: i for i, s in enumerate(subs)}
    N = len(subs)
    leq = [[subs[i].issubset(subs[j]) for j in range(N)] for i in range(N)]
    jt = [[0] * N for _ in range(N)]
    for i in range(N):
        for j in range(i, N):
            u = subs[i] | subs[j]
            # smallest k containing u
            for k in range(N):
                if u.issubset(subs[k]):
                    jt[i][j] = jt[j][i] = k
                    break
    return N, leq, jt

# 3. Weak Bruhat order on S_k (inversion sets!)
def weak_bruhat(k):
    perms = list(permutations(range(k)))
    invs = []
    for p in perms:
        s = frozenset((p[i], p[j]) for i in range(k) for j in range(i+1, k) if p[i] > p[j])
        invs.append(s)
    # Weak order: u <= v iff Inv(u) <= Inv(v)
    N = len(invs)
    leq = [[invs[i].issubset(invs[j]) for j in range(N)] for i in range(N)]
    # Join = smallest element >= both
    jt = [[0] * N for _ in range(N)]
    for i in range(N):
        for j in range(i, N):
            u = invs[i] | invs[j]
            best = -1
            best_sz = 10**9
            for m in range(N):
                if u.issubset(invs[m]) and len(invs[m]) < best_sz:
                    best = m
                    best_sz = len(invs[m])
            jt[i][j] = jt[j][i] = best
    return N, leq, jt

# 4. Tamari lattice T_k (binary trees / Dyck paths via bracket vectors!)
def tamari(k):
    # Elements: integer sequences a_1..a_k with i <= a_i <= k and if i < j <= a_i then a_j <= a_i
    elems = []
    def gen(i, cur):
        if i == k:
            elems.append(tuple(cur))
            return
        for val in range(i, k):
            # check condition for all earlier j < i with cur[j] >= i: val <= cur[j]
            ok = True
            for j in range(i):
                if cur[j] >= i and val > cur[j]:
                    ok = False
                    break
            if ok:
                gen(i + 1, cur + [val])
    gen(0, [])
    N = len(elems)
    leq = [[all(elems[i][t] <= elems[j][t] for t in range(k)) for j in range(N)] for i in range(N)]
    jt = [[0] * N for _ in range(N)]
    for i in range(N):
        for j in range(i, N):
            # smallest element >= both componentwise
            best = -1
            best_sum = 10**9
            for m in range(N):
                if leq[i][m] and leq[j][m] and sum(elems[m]) < best_sum:
                    best = m
                    best_sum = sum(elems[m])
            jt[i][j] = jt[j][i] = best
    return N, leq, jt

# 5. Face lattice of d-dimensional cube (faces = strings in {0,1,*}^d plus empty face!)
def cube_face_lattice(d):
    faces = [None] # bottom = empty face
    def gen(cur):
        if len(cur) == d:
            faces.append(tuple(cur))
            return
        for c in (0, 1, 2): # 2 = *
            gen(cur + [c])
    gen([])
    def f_leq(a, b):
        if a is None: return True
        if b is None: return False
        return all(b[i] == 2 or a[i] == b[i] for i in range(d))
    def f_join(a, b):
        if a is None: return b
        if b is None: return a
        return tuple(a[i] if a[i] == b[i] else 2 for i in range(d))
    return build_from_closure(faces, f_leq, f_join)

def dual_lattice(N, leq):
    dleq = [[leq[j][i] for j in range(N)] for i in range(N)]
    djt = [[0] * N for _ in range(N)]
    for i in range(N):
        for j in range(i, N):
            # smallest k in dleq above i and j (i.e. largest k in leq below i and j!)
            cands = [k for k in range(N) if dleq[i][k] and dleq[j][k]]
            best = [k for k in cands if all(dleq[k][c] for c in cands)][0]
            djt[i][j] = djt[j][i] = best
    return N, dleq, djt

def main():
    print("=== Famous Finite Lattices (AND THEIR DUALS!) vs Quadratic OR-Entropy Ceiling ===")
    worst_Q = -1e9
    for k in [3, 4, 5]:
        parts = sorted(set(canon_part(p) for p in partitions(list(range(k)))))
        N, leq, jt = build_from_closure(parts, part_leq, part_join)
        worst_Q = max(worst_Q, eval_lattice(f"Partition Pi_{k}", N, leq, jt))
        dN, dleq, djt = dual_lattice(N, leq)
        worst_Q = max(worst_Q, eval_lattice(f"Dual(Partition Pi_{k})", dN, dleq, djt))

    for q, d in [(2, 3), (2, 4), (3, 3)]:
        N, leq, jt = subspaces_fq(q, d)
        worst_Q = max(worst_Q, eval_lattice(f"Subspace L(F_{q}^{d})", N, leq, jt))

    for k in [3, 4, 5]:
        N, leq, jt = weak_bruhat(k)
        worst_Q = max(worst_Q, eval_lattice(f"WeakBruhat S_{k}", N, leq, jt))

    for k in [3, 4, 5, 6]:
        N, leq, jt = tamari(k)
        worst_Q = max(worst_Q, eval_lattice(f"Tamari T_{k}", N, leq, jt))
        dN, dleq, djt = dual_lattice(N, leq)
        worst_Q = max(worst_Q, eval_lattice(f"Dual(Tamari T_{k})", dN, dleq, djt))

    for d in [2, 3, 4]:
        N, leq, jt = cube_face_lattice(d)
        worst_Q = max(worst_Q, eval_lattice(f"CubeFace({d}D)", N, leq, jt))
        dN, dleq, djt = dual_lattice(N, leq)
        worst_Q = max(worst_Q, eval_lattice(f"Dual(CubeFace({d}D))", dN, dleq, djt))

    print(f"\nWorst Q across all 26 famous lattices & duals: {worst_Q:+.8f}")

if __name__ == "__main__":
    main()
