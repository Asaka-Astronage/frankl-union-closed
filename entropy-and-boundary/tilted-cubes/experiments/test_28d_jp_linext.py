import itertools
import math
import random
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15:
        return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def enumerate_posets(n):
    edges = [(i, j) for i in range(n) for j in range(i + 1, n)]
    seen = set()
    posets = []
    if n <= 4:
        for mask in range(1 << len(edges)):
            adj = [[False] * n for _ in range(n)]
            for idx, (i, j) in enumerate(edges):
                if (mask >> idx) & 1:
                    adj[i][j] = True
            for k in range(n):
                for i in range(n):
                    if adj[i][k]:
                        for j in range(n):
                            if adj[k][j]:
                                adj[i][j] = True
            key = tuple(tuple(row) for row in adj)
            if key not in seen:
                seen.add(key)
                posets.append(adj)
    else:
        rng = random.Random(20261213)
        # Chain
        posets.append([[i < j for j in range(n)] for i in range(n)])
        # Fence
        adj = [[False]*n for _ in range(n)]
        for i in range(0, n - 1, 2):
            adj[i][i+1] = True
            if i + 2 < n: adj[i+2][i+1] = True
        posets.append(adj)
        # Crown (n=6)
        if n == 6:
            adj = [[False]*6 for _ in range(6)]
            for i in range(3):
                adj[i][3 + i] = True
                adj[i][3 + (i + 1) % 3] = True
            posets.append(adj)
        for _ in range(35):
            pe = rng.uniform(0.15, 0.55)
            adj = [[False]*n for _ in range(n)]
            for i, j in edges:
                if rng.random() < pe:
                    adj[i][j] = True
            for k in range(n):
                for i in range(n):
                    if adj[i][k]:
                        for j in range(n):
                            if adj[k][j]:
                                adj[i][j] = True
            key = tuple(tuple(row) for row in adj)
            if key not in seen:
                seen.add(key)
                posets.append(adj)
    return posets

def downsets_of_adj(adj):
    n = len(adj)
    req = [1 << i for i in range(n)]
    for v in range(n):
        for u in range(n):
            if adj[u][v]:
                req[v] |= (1 << u)
    A = []
    for mask in range(1 << n):
        ok = True
        for v in range(n):
            if (mask >> v) & 1:
                if (mask & req[v]) != req[v]:
                    ok = False
                    break
        if ok:
            A.append(mask)
    return A

def upsets_of_A(A, max_sample=40):
    m = len(A)
    up = []
    for i, x in enumerate(A):
        u = 0
        for j, y in enumerate(A):
            if (x & y) == x:
                u |= (1 << j)
        up.append(u)
    upsets = set()
    if m <= 14:
        def dfs(idx, cur):
            if idx == m:
                if 0 < cur < (1 << m) - 1:
                    upsets.add(cur)
                return
            dfs(idx + 1, cur)
            if not ((cur >> idx) & 1):
                dfs(idx + 1, cur | up[idx])
        dfs(0, 0)
    else:
        rng = random.Random(999 + m)
        for i in range(m):
            if 0 < up[i] < (1 << m) - 1:
                upsets.add(up[i])
        for _ in range(max_sample):
            k = rng.randint(1, min(4, m - 1))
            u = 0
            for idx in rng.sample(range(m), k):
                u |= up[idx]
            if 0 < u < (1 << m) - 1:
                upsets.add(u)
    return [{A[j] for j in range(m) if (u >> j) & 1} for u in upsets]

def eval_1256(A, U_set, n, t, order):
    a = len(A)
    f = len(U_set)
    s = a - f
    L = s + t * f
    q = [0.0] * n
    c = [0] * n
    for x in A:
        in_u = (x in U_set)
        w = t if in_u else 1.0
        for i in range(n):
            if (x >> i) & 1:
                q[i] += w
                if in_u: c[i] += 1
    if order is None:
        order = sorted(range(n), key=lambda i: (-round(q[i], 11), -c[i], i))
    pref = 0
    lhs = 0.0
    for bit in order:
        grp = {}
        for x in A:
            p = x & pref
            if p not in grp: grp[p] = [0.0, 0.0, 0, 0]
            b = (x >> bit) & 1
            in_u = (x in U_set)
            grp[p][b] += (t if in_u else 1.0)
            if in_u: grp[p][2 + b] += 1
        h_a = 0.0
        h_cross = 0.0
        for W0, W1, U0, U1 in grp.values():
            W = W0 + W1
            if W0 > 0 and W1 > 0:
                h_a += (W / L) * h2(W1 / W)
                if U0 > 0: h_cross += (U0 / f) * math.log2(W / W0)
                if U1 > 0: h_cross += (U1 / f) * math.log2(W / W1)
        pi = q[bit] / L
        ui = c[bit] / f
        lhs += pi * h_cross - (1.0 - ui) * h_a
        pref |= (1 << bit)
    rhs_base = s / L
    rhs_log = rhs_base * (1.0 + 0.5 * math.log2(t))
    return lhs - rhs_base, lhs - rhs_log, lhs, rhs_base

def is_linext(adj, perm):
    pos = {v: idx for idx, v in enumerate(perm)}
    n = len(adj)
    for u in range(n):
        for v in range(n):
            if adj[u][v] and pos[u] > pos[v]:
                return False
    return True

def main():
    print("=" * 74)
    print("Phase 28D-2: 12:56-Sharp on J(P) across Ordering Classes")
    print("=" * 74)
    ts = [1.0, 1.5, 2.0, 4.0, 10.0, 50.0]

    for n in [3, 4, 5]:
        posets = enumerate_posets(n)
        min_desc_base, min_desc_log = 1e9, 1e9
        min_linext_base, min_linext_log = 1e9, 1e9
        min_revlin_base, min_revlin_log = 1e9, 1e9
        min_any_base, min_any_log = 1e9, 1e9
        worst_linext = None
        worst_desc_log = None
        worst_any = None

        all_perms = list(itertools.permutations(range(n))) if n <= 4 else None

        for p_idx, adj in enumerate(posets):
            A = downsets_of_adj(adj)
            if len(A) <= 2:
                continue
            upsets = upsets_of_A(A, max_sample=25 if n == 5 else 40)
            if n <= 4:
                linexts = [p for p in all_perms if is_linext(adj, p)]
                revlins = [tuple(reversed(p)) for p in linexts]
            else:
                # The fence includes edges from higher to lower labels.
                linexts = [p for p in itertools.permutations(range(n)) if is_linext(adj, p)]
                revlins = [tuple(reversed(p)) for p in linexts]

            for U in upsets:
                for t in ts:
                    # 1. Descending q_i
                    db, dl, _, _ = eval_1256(A, U, n, t, None)
                    if db < min_desc_base: min_desc_base = db
                    if dl < min_desc_log:
                        min_desc_log = dl
                        worst_desc_log = (p_idx, len(A), len(U), t, db, dl)

                    # 2. Linear extensions (minimal elements first!)
                    for p in linexts:
                        db, dl, _, _ = eval_1256(A, U, n, t, p)
                        if db < min_linext_base:
                            min_linext_base = db
                            worst_linext = (p_idx, len(A), len(U), t, p, db, dl)
                        if dl < min_linext_log: min_linext_log = dl

                    # 3. Reverse linear extensions (maximal elements first!)
                    for p in revlins:
                        db, dl, _, _ = eval_1256(A, U, n, t, p)
                        if db < min_revlin_base: min_revlin_base = db
                        if dl < min_revlin_log: min_revlin_log = dl

                    # 4. ALL permutations (n <= 4)
                    if all_perms is not None:
                        for p in all_perms:
                            db, dl, _, _ = eval_1256(A, U, n, t, p)
                            if db < min_any_base:
                                min_any_base = db
                                worst_any = (p_idx, len(A), len(U), t, p, db, dl)
                            if dl < min_any_log: min_any_log = dl

        print(f"\nn = {n} ({len(posets)} posets):")
        print(f"  Descending-q:    min(base) = {min_desc_base:+.6f},  min(log) = {min_desc_log:+.6f}")
        print(f"  Linear ext (↑):  min(base) = {min_linext_base:+.6f},  min(log) = {min_linext_log:+.6f}")
        print(f"  Rev linext (↓):  min(base) = {min_revlin_base:+.6f},  min(log) = {min_revlin_log:+.6f}")
        if all_perms is not None:
            print(f"  ALL perms S_n:   min(base) = {min_any_base:+.6f},  min(log) = {min_any_log:+.6f}")
        if worst_linext and worst_linext[5] < 0:
            print(f"    worst linext: {worst_linext}")
        if worst_desc_log and worst_desc_log[5] < 0:
            print(f"    worst desc_log: {worst_desc_log}")
        if worst_any and worst_any[5] < 0:
            print(f"    worst any: {worst_any}")

if __name__ == "__main__":
    main()
