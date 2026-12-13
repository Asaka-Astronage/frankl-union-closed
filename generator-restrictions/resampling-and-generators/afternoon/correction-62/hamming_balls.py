import math
from decimal import Decimal, getcontext

getcontext().prec = 60

def ln_dec(x):
    return x.ln()

LN2 = Decimal(2).ln()

def log2_dec(x):
    return x.ln() / LN2

def h2_dec(p):
    if p <= 0 or p >= 1:
        return Decimal(0)
    return -p * log2_dec(p) - (Decimal(1) - p) * log2_dec(Decimal(1) - p)

print("=== 1. First counterexample within the tested full-layer construction to Note 62 (F1) ===")
print("D = {0^(k+1)} U ({1} x 2^[k])  (union-closed, |D| = 2^k + 1)")
print("U = ({0} x U0) U ({1} x 2^[k]) (D-closed for ANY U0 <= 2^[k])")
print()

best_by_n = {}
for k in range(3, 35):
    # Optimal U0 of size a to minimize sum_{x in U0} |x| is taking smallest-weight vectors!
    # Check all prefix cutoffs of weight levels (and partial weight levels)
    ND = (1 << k) + 1
    d1 = Decimal(1 << k) / Decimal(ND)
    di = Decimal(1 << (k - 1)) / Decimal(ND)
    y1_D = h2_dec(d1)
    yi_D = d1  # * 1

    # Also test exact full-layer Hamming balls U0 = {x : |x| <= w} (completely symmetric in bits 2..k+1!)
    best_diff = Decimal(1e9)
    best_w = None
    best_info = None
    for w in range(0, k // 2 + 1):
        # a = sum_{j=0}^w C(k, j)
        a = sum(math.comb(k, j) for j in range(w + 1))
        # total ones in U0 across all k coordinates: sum_{j=1}^w j * C(k, j) = k * sum_{j=0}^{w-1} C(k-1, j)
        ones_per_coord_U0 = sum(math.comb(k - 1, j) for j in range(w)) if w >= 1 else 0
        NU = (1 << k) + a
        u1 = Decimal(1 << k) / Decimal(NU)
        ui = Decimal((1 << (k - 1)) + ones_per_coord_U0) / Decimal(NU)
        if u1 < ui:
            continue
        # Note: all coordinates 2..k+1 have IDENTICAL u_i = ui, so ANY ordering with bit 1 first
        # is a valid decreasing-u ordering, AND d_2 = ... = d_{k+1} = di,
        # so sum_{i=2}^{k+1} d_i H(U_i | U_{<i}) = di * H(U_{2..k+1} | U_1) EXACTLY!
        y1_U = h2_dec(u1)
        H_U_rest_given_U1 = (Decimal(a) / Decimal(NU)) * log2_dec(Decimal(a)) + u1 * Decimal(k)
        LHS = d1 * y1_U + di * H_U_rest_given_U1
        RHS = (Decimal(1) - u1) * y1_D + Decimal(k) * (Decimal(1) - ui) * yi_D
        diff = LHS - RHS
        if diff < best_diff:
            best_diff = diff
            best_w = w
            best_info = (a, ones_per_coord_U0, u1, ui, LHS, RHS)
    if best_diff < 0:
        a, opc, u1, ui, LHS, RHS = best_info
        print(f"COUNTEREXAMPLE! k={k:2d} (n={k+1:2d}), w={best_w}, |U0|={a}, |D|={ND}, |U|={(1<<k)+a}")
        print(f"    u1={float(u1):.8f} > ui={float(ui):.8f}")
        print(f"    LHS = {LHS:.20f}")
        print(f"    RHS = {RHS:.20f}")
        print(f"    LHS - RHS = {float(best_diff):+.12e}  (STRICTLY NEGATIVE!!)")
        break
    else:
        a, opc, u1, ui, LHS, RHS = best_info
        print(f"  k={k:2d} (n={k+1:2d}), best w={best_w:2d}, |U0|={a:6d}: LHS-RHS = {float(best_diff):+.8e}")

print("\n=== 2. Check additional dimensions within the full-layer construction ===")
for k in range(8, 16):
    ND = (1 << k) + 1
    d1 = Decimal(1 << k) / Decimal(ND)
    di = Decimal(1 << (k - 1)) / Decimal(ND)
    y1_D = h2_dec(d1)
    yi_D = d1
    # Test all symmetric U0 = {x : |x| <= w} AND also partial layer? Wait: if we take a subset of a layer,
    # coordinates might not have equal u_i, EXCEPT if we take a symmetric subset or just check average:
    # Even simpler: check full layers AND check taking ONLY weight <= w with D0 = {0^k}!
    for w in range(1, k // 2 + 1):
        a = sum(math.comb(k, j) for j in range(w + 1))
        opc = sum(math.comb(k - 1, j) for j in range(w))
        NU = (1 << k) + a
        u1 = Decimal(1 << k) / Decimal(NU)
        ui = Decimal((1 << (k - 1)) + opc) / Decimal(NU)
        if u1 < ui:
            continue
        y1_U = h2_dec(u1)
        H_U_rest_given_U1 = (Decimal(a) / Decimal(NU)) * log2_dec(Decimal(a)) + u1 * Decimal(k)
        LHS = d1 * y1_U + di * H_U_rest_given_U1
        RHS = (Decimal(1) - u1) * y1_D + Decimal(k) * (Decimal(1) - ui) * yi_D
        diff = LHS - RHS
        if diff < 0:
            print(f"  FAIL at k={k} (n={k+1}), w={w}, |U0|={a}: diff = {float(diff):+.8e}, (LHS-RHS)/(d1*(1-u1)) = {float(diff/(d1*(1-u1))):+.6f}")
            break
