#!/usr/bin/env python3

import math
import random
import numpy as np
from scipy.optimize import differential_evolution

def xlog2x(c):
    return 0.0 if c <= 0 else c * math.log2(c)

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def eval_py(G, m, order):
    N = len(G)
    p = [sum(1 for x in G if (x >> i) & 1) / N for i in range(m)]
    y = [0.0] * m
    if N <= 1: return p, y
    blocks = [list(G)]
    for b in order:
        nxt = []
        hb = 0.0
        for B in blocks:
            B0 = [x for x in B if not ((x >> b) & 1)]
            B1 = [x for x in B if ((x >> b) & 1)]
            if B0 and B1:
                hb += (xlog2x(len(B)) - xlog2x(len(B0)) - xlog2x(len(B1))) / N
                nxt.append(B0); nxt.append(B1)
            else:
                nxt.append(B)
        y[b] = hb
        blocks = nxt
    return p, y

def eval_Q(A, B, m, order):
    pA, yA = eval_py(A, m, order)
    pB, yB = eval_py(B, m, order)
    return sum(pA[k] * yB[k] - (1.0 - pB[k]) * yA[k] for k in range(m))

def test_Q_non_uc():
    print("=" * 76)
    print("CHECK 1: Q(A, B; pi) for NON-UC pairs with A v B subset B (m=2..5)")
    print("=" * 76)
    rng = random.Random(28073)
    for m in [2, 3, 4, 5]:
        min_qB, min_qSum, min_qMax = 1e9, 1e9, 1e9
        worst_qB, worst_qSum = None, None
        for _ in range(800):
            kA = rng.randint(1, min(1 << m, 10))
            A = sorted(rng.sample(range(1 << m), kA))
            kB = rng.randint(1, min(1 << m, 6))
            B_set = set(rng.sample(range(1 << m), kB))
            while True:
                add = {a | b for a in A for b in B_set}
                if add.issubset(B_set): break
                B_set.update(add)
            B = sorted(B_set)
            pA = [sum(1 for x in A if (x >> i) & 1) / len(A) for i in range(m)]
            pB = [sum(1 for x in B if (x >> i) & 1) / len(B) for i in range(m)]
            ordB = sorted(range(m), key=lambda i: (-round(pB[i], 12), -round(pA[i], 12), i))
            ordS = sorted(range(m), key=lambda i: (-round(pA[i] + pB[i], 12), -round(pB[i], 12), i))
            qB = eval_Q(A, B, m, ordB)
            qS = eval_Q(A, B, m, ordS)
            qM = max(qB, qS)
            if qB < min_qB: min_qB, worst_qB = qB, (len(A), len(B), A[:6], B[:6])
            if qS < min_qSum: min_qSum, worst_qSum = qS, (len(A), len(B), A[:6], B[:6])
            if qM < min_qMax: min_qMax = qM
        print(f"  m={m}: min Q(desc B)={min_qB:+.6f} | min Q(desc pA+pB)={min_qSum:+.6f} | min max={min_qMax:+.6f}")
        if min_qB < -1e-7: print(f"       worst desc(B): {worst_qB}")
        if min_qSum < -1e-7: print(f"       worst desc(pA+pB): {worst_qSum}")

def union_closure(gens, inc_empty=True, maxN=2048):
    S = {0} if inc_empty else set()
    for g in gens:
        S = S | {g} | {x | g for x in S}
        if len(S) > maxN: return []
    return sorted(S)

def test_transitive_setsize_fkg():
    print("\n" + "=" * 76)
    print("CHECK 2: Transitive Set-Size FKG (E_U[|x|] >= E_F[|x|] for all upsets U)")
    print("         on NON-CYCLIC vertex-transitive UC families!")
    print("=" * 76)
    fams = []
    # 1. Fano PG(2,2) lines (n=7, PGL(3,2) vertex-transitive!)
    fano = [0b0000111, 0b0011001, 0b1100001, 0b0101010, 0b1010010, 0b1001100, 0b0110100]
    fams.append(("Fano_lines_no0", 7, union_closure(fano, False)))
    fams.append(("Fano_lines_0", 7, union_closure(fano, True)))
    # Fano complements (4-sets, oval complements)
    fano_comp = [127 ^ x for x in fano]
    fams.append(("Fano_comp_no0", 7, union_closure(fano_comp, False)))
    fams.append(("Fano_comp_0", 7, union_closure(fano_comp, True)))

    # 2. Petersen graph (n=10, edges = 15 pairs, Aut = S_5, vertex-transitive!)
    pet_edges = [
        (0,1),(1,2),(2,3),(3,4),(4,0),
        (5,7),(7,9),(9,6),(6,8),(8,5),
        (0,5),(1,6),(2,7),(3,8),(4,9)
    ]
    pet_gens = [(1<<u)|(1<<v) for u, v in pet_edges]
    fams.append(("Petersen_edges_no0", 10, union_closure(pet_gens, False)))
    fams.append(("Petersen_edges_0", 10, union_closure(pet_gens, True)))

    pet_adj = [0]*10
    for u, v in pet_edges:
        pet_adj[u] |= (1<<v); pet_adj[v] |= (1<<u)
    ind4 = [m for m in range(1024) if m.bit_count() == 4 and all((m & pet_adj[u]) == 0 for u in range(10) if (m >> u) & 1)]
    fams.append(("Petersen_ind4_no0", 10, union_closure(ind4, False)))
    fams.append(("Petersen_ind4_0", 10, union_closure(ind4, True)))

    # 3. 3-Cube Q_3 (n=8, faces = 6 4-sets, edges = 12 2-sets, vertex-transitive!)
    q3_faces = [0b00001111, 0b11110000, 0b00110011, 0b11001100, 0b01010101, 0b10101010]
    fams.append(("Q3_faces_no0", 8, union_closure(q3_faces, False)))
    fams.append(("Q3_faces_0", 8, union_closure(q3_faces, True)))
    q3_edges = [
        0b00000011,0b00001100,0b00110000,0b11000000,
        0b00000101,0b00001010,0b01010000,0b10100000,
        0b00010001,0b00100010,0b01000100,0b10001000
    ]
    fams.append(("Q3_edges_no0", 8, union_closure(q3_edges, False)))
    fams.append(("Q3_edges_0", 8, union_closure(q3_edges, True)))

    # 4. S_4 / K_{3,3} / Octahedron (n=6, triangles = 8 3-sets)
    oct_tri = [0b000111,0b001011,0b010101,0b011001,0b100110,0b101010,0b110100,0b111000]

    oct_faces = [(1<<a)|(1<<b)|(1<<c) for a in (0,3) for b in (1,4) for c in (2,5)]
    fams.append(("Octahedron_faces_no0", 6, union_closure(oct_faces, False)))
    fams.append(("Octahedron_faces_0", 6, union_closure(oct_faces, True)))

    # For each family F, find min_{U non-empty upset of F} (E_U[|x|] - E_F[|x|])
    # Numerical LP check:

    from scipy.optimize import linprog
    rng = random.Random(42)
    for name, n, F in fams:
        if not F or len(F) > 1200: continue
        # Verify vertex-transitivity (all element frequencies equal!)
        freqs = [sum(1 for x in F if (x >> i) & 1) for i in range(n)]
        assert len(set(freqs)) == 1, f"{name} not equal-freq: {freqs}"
        N = len(F)
        w = np.array([x.bit_count() for x in F], dtype=float)
        mu = float(np.mean(w))
        # Minimum-weight upset:
        # Minimize sum_i (w_i - mu) * z_i subject to:
        #   0 <= z_i <= 1,  z_i <= z_j whenever F[i] subset F[j] (only need covering edges, or all pairs for small N)

        F_idx = {x: i for i, x in enumerate(F)}

        if N <= 350:
            edges = []
            for i in range(N):
                xi = F[i]
                # Find minimal supersets of xi in F
                supers = [j for j in range(N) if j != i and (xi & F[j]) == xi]
                # Keep only covering relations (j with no k in supers, k != j, F[k] subset F[j])
                supers.sort(key=lambda j: F[j].bit_count())
                covers = []
                for j in supers:
                    xj = F[j]
                    if not any((F[k] & xj) == F[k] for k in covers):
                        covers.append(j)
                for j in covers:
                    edges.append((i, j))
            # LP: min (w - mu) . z s.t. z_i - z_j <= 0 for (i, j) in edges, 0 <= z_i <= 1
            from scipy.sparse import lil_matrix
            A_ub = lil_matrix((len(edges), N))
            for e_idx, (i, j) in enumerate(edges):
                A_ub[e_idx, i] = 1.0
                A_ub[e_idx, j] = -1.0
            res = linprog(w - mu, A_ub=A_ub.tocsc(), b_ub=np.zeros(len(edges)),
                          bounds=[(0.0, 1.0)]*N, method='highs')
            min_obj = res.fun
            status = "NUMERICAL_LP >= 0" if min_obj >= -1e-9 else f"VIOLATION ({min_obj:+.6f})!"
            print(f"  {name:22s} n={n:2d} N={N:4d} p={mu/n:.5f} edges={len(edges):4d} -> {status}")
        else:
            # Sample 200 principal/mixed upsets for large N (e.g., Petersen edges N=663)
            min_d = 0.0
            for _ in range(200):
                k = rng.randint(1, 5)
                seeds = rng.sample(F, k)
                U_w = [x.bit_count() for x in F if any((x & s) == s for s in seeds)]
                if U_w:
                    min_d = min(min_d, float(np.mean(U_w)) - mu)
            print(f"  {name:22s} n={n:2d} N={N:4d} p={mu/n:.5f} (sampled) -> min_diff={min_d:+.6f}")

def test_lastbit_arbitrary_phi():
    print("\n" + "=" * 76)
    print("CHECK 3: Hostile Differential Evolution on Last-Bit Arbitrary-phi Inequality")
    print("         c0 H(B v C | phi(U, V)) + c1 H(B v B' | U, U') - H(B | U) >= 0")
    print("         with c1 = 0.6476, c0 = 0.3524, Pr[B=1] <= 0.4035, K = 3, 4")
    print("=" * 76)
    c1 = 0.6476
    c0 = 1.0 - c1
    p_cap = 0.4035

    # On phi(u, v) = {u, v}:
    #   Let U take values 1..K with probs w_1..w_K, and q_i = Pr[B=1 | U=i] (sum w_i q_i <= p_cap).
    #   - H(B | U) = sum_i w_i h2(q_i)
    #   - H(B v C | {U, V}) = sum_i w_i^2 h2(2 q_i - q_i^2) + 2 sum_{i<j} w_i w_j h2(q_i + q_j - q_i q_j)

    #     Conditional on U = i, B and B' are resampled given (U v V, B v C)?

    #       On unordered pair {i, j} with B v C = 1:

    for K in [2, 3, 4]:
        def obj(x):
            # x[:K] -> logits for w, x[K:2K] -> q_i in [0, 1]
            z = x[:K]
            ez = np.exp(z - np.max(z))
            w = ez / np.sum(ez)
            q = x[K:2*K]
            p_bar = float(np.dot(w, q))
            if p_bar > p_cap:
                return 10.0 * (p_bar - p_cap) + 1.0
            H_BU = float(sum(w[i] * h2(q[i]) for i in range(K)))
            # H(B v C | {U, V}):
            H_G0 = 0.0
            # H(B' v C' | {U, V}, U', V') where given {U, V}={i,j} and BvC=1:

            # Conditional on {U, V}={i,j} and BvC=1:

            #     If i == j: U'=i, V'=i always, Pr[B'=1 | i, BvC=1] = q_i / (2 q_i - q_i^2) = 1/(2 - q_i)
            #       -> Pr[B'vC'=1 | i, i] = (2q_i - q_i^2) * (1 - (1 - 1/(2-q_i))^2)
            #     If i < j:
            #       Given {U,V}={i,j}, BvC=1:
            #         Pr[(U,B)=(i,1)] = q_i / (2s), Pr[(U,B)=(i,0)] = (1-q_i)*q_j / (2s)
            #         Pr[(U,B)=(j,1)] = q_j / (2s), Pr[(U,B)=(j,0)] = q_i*(1-q_j) / (2s)

            #       Conditional on {U,V}={i,j}, U'=a, V'=b (each pair (a,b) in {i,j}^2 has prob 1/4 when BvC=1, and 1/4 when BvC=0!):
            #       Since BvC=0 => B'=C'=0, unconditional prob of (a,b) given {i,j} is 1/4, and

            H_G1 = 0.0
            for i in range(K):
                qi = q[i]
                si = 2.0 * qi - qi * qi
                H_G0 += (w[i] ** 2) * h2(si)
                if si > 1e-15:
                    ri = qi / si
                    p1 = si * (1.0 - (1.0 - ri) ** 2)
                    H_G1 += (w[i] ** 2) * h2(p1)
                for j in range(i + 1, K):
                    qj = q[j]
                    s = qi + qj - qi * qj
                    wt = 2.0 * w[i] * w[j]
                    H_G0 += wt * h2(s)
                    if s > 1e-15:
                        ri = qi / s
                        rj = qj / s
                        p_ii = s * (1.0 - (1.0 - ri) ** 2)
                        p_jj = s * (1.0 - (1.0 - rj) ** 2)
                        p_ij = s * (1.0 - (1.0 - ri) * (1.0 - rj))
                        H_G1 += wt * (0.25 * h2(p_ii) + 0.25 * h2(p_jj) + 0.50 * h2(p_ij))
            return c0 * H_G0 + c1 * H_G1 - H_BU

        bounds = [(-4.0, 4.0)] * K + [(0.0, 1.0)] * K
        res = differential_evolution(obj, bounds, seed=2907 + K, maxiter=250, popsize=15, tol=1e-9)
        print(f"  K={K}: min (c0 H_G0 + c1 H_G1 - H(B|U)) = {res.fun:+.8f}")

if __name__ == "__main__":
    test_Q_non_uc()
    test_transitive_setsize_fkg()
    test_lastbit_arbitrary_phi()
