def verify_finite_k4_construction():
    m = 4
    w = "TAAA"
    K0 = [0, 7, 11, 13, 14, 15]
    for u in K0:
        for v in K0:
            assert (u | v) in K0
    k0_cols = [tuple((x >> b) & 1 for x in K0) for b in range(4)]
    assert len(set(k0_cols)) == 4
    D_bits = 4  # 4 bits per site, top mask = 15 (weight 4 >= k=4!)
    rots = [w[r:] + w[:r] for r in range(m)]

    def support_of_pattern(pat):
        res = [0]
        for site, ch in enumerate(pat):
            shift = site * D_bits
            if ch == 'T':
                mask = 15 << shift
                res = [x | mask for x in res]
            else:
                new_res = []
                for x in res:
                    for v in K0:
                        new_res.append(x | (v << shift))
                res = new_res
        return set(res)

    P = [support_of_pattern(rots[r]) for r in range(m)]
    G = set()
    for smask in range(1, 1 << m):
        if bin(smask).count("1") < 2:
            continue
        idxs = [r for r in range(m) if (smask >> r) & 1]
        pat = ['T' if any(rots[r][s] == 'T' for r in idxs) else 'A' for s in range(m)]
        G |= support_of_pattern(pat)

    B_all = set(G)
    for r in range(m):
        B_all |= P[r]

    for r1 in range(m):
        for r2 in range(r1 + 1, m):
            assert (P[r1] & P[r2]).issubset(G), "Overlap not in G!"

    T12 = [0, 1, 2, 3, 15]
    T34 = [0, 4, 8, 12, 15]
    FULL4 = list(range(16))

    B_fiber = set()
    for a in B_all:
        if a in G:
            fib = FULL4
        else:
            rs = [r for r in range(m) if a in P[r]]
            assert len(rs) == 1
            fib = T12 if (rs[0] % 2 == 0) else T34
        for s in fib:
            B_fiber.add((a, s))

    L0 = [3, 5, 6, 7]
    H0 = [1, 2, 3, 4, 5, 6, 7]
    for u in L0:
        for v in L0:
            assert (u | v) in L0
    for u in H0:
        for v in H0:
            assert (u | v) in H0
    assert set(L0).issubset(set(H0))

    n_out = m * D_bits
    n_aux = 3
    x_bit = 4 + n_out + n_aux
    total_bits = x_bit + 1

    F = set()
    F.add(0)
    F.add(15)
    for (a, s) in B_fiber:
        base = s | (a << 4)
        for c in L0:
            F.add(base | (c << (4 + n_out)))
        for c in H0:
            F.add(base | (c << (4 + n_out)) | (1 << x_bit))

    F_list = sorted(F)
    N = len(F_list)
    print(f"Constructed finite family F: N = {N} sets on {total_bits} elements")
    print(f"  |B_all| = {len(B_all)}, |G| = {len(G)}, |B_fiber| = {len(B_fiber)}")
    Bf_list = list(B_fiber)
    for i in range(len(Bf_list)):
        a1, s1 = Bf_list[i]
        for j in range(i, len(Bf_list)):
            a2, s2 = Bf_list[j]
            assert (a1 | a2, s1 | s2) in B_fiber, "B_fiber NOT union-closed!"

    for (a, s) in B_fiber:
        assert (a, 15) in B_fiber

    cols = []
    for bit in range(total_bits):
        col = tuple((r >> bit) & 1 for r in F_list)
        cols.append(col)
    assert len(set(cols)) == total_bits, "Duplicate columns (clones) found!"

    nonempty = [r for r in F_list if r != 0]
    for bit in range(total_bits):
        hits = sum((r >> bit) & 1 for r in nonempty)
        assert 0 < hits < len(nonempty), f"Bit {bit} violates eligibility: hits={hits}/{len(nonempty)}"

    avoiding = [r for r in nonempty if not ((r >> x_bit) & 1)]
    min_k = min(bin(r).count("1") for r in avoiding)
    assert min_k == 4, f"Expected k=4, got {min_k}"
    print(f"  [PASS] Minimal nonempty avoiding row size is EXACTLY k = {min_k}!")

    L_rows = [r for r in F_list if not ((r >> x_bit) & 1)]
    H_rows = [r for r in F_list if ((r >> x_bit) & 1)]
    a_cnt, b_cnt = len(L_rows), len(H_rows)
    Z_cnt = 3 * a_cnt + b_cnt
    in_t = []
    for bit in range(4):
        l_y = sum((r >> bit) & 1 for r in L_rows)
        j_y = sum((r >> bit) & 1 for r in H_rows)
        in_t.append((3 * l_y + j_y) / Z_cnt)
    print(f"  a={a_cnt}, b={b_cnt}, p={b_cnt/N:.6f}")
    print(f"  Inside bits weighted frequencies t_1..t_4 = {[round(x, 6) for x in in_t]}")
    degrees = [sum((r >> bit) & 1 for r in F_list) for bit in range(total_bits)]
    assert (N, total_bits, len(B_fiber)) == (57598, 24, (N-2)//11)
    assert len(set(in_t)) == 1
    assert (b_cnt, max(degrees)) == (36652, 43714)
    print("Pivot degree, maximum degree:", b_cnt, max(degrees))
    print("Coordinates achieving maximum:", [i for i, d in enumerate(degrees) if d == max(degrees)])


if __name__ == "__main__":
    verify_finite_k4_construction()
