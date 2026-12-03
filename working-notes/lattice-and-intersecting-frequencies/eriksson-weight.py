"""Exact max weight of a 3-wise intersecting subfamily on Eriksson's 8-point admissible weight."""

def union_span(generators):
    family = {0}
    for g in generators:
        family |= {s | g for s in family}
    return family

def eriksson_8():
    seed = 0b00111
    common = [0b01000, 0b10000, 0b01010, 0b10001, seed]
    free = [1 << j for j in (5, 6, 7)]
    layers = [
        union_span(common + free + [0b00100]) - {0},
        union_span(common + free) - {0},
        union_span([seed] + free) - {0},
        {seed},
    ]
    w = {s: sum(v for v, F in zip((1, 1, 4, 8), layers) if s in F) for s in range(1, 256)}
    return {s: v for s, v in w.items() if v > 0}

w_map = eriksson_8()
W = sum(w_map.values())
print(f"Support size = {len(w_map)}, total weight W = {W}")
best_star = max(sum(val for s, val in w_map.items() if (s & (1 << i))) for i in range(8))
print(f"Best star (1-element) = {best_star}/{W} = {best_star/W:.6f}")

# Notice: any set of size >= 6 has complement of size <= 2, so any triple of sets where one has size >= 6...
# Actually, let's order sets by descending weight, then descending popcount (wait: if we pick large-weight sets first, pruning is instant!).
# Even better: any set s that contains EVERY element of some set? No, just use branch-and-bound with antichain P_list!
# To speed up massively: notice that if X is a superset of some Y ALREADY in E, then X is AUTOMATICALLY compatible with E
# AND adds NO new minimal elements to P_list (since X & A >= Y & A)!
# Wait: even better, in any OPTIMAL 3-wise intersecting family E, E is an UPSET in supp(w)!
# So whenever we INCLUDE xj, ALL supersets of xj in `rest` can be FORCED-INCLUDED immediately (no branching!),
# and whenever we EXCLUDE xj, ALL subsets of xj in `rest` can be FORCED-EXCLUDED immediately!!
items = sorted(w_map.items(), key=lambda kv: (-kv[1], kv[0].bit_count()))
sets = [kv[0] for kv in items]
wts = [kv[1] for kv in items]
N = len(sets)

def add_minimal(P_list, new_mask):
    for m in P_list:
        if (m & new_mask) == m:
            return P_list
    return [m for m in P_list if (new_mask & m) != new_mask] + [new_mask]

best = 0
best_E = []
nodes = 0

def dfs(cur_w, E_list, P_list, avail):
    global best, best_E, nodes
    nodes += 1
    if cur_w > best:
        best = cur_w
        best_E = list(E_list)
    if not avail:
        return
    rem_w = sum(wts[j] for j in avail)
    if cur_w + rem_w <= best:
        return
    # Pick branching element: highest weight, tie-break smallest popcount (forces lots of supersets/subsets!)
    j = avail[0]
    rest = avail[1:]
    xj = sets[j]

    # Branch 1: INCLUDE xj (and force-include all supersets of xj in rest!)
    new_E = list(E_list)
    new_P = list(P_list)
    forced_w = wts[j]
    new_P = add_minimal(new_P, xj)
    for e in E_list:
        new_P = add_minimal(new_P, xj & e)
    new_E.append(xj)
    rem_rest = []
    for k in rest:
        xk = sets[k]
        if (xk & xj) == xj:
            # superset of xj -> automatically compatible and adds nothing to P!
            forced_w += wts[k]
            new_E.append(xk)
        else:
            rem_rest.append(k)
    new_avail = [k for k in rem_rest if all((sets[k] & m) != 0 for m in new_P)]
    dfs(cur_w + forced_w, new_E, new_P, new_avail)

    # Branch 2: EXCLUDE xj (and force-exclude all subsets of xj in rest!)
    rest_excl = [k for k in rest if (sets[k] & xj) != sets[k]]
    dfs(cur_w, E_list, P_list, rest_excl)

dfs(0, [], [], list(range(N)))
print(f"Exact max 3-wise intersecting weight on Eriksson 8-point weight:")
print(f"  best = {best}/{W} = {best/W:.6f} (visited {nodes} nodes, |E|={len(best_E)})")
for a in best_E:
    for b in best_E:
        for c in best_E:
            assert (a & b & c) != 0
print("  Verified 3-wise intersecting!")
# Also check exact max 2-wise intersecting weight for comparison!
best2 = best_star
def dfs2(cur_w, E_list, avail):
    global best2
    if cur_w > best2:
        best2 = cur_w
    if not avail:
        return
    if cur_w + sum(wts[j] for j in avail) <= best2:
        return
    j = avail[0]
    rest = avail[1:]
    xj = sets[j]
    forced_w = wts[j]
    rem_rest = []
    for k in rest:
        xk = sets[k]
        if (xk & xj) == xj:
            forced_w += wts[k]
        elif (xk & xj) != 0:
            rem_rest.append(k)
    dfs2(cur_w + forced_w, E_list + [xj], rem_rest)
    rest_excl = [k for k in rest if (sets[k] & xj) != sets[k]]
    dfs2(cur_w, E_list, rest_excl)

dfs2(0, [], list(range(N)))
print(f"Exact max 2-wise intersecting weight on Eriksson 8-point weight: {best2}/{W} = {best2/W:.6f}")
