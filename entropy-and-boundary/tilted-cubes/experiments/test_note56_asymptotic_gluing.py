#!/usr/bin/env python3

import math
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15:
        return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def eval_note56_weighted(A, U_set, n, k):

    t = 1 << k
    a = len(A)
    f = len(U_set)
    s = a - f
    N = s + t * f
    # Frequencies:
    # Bit j in 0..n-1: count = sum_{x in A, x_j=1} (t if x in U else 1)
    # Bit i in n..n+k-1: count = (t // 2) * f  (each of the k bits is 1 in half of {0,1}^k)
    p_bits = []
    for j in range(n):
        cnt = sum((t if x in U_set else 1) for x in A if (x >> j) & 1)
        if 0 < cnt < N:
            p_bits.append((cnt / N, 'A', j))
    if k > 0 and f > 0:
        pk = ((t // 2) * f) / N
        for i in range(k):
            p_bits.append((pk, 'K', i))

    # Sort descending by p
    p_bits.sort(key=lambda z: (-round(z[0], 14), 0 if z[1] == 'A' else 1, z[2]))

    # Let A_before = bits of A with p > pk, A_after = bits of A with p <= pk.
    # When we read K-bits (k identical fair bits on U, and 0^k on A\U):
    #   For any block B subset A (after reading A_before):

    #     In G, block B has s_B + t * f_B elements:
    #       - For y = 0^k: s_B + f_B elements (ALL of B!)
    #       - For each y != 0^k (t - 1 values): f_B elements (ONLY B cap U!)
    #     Reading the k bits of K splits block B into:
    #       - One block of size s_B + f_B (at y = 0^k, containing all of B)

    #     So the TOTAL conditional entropy contributed by ALL k bits of K on block B is:
    #       H_K(B) = (1/N) * [ f_ent(s_B + t*f_B) - f_ent(s_B + f_B) - (t - 1)*f_ent(f_B) ]

    #     AND AFTER reading K, reading A_after splits:
    #       - the y = 0^k block (B with uniform weight 1 on ALL of B!)
    #       - the (t - 1) blocks (B cap U with uniform weight 1 on B cap U!)

    def fent(z):
        return 0.0 if z <= 0 else z * math.log2(z)

    A_before = [j for p, typ, j in p_bits if typ == 'A' and p > ((t // 2) * f) / N + 1e-14]
    A_after  = [j for p, typ, j in p_bits if typ == 'A' and p <= ((t // 2) * f) / N + 1e-14]
    p_map = {j: p for p, typ, j in p_bits if typ == 'A'}
    pk = ((t // 2) * f) / N

    S = 0.0
    # Phase 1: split A using A_before, weights w(x) = t if x in U else 1
    blocks = [list(A)]
    for j in A_before:
        pj = p_map[j]
        nxt = []
        hj = 0.0
        for B in blocks:
            B0 = [x for x in B if not ((x >> j) & 1)]
            B1 = [x for x in B if ((x >> j) & 1)]
            W0 = sum(t if x in U_set else 1 for x in B0)
            W1 = sum(t if x in U_set else 1 for x in B1)
            W = W0 + W1
            if W0 > 0 and W1 > 0:
                hj += (fent(W) - fent(W0) - fent(W1)) / N
                nxt.append(B0)
                nxt.append(B1)
            else:
                nxt.append(B)
        S += pj * hj
        blocks = nxt

    # Phase 2: read all k bits of K
    if k > 0 and f > 0:
        hK = 0.0
        # Split each block B into:
        #   - 1 copy of B (uniform weight 1)
        #   - (t - 1) copies of (B cap U) (uniform weight 1)
        blocks_zero = []
        blocks_nonzero = []  # multiplicity (t - 1)
        for B in blocks:
            fB = sum(1 for x in B if x in U_set)
            sB = len(B) - fB
            W = sB + t * fB
            hK += (fent(W) - fent(sB + fB) - (t - 1) * fent(fB)) / N
            blocks_zero.append(B)
            if fB > 0:
                blocks_nonzero.append([x for x in B if x in U_set])
        S += pk * hK
    else:
        blocks_zero = blocks
        blocks_nonzero = []

    # Phase 3: read A_after on blocks_zero (mult 1) and blocks_nonzero (mult t - 1)
    for j in A_after:
        pj = p_map[j]
        hj = 0.0
        nxt_z = []
        for B in blocks_zero:
            B0 = [x for x in B if not ((x >> j) & 1)]
            B1 = [x for x in B if ((x >> j) & 1)]
            if B0 and B1:
                hj += (fent(len(B)) - fent(len(B0)) - fent(len(B1))) / N
                nxt_z.append(B0); nxt_z.append(B1)
            else:
                nxt_z.append(B)
        blocks_zero = nxt_z

        nxt_nz = []
        for B in blocks_nonzero:
            B0 = [x for x in B if not ((x >> j) & 1)]
            B1 = [x for x in B if ((x >> j) & 1)]
            if B0 and B1:
                hj += (t - 1) * (fent(len(B)) - fent(len(B0)) - fent(len(B1))) / N
                nxt_nz.append(B0); nxt_nz.append(B1)
            else:
                nxt_nz.append(B)
        blocks_nonzero = nxt_nz
        S += pj * hj

    logN = math.log2(N)
    return S / logN, S - 0.5 * logN, N

def union_closure(gens, inc_empty=True):
    S = set([0] if inc_empty else [])
    for g in gens:
        S = S | {g} | {x | g for x in S}
    return sorted(S)

def test_non_distributive_gluing():
    print("=" * 72)
    print("TEST: Note 56 on G = (A x {0^k}) U (U x ({0,1}^k \\ {0^k}))")
    print("      for NON-DISTRIBUTIVE UC families A & upsets U, selected k through 22")
    print("=" * 72)
    min_ratio = 1e9
    min_delta = 1e9
    best_info = None

    A_chk = [0, 1, 2, 3]
    U_chk = {3}
    r_fast, d_fast, N_fast = eval_note56_weighted(A_chk, U_chk, 2, 3)
    # Brute force for k=3:
    G_bf = [0, 1, 2] + [3 | (y << 2) for y in range(8)]
    assert len(G_bf) == N_fast == 11
    print(f"Sanity check ({len(A_chk)} sets, f=1, k=3, N={N_fast}): ratio={r_fast:.8f}, delta={d_fast:+.8f}")

    # Build a diverse bank of non-distributive UC families A:
    families = []
    # 1. Fano plane PG(2,2) (n=7)
    fano = [0b0000111, 0b0011001, 0b1100001, 0b0101010, 0b1010010, 0b1001100, 0b0110100]
    families.append(("Fano_0", 7, union_closure(fano, True)))
    families.append(("Fano_no0", 7, union_closure(fano, False)))
    # 2. C_5, C_6, C_7, C_8 edges & 3-sets
    for n in [5, 6, 7, 8, 9]:
        edges = [(1 << i) | (1 << ((i + 1) % n)) for i in range(n)]
        families.append((f"Edges_C{n}_0", n, union_closure(edges, True)))
        families.append((f"Edges_C{n}_no0", n, union_closure(edges, False)))
    # 3. Projective-like / sparse / Frankl-tight small families (including N=7, 15, etc.)
    # M3 (diamond with 3 atoms on 3 bits? No, 3 generators of size 2 on 3 bits = {0, 3, 5, 6, 7})
    families.append(("M3_3bits", 3, [0, 3, 5, 6, 7]))
    # Pentagons / crowns / random sparse UC on n=6..10
    rng = np.random.default_rng(20261213)
    for t_idx in range(30):
        n = int(rng.integers(5, 10))
        g = int(rng.integers(4, 9))
        gens = []
        p = rng.uniform(0.2, 0.55)
        for _ in range(g):
            m = 0
            for b in range(n):
                if rng.random() < p: m |= (1 << b)
            if m: gens.append(m)
        A = union_closure(gens, bool(t_idx % 2 == 0))
        if 4 <= len(A) <= 256:
            families.append((f"RandUC_{t_idx}_n{n}_N{len(A)}", n, A))

    for name, n, A in families:
        # Generate upsets U of A: principal upsets + unions of 2,3 principals + threshold upsets + top element
        A_set = set(A)
        upsets = []
        # Top element (union of all)
        top = 0
        for x in A: top |= x
        if top in A_set:
            upsets.append(("top", {top}))
        # Threshold upsets by popcount
        ws = sorted(set(bin(x).count("1") for x in A))
        for w in ws[1:]:
            U = {x for x in A if bin(x).count("1") >= w}
            if 0 < len(U) < len(A):
                upsets.append((f"w>={w}", U))
        # Principal upsets for up to 10 elements
        step = max(1, len(A) // 10)
        for idx in range(1, len(A), step):
            x0 = A[idx]
            U = {x for x in A if (x & x0) == x0}
            if 0 < len(U) < len(A):
                upsets.append((f"up({x0})", U))
        # Random unions of 2 principal upsets
        for r in range(5):
            if len(A) >= 4:
                xs = rng.choice(A[1:], size=2, replace=False)
                U = {x for x in A if any((x & int(z)) == int(z) for z in xs)}
                if 0 < len(U) < len(A):
                    upsets.append((f"up2_{r}", U))

        for uname, U in upsets:
            for k in [1, 2, 3, 5, 8, 12, 16, 22]:
                r, d, N = eval_note56_weighted(A, U, n, k)
                if r < min_ratio - 1e-12:
                    min_ratio = r
                    min_delta = d
                    best_info = (name, uname, len(A), len(U), k, N, r, d)
                    if r < 0.501:
                        print(f"  [TIGHT] {name} U={uname} (|A|={len(A)},|U|={len(U)},k={k},N={N}): ratio={r:.8f}, delta={d:+.8f}")

    print("\n--- SUMMARY ---")
    print(f"Global min ratio = {min_ratio:.10f}, delta = {min_delta:+.10f}")
    print(f"Best config: {best_info}")
    if min_ratio < 0.5 - 1e-10:
        print("*** COUNTEREXAMPLE TO NOTE 56 FOUND! ***")
    else:
        print("No violation in these sampled gluing examples")

if __name__ == "__main__":
    test_non_distributive_gluing()
