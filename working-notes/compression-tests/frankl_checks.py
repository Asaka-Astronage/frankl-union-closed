import math
import random
from itertools import permutations

# ==============================================================================
# Helper functions
# ==============================================================================
def is_union_closed(masks):
    s = set(masks)
    lst = list(s)
    for i in range(len(lst)):
        a = lst[i]
        for j in range(i, len(lst)):
            if (a | lst[j]) not in s:
                return False
    return True

def union_closure(gens):
    cur = set(gens)
    while True:
        new = set(cur)
        lst = list(cur)
        for i in range(len(lst)):
            a = lst[i]
            for j in range(i, len(lst)):
                new.add(a | lst[j])
        if len(new) == len(cur):
            return sorted(cur)
        cur = new

def marginals_unif(masks, n):
    m = len(masks)
    cnt = [0] * n
    for s in masks:
        for i in range(n):
            if s & (1 << i):
                cnt[i] += 1
    return [c / m for c in cnt]

def entropy(probs):
    h = 0.0
    for p in probs:
        if p > 1e-15:
            h -= p * math.log2(p)
    return h

# ==============================================================================
# CHECK F1: Minimax-FKG value v(F) vs pmax(F) + RRCE under Global Upset-FKG
# ==============================================================================
def compute_upsets(masks):
    """Return list of all non-empty upsets of (masks, subseteq) for small |masks|."""
    # For |masks| <= 18, compute upsets via antichains / DP
    m = len(masks)
    # precompute upper closure of each element
    up = [0] * m
    for i in range(m):
        bits = 0
        for j in range(m):
            if (masks[i] & masks[j]) == masks[i]:
                bits |= (1 << j)
        up[i] = bits
    upsets = set()
    # BFS generating all unions of principal upsets
    frontier = {0}
    seen = {0}
    while frontier:
        nxt = set()
        for u in frontier:
            for i in range(m):
                nu = u | up[i]
                if nu not in seen:
                    seen.add(nu)
                    nxt.add(nu)
        frontier = nxt
    seen.discard(0)
    return list(seen)

def minimax_upset_value(masks, n, steps=400):
    """
    Approximate v(S) = max_{q in Delta(n)} min_{G upset} E[q(A) | A in G]
    using multiplicative weights / subgradient ascent (gives rigorous LOWER bound on v(S),
    and the min over upsets for best q gives exact value for that q).
    """
    upsets = compute_upsets(masks)
    m = len(masks)
    # Precompute upset frequency matrix: for each upset G, vector of element frequencies
    upset_vecs = []
    for u in upsets:
        sz = bin(u).count('1')
        vec = [0.0] * n
        for idx in range(m):
            if u & (1 << idx):
                s = masks[idx]
                for i in range(n):
                    if s & (1 << i):
                        vec[i] += 1.0
        upset_vecs.append([x / sz for x in vec])
    # Multiplicative weights on q in Delta(n)
    q = [1.0 / n] * n
    best_val = -1.0
    best_q = q[:]
    for t in range(1, steps + 1):
        # find worst upset for current q
        worst_v = 2.0
        worst_vec = None
        for vec in upset_vecs:
            val = sum(q[i] * vec[i] for i in range(n))
            if val < worst_v:
                worst_v = val
                worst_vec = vec
        if worst_v > best_val:
            best_val = worst_v
            best_q = q[:]
        # update q toward worst_vec
        eta = 1.0 / math.sqrt(t)
        q = [q[i] * math.exp(eta * worst_vec[i]) for i in range(n)]
        s = sum(q)
        q = [x / s for x in q]
    return best_val, best_q, len(upsets)

def compute_H_union_R_unif(masks, n, alphas):
    N = 1 << n
    m = len(masks)
    union_dist = [0.0] * N
    for R in range(N):
        pR = 1.0
        for i in range(n):
            pR *= alphas[i] if (R & (1 << i)) else (1.0 - alphas[i])
        if pR < 1e-15:
            continue
        buckets = {}
        for s in masks:
            key = s & R
            if key not in buckets:
                buckets[key] = []
            buckets[key].append(s)
        for states in buckets.values():
            k = len(states)
            w = pR / (m * k)
            for a in states:
                for b in states:
                    union_dist[a | b] += w
    return entropy(union_dist)

print("=" * 72)
print("CHECK F1: Minimax Upset-FKG value v(S) vs pmax(S) & RRCE")
print("=" * 72)

# Check our previous non-UC counterexample 2^[4] u {a,b,c} (n=7, |S|=17)
ce17 = list(range(16)) + [0b1110000]
v17, q17, nu17 = minimax_upset_value(ce17, 7, steps=500)
p17 = max(marginals_unif(ce17, 7))
print(f"2^[4] u {{a,b,c}} (non-UC, |S|=17): pmax={p17:.4f}, v(S)={v17:.4f} (gap={p17-v17:.4f}), #upsets={nu17}")

# Check Raz 2017 Reimer CE (n=8, |S|=11)
raz_sets = [
    [1,2,3,4,5,6,7,8], [2,4,6,7,8], [1,3,5,8], [1,4,7,8], [2,3,5,6],
    [1,3,7], [2,3,5], [2,4,6], [4,5,6,7], [8], [1]
]
raz_masks = [sum(1 << (x-1) for x in s) for s in raz_sets]
v_raz, q_raz, nu_raz = minimax_upset_value(raz_masks, 8, steps=500)
p_raz = max(marginals_unif(raz_masks, 8))
print(f"Raz 2017 Reimer CE (non-UC, |S|=11): pmax={p_raz:.4f}, v(S)={v_raz:.4f} (gap={p_raz-v_raz:.4f}), #upsets={nu_raz}")

# Check C5 edge UC family (5 points, 16 sets — Graveyard #1 CE to single-element upset)
c5_gens = [0b00011, 0b00110, 0b01100, 0b11000, 0b10001]
c5_uc = union_closure(c5_gens)
v_c5, q_c5, nu_c5 = minimax_upset_value(c5_uc, 5, steps=500)
p_c5 = max(marginals_unif(c5_uc, 5))
print(f"C5-edge UC (n=5, |F|=16, Graveyard #1): pmax={p_c5:.4f}, v(F)={v_c5:.4f}, #upsets={nu_c5}")

# Check 2^[4] \ {[4]} (n=4, |S|=15, non-UC, pmax=7/15=0.4667)
cube4_m = list(range(15))
v_c4, q_c4, nu_c4 = minimax_upset_value(cube4_m, 4, steps=500)
p_c4 = max(marginals_unif(cube4_m, 4))
print(f"2^[4]\\{{[4]}} (non-UC, |S|=15): pmax={p_c4:.4f}, v(S)={v_c4:.4f} (gap={p_c4-v_c4:.4f}), #upsets={nu_c4}")

# Check random non-UC families on n=4,5 with pmax < 0.5 AND Top element [n] in S:
# test whether ANY has v(S) >= pmax - 0.01 AND RRCE <= 0!
rng = random.Random(2026)
fkg_tested = 0
fkg_rrce_min = 1e9
for n_test in [4, 5]:
    N = 1 << n_test
    top = N - 1
    for _ in range(300):
        k = rng.randint(4, min(14, N - 1))
        pool = list(range(N - 1))
        masks = sorted(rng.sample(pool, k - 1) + [top])
        pmax = max(marginals_unif(masks, n_test))
        if pmax >= 0.5 - 1e-9:
            continue
        v, _, _ = minimax_upset_value(masks, n_test, steps=200)
        if v >= pmax - 0.03:
            fkg_tested += 1
            HA = math.log2(len(masks))
            best = max(compute_H_union_R_unif(masks, n_test, [a]*n_test) - HA
                       for a in [0.0, 0.25, 0.5, 0.75, 0.9, 0.96])
            if best < fkg_rrce_min:
                fkg_rrce_min = best
print(f"Random non-UC (n=4,5, top in S, pmax<0.5, v>=pmax-0.03): count={fkg_tested}, min RRCE diff={fkg_rrce_min:+.6f}")

# ==============================================================================
# CHECK F2: Variance-Entropy Bound & Escape Tradeoff for Bounded-Width UC Families
# ==============================================================================
print("\n" + "=" * 72)
print("CHECK F2: Variance-Entropy Identity E[|AuB|-|A|] = sum p_i(1-p_i) & Width Bound")
print("=" * 72)

def test_var_ent(name, masks, n):
    m = len(masks)
    p = marginals_unif(masks, n)
    var_sum = sum(x * (1.0 - x) for x in p)
    ent_sum = sum(entropy([x, 1.0 - x]) for x in p)
    # Direct exact E[|A u B| - |A|]
    avg_A = sum(bin(a).count('1') for a in masks) / m
    tot_u = 0
    for a in masks:
        for b in masks:
            tot_u += bin(a | b).count('1')
    avg_AuB = tot_u / (m * m)
    sizes = [bin(a).count('1') for a in masks if a != 0]
    width = (max(sizes) - min(sizes)) if sizes else 0
    # Upper bound from width W (excluding empty set if width is measured on non-empty):
    # Actually E[|AuB| - |A|] <= width_all
    width_all = max(bin(a).count('1') for a in masks) - min(bin(a).count('1') for a in masks)
    # Concave bound: n * h((1 - sqrt(1 - 4*var_sum/n))/2)
    t = min(0.25, var_sum / n)
    p_eff = 0.5 * (1.0 - math.sqrt(max(0.0, 1.0 - 4.0 * t)))
    bound_log2m = n * entropy([p_eff, 1.0 - p_eff])
    print(f"{name:28s} | n={n:2d} |F|={m:4d} log2|F|={math.log2(m):6.3f} | sum p(1-p)={var_sum:6.3f} (exact dE={avg_AuB-avg_A:6.3f}) | concave_ub={bound_log2m:6.3f} | W_all={width_all}")

# Test on several UC families: Boolean cube, C5-edge, random UC, and 2-ball-like UC
test_var_ent("Boolean cube 2^[6]", list(range(64)), 6)
test_var_ent("C5-edge UC (n=5)", c5_uc, 5)
# Two-ball UC family: subsets around P={0,1,2,3} and Q={4,5,6,7} plus top [8]
# Take P={0..3} with all 3-subsets of P? Union-closed: all sets containing >=3 of P and <=1 of Q? No, just P and its supersets inside P u {4}, plus Q and its supersets inside Q u {0}, closed under union!
tb_gens = [0b00001111, 0b00011111, 0b00101111, 0b01001111, 0b11110000, 0b11110001, 0b11110010, 0b11110100]
tb_uc = union_closure(tb_gens)
test_var_ent("Two-ball UC (n=8)", tb_uc, 8)
# Random UC families on n=7,8,9
for idx in range(5):
    n_r = 8
    gens = [rng.randrange(1, 1 << n_r) for _ in range(rng.randint(4, 7))]
    uc = union_closure(gens)
    if len(uc) <= 500:
        test_var_ent(f"Rand UC #{idx+1} (n=8)", uc, n_r)

# ==============================================================================
# CHECK F3: All-Permutation Reimer Up-Compression Check on Raz 2017 & Non-UC Families
# ==============================================================================
print("\n" + "=" * 72)
print("CHECK F3: All-Permutation Reimer Condition on Raz 2017 CE & Random Families")
print("=" * 72)

def up_compress_order(masks, n, perm):
    """
    Apply Reimer's coordinate up-compressions u_{perm[0]}, ..., u_{perm[n-1]},
    tracking each original set A -> F_A.
    Returns (mapping dict A->F_A, final filter set, non_interference_ok, I_vec, Delta_vec).
    """
    # Track list of (orig_A, current_set)
    cur = {a: a for a in masks}
    for i in perm:
        bit = 1 << i
        cur_set = set(cur.values())
        nxt = {}
        for orig, s in cur.items():
            if (s & bit) == 0 and ((s | bit) not in cur_set):
                nxt[orig] = s | bit
            else:
                nxt[orig] = s
        cur = nxt
    F_set = set(cur.values())
    # Check Condition 1: A <= F_A and non-interference [A, F_A] cap [B, F_B] = empty
    # Note: [A, F_A] cap [B, F_B] != empty iff (A | B) <= (F_A & F_B)
    items = list(cur.items())
    ok = True
    for idx1 in range(len(items)):
        A, FA = items[idx1]
        if (A & FA) != A:
            ok = False
            break
        for idx2 in range(idx1 + 1, len(items)):
            B, FB = items[idx2]
            if ((A | B) & (FA & FB)) == (A | B):
                ok = False
                break
        if not ok:
            break
    # Also compute I_i(F) and Delta_i(perm) and verify exact identity: p_i - 1/2 = I_i/2 - Delta_i
    m = len(masks)
    I_vec = []
    D_vec = []
    for i in range(n):
        bit = 1 << i
        bd = sum(1 for f in F_set if (f & bit) and ((f ^ bit) not in F_set))
        sh = sum(1 for orig, f in items if ((f ^ orig) & bit))
        I_vec.append(bd / m)
        D_vec.append(sh / m)
    return cur, F_set, ok, I_vec, D_vec

# 1. Test Raz's 2017 Counterexample under 500 random permutations of [8]!
raz_pass = 0
raz_fail = 0
raz_p = marginals_unif(raz_masks, 8)
max_id_err = 0.0
for _ in range(500):
    perm = list(range(8))
    rng.shuffle(perm)
    _, _, ok, I_vec, D_vec = up_compress_order(raz_masks, 8, perm)
    if ok:
        raz_pass += 1
    else:
        raz_fail += 1
    for i in range(8):
        err = abs((raz_p[i] - 0.5) - (0.5 * I_vec[i] - D_vec[i]))
        if err > max_id_err:
            max_id_err = err
print(f"Raz 2017 CE (500 random perms of [8]): Reimer non-interference PASS={raz_pass}, FAIL={raz_fail} (identity max err={max_id_err:.2e})")

# 2. Test C5-edge UC (n=5, all 120 permutations!)
c5_pass = 0
c5_fail = 0
for perm in permutations(range(5)):
    _, _, ok, _, _ = up_compress_order(c5_uc, 5, perm)
    if ok:
        c5_pass += 1
    else:
        c5_fail += 1
print(f"C5-edge UC (all 120 perms of [5]): Reimer non-interference PASS={c5_pass}, FAIL={c5_fail}")

# 3. Exhaustive check on n=3 and random check on n=4,5:
# Does ANY non-UC family with pmax < 0.5 pass All-Permutation Reimer?!
all_perm_ce_3 = 0
for fam_bits in range(1, 1 << 8):
    masks = [s for s in range(8) if fam_bits & (1 << s)]
    if len(masks) < 2 or max(marginals_unif(masks, 3)) >= 0.5 - 1e-9:
        continue
    all_ok = True
    for perm in permutations(range(3)):
        _, _, ok, _, _ = up_compress_order(masks, 3, perm)
        if not ok:
            all_ok = False
            break
    if all_ok:
        all_perm_ce_3 += 1
print(f"Exhaustive n=3: families with pmax < 0.5 passing All-Permutation Reimer = {all_perm_ce_3}")

all_perm_ce_4 = 0
checked_4 = 0
for _ in range(4000):
    k = rng.randint(2, 15)
    masks = sorted(rng.sample(range(16), k))
    if max(marginals_unif(masks, 4)) >= 0.5 - 1e-9:
        continue
    checked_4 += 1
    all_ok = True
    for perm in permutations(range(4)):
        _, _, ok, _, _ = up_compress_order(masks, 4, perm)
        if not ok:
            all_ok = False
            break
    if all_ok:
        all_perm_ce_4 += 1
        print(f"  [n=4 All-Perm Reimer CE!] masks={masks}, pmax={max(marginals_unif(masks,4)):.4f}")
print(f"Random n=4 (pmax < 0.5): checked={checked_4}, passing All-Permutation Reimer = {all_perm_ce_4}")

# Also test 2^[4] \ {[4]} and 2^[5] \ {[5]} and 2^[4] u {a,b,c} under All-Permutation Reimer!
for name, masks, n_t in [("2^[4]\\{[4]}", list(range(15)), 4), ("2^[5]\\{[5]}", list(range(31)), 5), ("2^[4]u{a,b,c}", ce17, 7)]:
    fails = 0
    trials = 24 if n_t == 4 else 100
    perms = list(permutations(range(4))) if n_t == 4 else [rng.sample(range(n_t), n_t) for _ in range(trials)]
    for perm in perms:
        _, _, ok, _, _ = up_compress_order(masks, n_t, perm)
        if not ok:
            fails += 1
    print(f"  {name:16s}: Reimer FAIL = {fails}/{len(perms)}")
