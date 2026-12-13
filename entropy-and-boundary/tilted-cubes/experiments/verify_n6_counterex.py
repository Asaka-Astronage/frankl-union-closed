import math

def h2(p):
    if p <= 0.0 or p >= 1.0:
        return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def cond_entropies(fam, n, order):
    N = len(fam)
    groups = [fam]
    ys = [0.0] * n
    for bit in order:
        mask = 1 << bit
        new_groups = []
        tot = 0.0
        for g in groups:
            g0 = [s for s in g if not (s & mask)]
            g1 = [s for s in g if (s & mask)]
            if g0 and g1:
                tot += len(g) * h2(len(g1) / len(g))
                new_groups.append(g0)
                new_groups.append(g1)
            elif g0:
                new_groups.append(g0)
            else:
                new_groups.append(g1)
        ys[bit] = tot / N
        groups = new_groups
    return ys

def rec_w_half(D, order):
    if not order:
        return []
    b = order[0]
    rest = order[1:]
    mask = 1 << b
    D0 = [s for s in D if not (s & mask)]
    D1 = [s for s in D if (s & mask)]
    if not D0:
        return [0.0] + rec_w_half(D1, rest)
    if not D1:
        return [0.0] + rec_w_half(D0, rest)
    p = len(D1) / len(D)
    w0 = rec_w_half(D0, rest)
    w1 = rec_w_half(D1, rest)
    avg = [(1.0 - p) * a + p * b_ for a, b_ in zip(w0, w1)]
    hp = h2(p)
    if p > 0.5:
        return [hp] + avg
    d1_rest = [sum(1 for s in D1 if (s >> j) & 1) / len(D1) for j in rest]
    w_rest = [(1.0 - p) * a + p * max(b_, min(a, 2.0 * d1j)) for a, b_, d1j in zip(w0, w1, d1_rest)]
    delta = sum(wr - av for wr, av in zip(w_rest, avg))
    return [hp - delta] + w_rest

# Construct D* on n=6:
# D0 = {4, 6} x 2^{4,5}  (bit0=0, bits 1..3 from {4,6}, bits 4..5 in {0,1,2,3})
# D1 = {1, 5, 7, 11, 15} x {3<<4}  (bit0=1, bits 1..3 from {1,5,7,11,15}, bits 4..5 = 11)
D0 = [x | (z << 4) for x in [4, 6] for z in range(4)]
D1 = [x | (3 << 4) for x in [1, 5, 7, 11, 15]]
D = sorted(set(D0 + D1))

Dset = set(D)
is_uc = all((a | b) in Dset for a in D for b in D)
print(f"D* size={len(D)}, is_uc={is_uc}")

U = sorted([x | (3 << 4) for x in [5, 7, 15]])
Uset = set(U)
is_dcl = all((a | b) in Uset for a in D for b in U)
print(f"U* size={len(U)}, is_D_closed={is_dcl}")

perm = [0, 4, 5, 2, 3, 1]
ds = [sum(1 for s in D if (s >> i) & 1) / len(D) for i in range(6)]
w = rec_w_half(D, perm)
yU = cond_entropies(U, 6, perm)
yD = cond_entropies(D, 6, perm)
lhs = sum(ds[i] * yU[i] for i in range(6))
qs = [1.0 - sum(1 for s in U if (s >> i) & 1) / len(U) for i in perm]
rhs = sum(w[r] * qs[r] for r in range(6))
print(f"perm={perm}")
print(f"d(perm) ={[round(ds[i], 4) for i in perm]}")
print(f"yD(perm)={[round(yD[i], 4) for i in perm]}")
print(f"rec_w   ={[round(x, 4) for x in w]}")
print(f"LHS={lhs:.8f}, RHS(rec_w)={rhs:.8f}, GAP={lhs - rhs:+.8f}")

assert is_uc and is_dcl and lhs-rhs < -0.025
