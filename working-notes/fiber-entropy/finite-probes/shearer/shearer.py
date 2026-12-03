#!/usr/bin/env python3
"""Reproduce the Shearer fiber tables with base-2 entropy."""
import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass
from functools import cache, reduce
from itertools import combinations, combinations_with_replacement, product
from math import fsum, log2, prod
from operator import or_
from pathlib import Path

EPS = 1e-10
VAR_CUTOFF = 1 / 16
CENSUS = Path(__file__).resolve().parent.parent / (
    "data/representatives.txt"
)


def masks(n, size):
    return tuple(sum(c) for c in combinations((1 << i for i in range(n)), size))


def h(counts):
    counts = tuple(counts)
    total = sum(counts)
    return log2(total) - fsum(c * log2(c) for c in counts if c) / total


def mean(values):
    values = tuple(values)
    return fsum(values) / len(values)


def show(mask):
    return "".join(str(i + 1) if i < 9 else f".{i + 1}"
                   for i in range(mask.bit_length()) if mask >> i & 1) or "∅"


def freq(arm, n):
    return [mean((x >> i) & 1 for x in arm) for i in range(n)]


def data_support(arm):
    return reduce(or_, arm, 0)


def closed(arm):
    members = set(arm)
    return all(x | y in members for x, y in product(arm, repeat=2))


def separated(arm, n):
    columns = {tuple((x >> i) & 1 for x in arm) for i in range(n)}
    return len(columns) == n


def min_disagreement(arm, n):
    return min(mean(((x & m).bit_count() == 1) for x in arm)
               for m in masks(n, 2))


@dataclass
class Fiber:
    u: int
    count: int
    exact: float
    one: float
    two: float
    three: float
    matching: float
    local_one: float
    local_two: float
    support_one: float
    support_two: float
    vx: float
    vy: float
    distance: float
    mad_x: float
    mad_y: float
    shift_x: float
    shift_y: float

    @property
    def gain(self):
        return self.one - self.two

    @property
    def variance(self):
        return (self.vx + self.vy) / 2


def fibers(a, b, n, *, details=False):
    singles, doubles = masks(n, 1), masks(n, 2)
    triples = masks(n, 3) if details else ()
    full = (1 << n) - 1
    by_union = defaultdict(list)
    for x, y in product(a, b):
        by_union[x | y].append(x | (y << n))
    local_h, support_h = {}, {}
    if details:
        # This lookup only uses the projected arms and the local output.
        for m in singles + doubles:
            table = defaultdict(Counter)
            for x, y in product(a, b):
                table[(x | y) & m][(x & m, y & m)] += 1
            local_h[m] = {u: h(c.values()) for u, c in table.items()}
            support_h[m] = {u: log2(len(c)) for u, c in table.items()}
    mu_x = mean(x.bit_count() for x in a) / n
    mu_y = mean(y.bit_count() for y in b) / n
    result = []
    fixed_pair_gains = Counter()
    for u, pairs in sorted(by_union.items()):
        total = len(pairs)
        ent = {}
        px, py = [], []
        for m in singles:
            bucket = Counter(z & (m | (m << n)) for z in pairs)
            ent[m] = h(bucket.values())
            px.append((bucket[m] + bucket[m | (m << n)]) / total)
            py.append((bucket[m << n] + bucket[m | (m << n)]) / total)
        for m in doubles + triples:
            packed = m | (m << n)
            ent[m] = h(Counter(z & packed for z in pairs).values())
        one = fsum(ent[m] for m in singles)
        two = fsum(ent[m] for m in doubles) / (n - 1) if doubles else one
        three = (fsum(ent[m] for m in triples) / ((n - 1) * (n - 2) / 2)
                 if triples else two)
        exact = log2(total)
        assert exact <= two + EPS <= one + 2 * EPS
        assert exact <= three + EPS <= two + 2 * EPS

        vx = mean(p * (1-p) for p in px)
        vy = mean(p * (1-p) for p in py)
        distance = mean(min(p, 1-p) for p in px + py)
        if details:
            pair_gain = {m: fsum(ent[i] for i in singles if i & m) - ent[m]
                         for m in doubles}
            for m, gain in pair_gain.items():
                fixed_pair_gains[m] += gain * total
            matching = one - match(full, pair_gain)
            sx = [(z & full).bit_count() / n for z in pairs]
            sy = [(z >> n).bit_count() / n for z in pairs]
            mad_x = mean(abs(s - mu_x) for s in sx)
            mad_y = mean(abs(s - mu_y) for s in sy)
            loc1 = fsum(local_h[m][u & m] for m in singles)
            loc2 = fsum(local_h[m][u & m] for m in doubles) / (n-1) if doubles else loc1
            cap1 = fsum(support_h[m][u & m] for m in singles)
            cap2 = fsum(support_h[m][u & m] for m in doubles) / (n-1) if doubles else cap1
            assert exact <= matching + EPS
            assert two <= cap2 + EPS <= cap1 + 2 * EPS
            shift_x, shift_y = mean(px) - mu_x, mean(py) - mu_y
        else:
            matching = loc1 = loc2 = cap1 = cap2 = 0.0
            mad_x = mad_y = shift_x = shift_y = 0.0
        result.append(Fiber(u, total, exact, one, two, three, matching,
                            loc1, loc2, cap1, cap2, vx, vy, distance,
                            mad_x, mad_y, shift_x, shift_y))
    return result, match(full, fixed_pair_gains) / (len(a) * len(b))


def match(full, gains):
    @cache
    def best(s):
        if not s:
            return 0.0
        i = s & -s
        rest = s ^ i
        return max([best(rest)] + [gains[i | j] + best(rest ^ j)
                                   for j in gains_singles if j & rest])
    gains_singles = tuple(1 << i for i in range(full.bit_length()))
    return best(full) if gains else 0.0


def avg(rows, field):
    return fsum(r.count * getattr(r, field) for r in rows) / sum(r.count for r in rows)


def classification(row):
    if row.gain <= EPS:
        return "—"
    return "正分散" if row.variance >= VAR_CUTOFF else "ほぼ固定"


def chains(a, b, n):
    """Best ordered partitions with maximum block size one and two."""
    pairs = tuple(product(a, b))
    full = (1 << n) - 1
    blocks = masks(n, 1) + masks(n, 2)

    @cache
    def best(past):
        if past == full:
            return 0.0, 0.0
        groups = Counter((x & past, y & past) for x, y in pairs)
        hist_entropy = h(groups.values())
        one, two = 0.0, 0.0
        for m in blocks:
            if m & past:
                continue
            ent = h(Counter((x & past, y & past, (x | y) & m)
                            for x, y in pairs).values()) - hist_entropy
            child_one, child_two = best(past | m)
            if m.bit_count() == 1:
                one = max(one, ent + child_one)
            two = max(two, ent + child_two)
        return one, two

    return best(0)


def print_fibers(label, a, b, n, *, listing=True):
    rows, fixed = fibers(a, b, n, details=True)
    c = log2(len(a) * len(b))
    exact, one, two, three = (avg(rows, field) for field in ("exact", "one", "two", "three"))
    c1, c2 = chains(a, b, n)
    ad1, ad2 = (avg(rows, field) for field in ("mad_x", "mad_y"))
    px, py = freq(a, n), freq(b, n)
    lift_x = mean(r * (1-p) for p, r in zip(px, py))
    lift_y = mean(p * (1-r) for p, r in zip(px, py))
    mix_entropy = h(r.count for r in rows)
    assert abs(c - exact - mix_entropy) < EPS
    assert c1 <= c2 + EPS and c2 <= mix_entropy + EPS
    l1, l2, s1, s2 = (avg(rows, field) for field in
                      ("local_one", "local_two", "support_one", "support_two"))
    print(f"\n{label} n={n} a={len(a)} b={len(b)} c={len(rows)} C={c:.6f}"
          f" pmax=({max(px):.6f},{max(py):.6f})")
    print("H(U), L1, L2, L3, Lmatching_fixed, Lmatching_adapt,"
          " Llocal1, Llocal2, Lsupport1, Lsupport2, chain1, chain2")
    print(" ".join(f"{x:.6f}" for x in
                   (c-exact, c-one, c-two, c-three, c-one+fixed, c-avg(rows,"matching"),
                    c-l1, c-l2, c-s1, c-s2, c1, c2)))
    v_a, v_b = (mean(p * (1-p) for p in ps) for ps in (px, py))
    print(f"means=({mean(px):.6f},{mean(py):.6f}) MAD(A,B)=({ad1:.6f},{ad2:.6f})"
          f" marginal_var=({v_a:.6f},{v_b:.6f}) mixed_lift=({lift_x:.6f},{lift_y:.6f})"
          f" positive_mass={sum(r.count for r in rows if r.gain>EPS)/(len(a)*len(b)):.6f}")
    if listing:
        print("| U | 個数 | H | B1 | B2 | C-B2 | G | v | d | MAD X/Y | 平均の移動 X/Y | 型 |")
        print("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|")
        for r in rows:
            print(f"| {show(r.u)} | {r.count} | {r.exact:.6f} | {r.one:.6f} | {r.two:.6f}"
                  f" | {c-r.two:.6f} | {r.gain:.6f} | {r.variance:.6f} | {r.distance:.6f}"
                  f" | {r.mad_x:.6f}/{r.mad_y:.6f} | {r.shift_x:+.6f}/{r.shift_y:+.6f}"
                  f" | {classification(r)} |")
    return rows


def product_arms(a, n, b):
    return tuple(x | (y << n) for y in b for x in a)


def tagged_seed_search():
    for n in (2, 3):
        subsets = range(1 << n)
        arms = defaultdict(list)
        for size in range(2, len(subsets) + 1):
            arms[size] = [a for a in combinations(subsets, size) if closed(a)]
        stats = defaultdict(Counter)
        best_compressed = None
        for same_size in arms.values():
            for a, b in combinations_with_replacement(same_size, 2):
                if data_support(a+b) != (1 << n)-1:
                    continue
                rows, _ = fibers(a, b, n)
                if n == 3 and len(rows) < len(a):
                    gain = avg(rows, "gain")
                    candidate = (gain / log2(len(a)), gain, a, b)
                    if best_compressed is None or candidate > best_compressed:
                        best_compressed = candidate
                for group in ["all"] + (["compressed"] if len(rows) < len(a) else []):
                    s = stats[group]
                    s["pairs"] += 1
                    s["strict_pairs"] += any(r.gain > EPS for r in rows)
                    s["fibers"] += len(rows)
                    s["positive"] += sum(classification(r) == "正分散" for r in rows)
                    s["almost_fixed"] += sum(classification(r) == "ほぼ固定" for r in rows)
        print("equal-arm exhaustive", n, dict(stats))
        if best_compressed:
            print("best compressed", best_compressed)
            _, _, a, b = best_compressed
            print_fibers("best compressed", a, b, n)
            replication("best compressed", a, b, n)


def scan_census(path):
    stats = defaultdict(Counter)
    fair = defaultdict(Counter)
    best_f = {}
    best_arm = None
    min_v = None
    for line in path.read_text().splitlines():
        n, encoded, m, degree, mult = line.split()
        n, m, degree, mult = map(int, (n, m, degree, mult))
        if n < 2:
            continue
        f = tuple(x for x in range(1 << n) if (int(encoded, 16) >> x) & 1)
        assert len(f) == m and closed(f) and max(freq(f,n)) == degree / m
        if data_support(f) != (1 << n)-1:
            continue
        s = stats[n]
        s["labeled"] += mult
        s["records"] += 1
        rows, _ = fibers(f, f, n)
        g = avg(rows, "gain")
        twin_free = separated(f, n)
        s["labeled_strict"] += mult * (g > EPS)
        s["labeled_strict_separated"] += mult * (g > EPS and twin_free)
        s["labeled_positive_fibers"] += mult * sum(classification(r) == "正分散" for r in rows)
        s["labeled_almost_fixed_fibers"] += mult * sum(classification(r) == "ほぼ固定" for r in rows)
        categories = ["all"] + (["separated"] if twin_free else [])
        if min_disagreement(f, n) >= 1/8:
            categories.append("disagreement≥1/8")
            if min(freq(f, n)) >= 1/3:
                categories.append("disagreement≥1/8 and marginals≥1/3")
        for category in categories:
            key = n, category
            candidate = (g / log2(m), g, f)
            if key not in best_f or candidate > best_f[key]:
                best_f[key] = candidate
        if twin_free:
            c1, c2 = chains(f, f, n)
            s["labeled_sep"] += mult
            s["labeled_sep_L2_gt_chain1"] += mult * (2*log2(m)-avg(rows,"two") > c1+EPS)
            s["labeled_sep_chain2_gt_chain1"] += mult * (c2 > c1+EPS)
            if c2 > c1+EPS:
                key = n, "block-chain"
                candidate = (c2-c1, c1, f)
                if key not in best_f or candidate > best_f[key]:
                    best_f[key] = candidate
        for r in rows:
            if r.gain > EPS and (min_v is None or r.variance < min_v[0]):
                min_v = (r.variance, n, f, r)
        if n < 4 or any(p != 0.5 for p in freq(f, n)):
            continue
        for tags in combinations(masks(n, 1), 2):
            tag_mask = tags[0] | tags[1]
            data = tuple(t for t in masks(n, 1) if not (t & tag_mask))
            def traces(tag):
                return tuple(sum(1 << i for i, t in enumerate(data) if t & x)
                             for x in f if (x & tag_mask) == tag)
            a, b = (traces(tag) for tag in tags)
            if len(a) < 2:
                continue
            assert len(a) == len(b) and closed(a) and closed(b)
            ar, _ = fibers(a, b, n-2)
            h_both = sum((x & tag_mask) == tag_mask for x in f)
            assert len(ar) <= h_both
            q = fair[n]
            q["labeled_tag_pairs"] += mult
            gain = avg(ar, "gain")
            q["labeled_tag_pairs_strict"] += mult * (gain > EPS)
            q["labeled_tag_pairs_h_lt_a"] += mult * (h_both < len(a))
            q["labeled_tag_pairs_h_lt_a_strict"] += mult * (h_both < len(a) and gain > EPS)
            if best_arm is None or gain > best_arm[0] + EPS:
                best_arm = (gain, n, f, tags, h_both, a, b)
    for n in sorted(stats):
        print("census full support", n, dict(stats[n]), "tagged fair", dict(fair[n]))
        for category in ("all", "separated", "disagreement≥1/8",
                         "disagreement≥1/8 and marginals≥1/3", "block-chain"):
            if (n, category) in best_f:
                normalized, gain, f = best_f[n, category]
                if category == "block-chain":
                    print(f"best {n} {category}: delta={normalized:.6f} chain1={gain:.6f} F={f}")
                else:
                    print(f"best {n} {category}: G/log|F|={normalized:.6f}"
                          f" G={gain:.6f} min_disagreement={min_disagreement(f,n):.6f} F={f}")
    print("min positive fiber variance", min_v)
    print("max fair tagged gain", best_arm)
    return best_f, best_arm, min_v


def independent_stage_control():
    # Three nonzero survival rates from the stage-2 upper model.
    s = 0.615523810821
    print("\nindependent target copies: p, H(U), L2, E[v(U)], G")
    for p in (1-s, 1-0.62606922679869, 1-0.64829807361602, 1-0.69154992561057):
        local = (p*(1-p), p*(1-p), p*p)
        q = sum(local)
        expected_upper = variance = total_gain = 0.0
        for u in range(8):
            weight = q**u.bit_count() * (1-q)**(3-u.bit_count())
            options = [((0, 1.0),) if not (u >> i & 1) else
                       tuple((j+1, prob/q) for j, prob in enumerate(local)) for i in range(3)]
            rows = {tuple(z for z, _ in row): prod(prob for _, prob in row)
                    for row in product(*options)}
            projected = {}
            for idx in [(0,), (1,), (2,), (0,1), (0,2), (1,2)]:
                c = Counter()
                for z, prob in rows.items():
                    c[tuple(z[i] for i in idx)] += prob
                projected[idx] = h(c.values())
            one = fsum(projected[idx] for idx in projected if len(idx) == 1)
            two = fsum(projected[idx] for idx in projected if len(idx) == 2) / 2
            expected_upper += weight * two
            total_gain += weight * (one-two)
            p_given = p/q
            variance += weight * u.bit_count()/3 * p_given * (1-p_given)
        output = 3*h((q, 1-q))
        lower = 6*h((p, 1-p)) - expected_upper
        assert abs(output - lower) < EPS and abs(total_gain) < EPS
        print(f"{p:.12f} {output:.6f} {lower:.6f} {variance:.6f} {abs(total_gain):.6f}")


def shared_trace(f, n, bit):
    groups = defaultdict(list)
    for x in f:
        groups[x & bit].append(x)
    results = []
    for w, arm in sorted(groups.items()):
        # The shared trace W is determined by U. Drop this fixed coordinate.
        small = tuple((x & (bit-1)) | ((x >> 1) & ~(bit-1)) for x in arm)
        rows = print_fibers(f"W={show(w)} weight={len(arm)}/{len(f)}", small, small, n-1)
        results.append((len(arm), rows))
    h_w = h(m for m, _ in results)
    gain = fsum(m * avg(rows, "gain") for m, rows in results) / len(f)
    out = h_w + fsum(m * h(r.count for r in rows) for m, rows in results) / len(f)
    print(f"shared H(W)={h_w:.6f} gain={gain:.6f} H(U)={out:.6f}")


def replication(label, a, b, n):
    rows, fixed = fibers(a, b, n, details=True)
    g, o = avg(rows, "gain"), avg(rows, "one")
    size = log2(len(a) * len(b))
    per_factor = max(g, fixed)
    print(f"\n{label}: independent repetitions (G_dense, G_factor, G_factor/C)")
    base_chain = chains(a, b, n)
    for k in (1, 2, 3, 4, 8):
        dense = (n-1) * k / (n*k-1) * g
        print(f"k={k:2} n={n*k:2} dense={dense:.6f}"
              f" factor={k*per_factor:.6f} factor/C={per_factor/size:.6f} B1={k*o:.6f}"
              f" chain2-chain1={k*(base_chain[1]-base_chain[0]):.6f}")
        if 1 < k <= 2 and n <= 4:
            aa, bb = a, b
            for j in range(1, k):
                aa, bb = product_arms(aa, j*n, a), product_arms(bb, j*n, b)
            check, check_fixed = fibers(aa, bb, k*n, details=True)
            assert abs(avg(check, "gain") - dense) < EPS
            assert abs(check_fixed - k*fixed) < EPS
            for actual, base in zip(chains(aa, bb, k*n), base_chain):
                assert abs(actual - k*base) < EPS
    print(f"chain2-chain1 per factor={base_chain[1]-base_chain[0]:.6f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--census", type=Path, default=CENSUS)
    parser.add_argument("--skip-census", action="store_true")
    args = parser.parse_args()
    cube = (0, 1, 2, 3)
    chain4 = (0, 1, 3, 7)
    print_fibers("C×K (Shearer)", cube, chain4, 3)
    print_fibers("K×K", chain4, chain4, 3)
    full4 = tuple(range(16))
    print_fibers("4 data point cube", full4, full4, 4, listing=False)
    # Add a free point on both sides, preserving distinct nonconstant data columns.
    print_fibers("K×free point, both arms", product_arms(chain4, 3, (0, 1)),
                 product_arms(chain4, 3, (0, 1)), 4, listing=False)
    print_fibers("same MAD/means: balanced layer (arm diagnostic)", (1, 2, 4), (1, 2, 4), 3)
    replication("C×K", cube, chain4, 3)
    replication("K×K", chain4, chain4, 3)
    three_chains = product_arms(product_arms(chain4, 3, chain4), 6, chain4)
    near, _ = fibers(three_chains, three_chains, 9)
    row = next(r for r in near if r.u == 3)
    print(f"K^3 fiber U={show(row.u)} G={row.gain:.6f} v={row.variance:.6f}"
          f" d={row.distance:.6f} mass={row.count}/{len(three_chains)**2} {classification(row)}")
    independent_stage_control()
    tagged_seed_search()
    if not args.skip_census:
        best, best_arm, min_v = scan_census(args.census)
        _, _, _, _, _, a, b = best_arm
        print_fibers("fair tagged winner", a, b, best_arm[1]-2)
        _, _, f = best[6, "separated"]
        print_fibers("6 point separated census winner", f, f, 6)
        shared_trace(f, 6, 1)
        replication("6 point separated census winner", f, f, 6)
        _, _, clean = best[6, "disagreement≥1/8"]
        print_fibers("6 point separated with disagreement≥1/8", clean, clean, 6, listing=False)
        replication("6 point separated with disagreement≥1/8", clean, clean, 6)
        _, _, balanced = best[6, "disagreement≥1/8 and marginals≥1/3"]
        balanced_rows = print_fibers("6 point separated with both cutoffs", balanced, balanced,
                                    6, listing=False)
        peak = max(balanced_rows, key=lambda r: r.gain)
        print("max gain fiber with both cutoffs", peak)
        replication("6 point separated with both cutoffs", balanced, balanced, 6)
        _, _, chain_winner = best[6, "block-chain"]
        print_fibers("6 point block chain winner", chain_winner, chain_winner, 6, listing=False)
        replication("6 point block chain winner", chain_winner, chain_winner, 6)
        _, n, f, r = min_v
        print(f"minimum positive variance fiber {show(r.u)} on n={n}, F={f}")


if __name__ == "__main__":
    main()
