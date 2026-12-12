"""The constant-gap construction; loss is computed directly for either order of degrees."""
def build_local_separation_family(m: int):


    assert m >= 5
    U_mask = 0b1111
    x_bit = 1 << 4
    p_bit = 1 << 5
    U1_bits = [6 + i for i in range(m)]
    U2_bits = [6 + m + i for i in range(m)]
    U1_mask = sum(1 << b for b in U1_bits)
    U2_mask = sum(1 << b for b in U2_bits)

    T01 = [0, 1, 2, 3, 15]
    T23 = [0, 4, 8, 12, 15]
    FULL4 = list(range(16))

    proper = list(range((1 << m) - 1))
    proper_sorted = sorted(proper, key=lambda s: (s.bit_count(), s))
    c = 13
    D_set = set(proper_sorted[:c])

    def embed(s, bits):
        res = 0
        for i, b in enumerate(bits):
            if (s >> i) & 1:
                res |= (1 << b)
        return res

    F = set()
    F.add(0)
    F.add(U_mask)

    for s in proper:
        w = embed(s, U1_bits) | U2_mask
        xp_list = [0, x_bit] if s in D_set else [0, x_bit, x_bit | p_bit]
        for xp in xp_list:
            for f in T01:
                F.add(w | xp | f)

    for t in proper:
        w = U1_mask | embed(t, U2_bits)
        xp_list = [0, x_bit] if t in D_set else [0, x_bit, x_bit | p_bit]
        for xp in xp_list:
            for f in T23:
                F.add(w | xp | f)

    g = U1_mask | U2_mask
    for xp in [0, x_bit, x_bit | p_bit]:
        for f in FULL4:
            F.add(g | xp | f)

    return F, 6 + 2 * m, 4, [0, 1, 2, 3]


def verify_family(m: int, check_full_uc: bool = True):
    F, nbits, x, U = build_local_separation_family(m)
    F_list = sorted(F)
    N = len(F_list)
    x_bit = 1 << x
    b = sum(1 for r in F_list if r & x_bit)

    if check_full_uc:
        for i in range(N):
            ri = F_list[i]
            for j in range(i, N):
                if (ri | F_list[j]) not in F:
                    raise AssertionError(f"NOT UC at m={m}: {ri} | {F_list[j]}")

    U_mask = sum(1 << y for y in U)
    assert U_mask in F
    min_avoid = min(r.bit_count() for r in F_list if r != 0 and not (r & x_bit))
    assert min_avoid == 4, f"min_avoid={min_avoid}"

    cols = {}
    for v in range(nbits):
        col = tuple(1 if (r & (1 << v)) else 0 for r in F_list)
        assert col not in cols, f"Clones found: {cols[col]} and {v}"
        cols[col] = v

    def pair_stats(v):
        mask = 1 << v
        degree = sum(bool(r & mask) for r in F_list)
        joint_abs = sum(not (r & (mask | x_bit)) for r in F_list)
        weighted = sum((1 if r & x_bit else 3) for r in F_list if r & mask)
        return degree, weighted, 2 * joint_abs + abs(b - degree)

    for y in U:
        degree, weighted, loss = pair_stats(y)
        assert degree < b
        assert 4 * N - 3 * (b + weighted) == 1
        assert 3 * loss >= 2 * N
    outside_degree, _, outside_loss = pair_stats(6)
    assert outside_degree > b
    M = (1 << m) - 1
    assert (N, b, 2 * N - 3 * b) == (30 * M - 80, 20 * M - 98, 134)
    print(m, N, b, outside_degree, outside_loss, 2*N, check_full_uc)


if __name__ == "__main__":
    for m in range(5, 11):
        verify_family(m, check_full_uc=(m <= 6))
