import math
import random
random.seed(1)

def entropy(probs):
    h = 0.0
    for p in probs:
        if p > 1e-15:
            h -= p * math.log2(p)
    return h

def compute_H_union_R_unif(masks, n, alphas):
    """Exact H(A cup B_alpha) for A ~ Unif(masks)."""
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

def marginals_unif(masks, n):
    m = len(masks)
    cnt = [0] * n
    for s in masks:
        for i in range(n):
            if s & (1 << i):
                cnt[i] += 1
    return [c / m for c in cnt]

def max_diff_unif(masks, n, grid=(0.0, 0.2, 0.4, 0.6, 0.8, 0.9, 0.96, 0.99)):
    HA = math.log2(len(masks))
    best = -1e9
    best_a = 0.0
    for a in grid:
        val = compute_H_union_R_unif(masks, n, [a]*n) - HA
        if val > best:
            best = val
            best_a = a
    return best, best_a

# TEST 1: Explicit fiber-blowup of our n=3 non-uniform counterexample!
# Recall n=3 non-uniform CE had dist ~ [0.47, 0.006, 0.005, 0.12, 0, 0.075, 0.068, 0.25]
# Let's try blowing up weights with 3 extra bits (total n=6):
# Give 000 -> all 2^3=8 subsets of extra bits {3,4,5} (weight 8)
# Give 111 -> 4 subsets of {3,4} (weight 4)
# Give 011, 101, 110 -> 2 subsets of {3} each (weight 2 each)
# Total = 8 + 4 + 2 + 2 + 2 = 18 sets!
# Check marginals:
# bit 0: 4+2+2 = 8/18 < 0.5!
# bit 1: 4+2+2 = 8/18 < 0.5!
# bit 2: 4+2+2 = 8/18 < 0.5!
# bit 3: 4+2+1+1+1 = 9/18 = 0.5 (make 000 have 7 subsets? Say exclude 111 on extra bits -> 7,4,2,2,2 = 17, bit 3 has 3+2+1+1+1=8/17 < 0.5!)
# Let's test this exact blowup!
blowup_masks = []
# 000 + 7 subsets of {3,4,5} (all except 111)
for z in range(7):
    blowup_masks.append(0 | (z << 3))
# 111 + 4 subsets of {3,4}
for z in range(4):
    blowup_masks.append(7 | (z << 3))
# 011, 101, 110 + 2 subsets of {3}
for base in [3, 5, 6]:
    for z in range(2):
        blowup_masks.append(base | (z << 3))

m_b = marginals_unif(blowup_masks, 6)
fine = [k / 100.0 for k in range(100)] + [0.995, 0.999]
d_b, a_b = max_diff_unif(blowup_masks, 6, fine)
print(f"Blowup of n=3 CE (n=6, |S|={len(blowup_masks)}): marginals={[round(x,4) for x in m_b]}, pmax={max(m_b):.4f}")
print(f"   max_a (H(AuB)-H(A)) = {d_b:+.6f} at a={a_b}")

# Try an even tighter blowup: 000 has 16 subsets (4 extra bits {3,4,5,6} -> 0..15 minus top 2 -> 14?), wait n=7:
# 000 + all 15 proper subsets of {3,4,5,6} (15 sets, each extra bit in 7/15)
# 111 + 8 subsets of {3,4,5} (8 sets, bits 3,4,5 in 4/8)
# 011, 101, 110 + 4 subsets of {3,4} each (12 sets, bits 3,4 in 2/4 each)
# bit 0,1,2: 8+4+4 = 16/35 = 0.4571 < 0.5!
# bit 3,4: 7+4+6 = 17/35 = 0.4857 < 0.5!
# bit 5: 7+4 = 11/35 < 0.5!
# bit 6: 7/35 < 0.5!
blowup7 = []
for z in range(15):
    blowup7.append(0 | (z << 3))
for z in range(8):
    blowup7.append(7 | (z << 3))
for base in [3, 5, 6]:
    for z in range(4):
        blowup7.append(base | (z << 3))

m7 = marginals_unif(blowup7, 7)
d7, a7 = max_diff_unif(blowup7, 7, [0.0, 0.2, 0.4, 0.6, 0.8, 0.9, 0.95, 0.98, 0.995])
print(f"Blowup7 (n=7, |S|={len(blowup7)}): pmax={max(m7):.4f}, max_a diff = {d7:+.6f} at a={a7}")

# TEST 2: Make 000's extra bits UNION-CLOSED (full cube 2^4 = 16 sets), while keeping bit 3,4 < 0.5
# Give 000 -> all 16 subsets of {3,4,5,6} (extra bits 8/16)
# Give 111 -> 8 subsets of {3,4,5} (extra bits 4/8)
# Give 011, 101, 110 -> 4 subsets of {3,4} each, EXCEPT shift one to 0? No, keep 2^2=4 subsets of {3,4}
# Instead give 011 -> subsets of {3,4}, 101 -> subsets of {4,5}, 110 -> subsets of {5,3}!
# Then bits 3,4,5 each appear in 8 (from 000) + 4 (from 111) + 4 (from two of the pairs) = 16/36 = 0.4444 < 0.5!
# And bit 6 appears in 8/36 = 0.2222 < 0.5!
# And bits 0,1,2 appear in (8+4+4)/36 = 16/36 = 0.4444 < 0.5!
# AND EVERY FIBER IS A FULL BOOLEAN CUBE!
blowup7_sym = []
for z in range(16):
    blowup7_sym.append(0 | (z << 3))
for z in range(8):
    blowup7_sym.append(7 | (z << 3))
for base, bits in [(3, (3,4)), (5, (4,5)), (6, (5,3))]:
    for c0 in (0, 1):
        for c1 in (0, 1):
            blowup7_sym.append(base | (c0 << bits[0]) | (c1 << bits[1]))

m7s = marginals_unif(blowup7_sym, 7)
d7s, a7s = max_diff_unif(blowup7_sym, 7, [0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 0.98, 0.995])
print(f"Blowup7_sym (n=7, |S|={len(blowup7_sym)}): pmax={max(m7s):.4f}, max_a diff = {d7s:+.6f} at a={a7s}")

# Check vector alphas on Blowup7_sym!
rng = random.Random(7)
best_v = -1e9
for _ in range(50):
    al = [rng.random() for _ in range(7)]
    v = compute_H_union_R_unif(blowup7_sym, 7, al) - math.log2(len(blowup7_sym))
    if v > best_v:
        best_v = v
print(f"   Blowup7_sym best random vector alpha diff = {best_v:+.6f}")

# TEST 3: Aggressive hill-climbing on UNIFORM families for n=4, 5
print("\n--- Aggressive Hill-Climbing on Uniform Families (n=4, 5) with pmax < 0.5 ---")
for n in [4, 5]:
    N = 1 << n
    best_obj = 1e9
    best_masks = None
    for restart in range(60):
        k = rng.randint(3, N - 1)
        cur = set(rng.sample(range(N), k))
        # push to pmax < 0.5 if not
        for _ in range(30):
            if max(marginals_unif(list(cur), n)) < 0.5 - 1e-9:
                break
            # remove a high-popcount set, add a low-popcount set
            hi = max(cur, key=lambda x: bin(x).count('1'))
            avail = [x for x in range(N) if x not in cur]
            if not avail:
                break
            lo = min(avail, key=lambda x: bin(x).count('1'))
            cur.remove(hi)
            cur.add(lo)
        if max(marginals_unif(list(cur), n)) >= 0.5 - 1e-9:
            continue
        cur_obj, _ = max_diff_unif(list(cur), n)
        for it in range(120):
            cand = set(cur)
            op = rng.randrange(3)
            if op == 0 and len(cand) < N - 1:
                cand.add(rng.choice([x for x in range(N) if x not in cand]))
            elif op == 1 and len(cand) > 3:
                cand.remove(rng.choice(list(cand)))
            else:
                avail = [x for x in range(N) if x not in cand]
                if avail:
                    cand.remove(rng.choice(list(cand)))
                    cand.add(rng.choice(avail))
            if max(marginals_unif(list(cand), n)) >= 0.5 - 1e-9:
                continue
            obj, _ = max_diff_unif(list(cand), n)
            if obj <= cur_obj:
                cur = cand
                cur_obj = obj
        if cur_obj < best_obj:
            best_obj = cur_obj
            best_masks = sorted(cur)
    fine_obj, fine_a = max_diff_unif(best_masks, n, [i/100.0 for i in range(100)] + [0.995, 0.999])
    print(f"n={n}: worst uniform family |S|={len(best_masks)}, pmax={max(marginals_unif(best_masks,n)):.4f}, max_a diff={fine_obj:+.8f} at a={fine_a}")
    print(f"   masks={best_masks}")
