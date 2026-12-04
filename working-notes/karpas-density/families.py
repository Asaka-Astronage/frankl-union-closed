"""Finite Boolean families and their union closures."""
import itertools, math, random
def closure(gens, empty=False):
    F = set(gens) | ({0} if empty else set()); ch = True
    while ch:
        ch = False
        for a, b in itertools.combinations(list(F), 2):
            if a | b not in F: F.add(a | b); ch = True
    return frozenset(F)
def is_union_closed(F): S = set(F); return all((a | b) in S for a in F for b in F)
def closure_rate(F): S = set(F); L = list(F); return sum((a | b) in S for a in L for b in L) / len(L) ** 2
def freqs(F, n): return [sum(1 for A in F if A >> i & 1) / len(F) for i in range(n)]
def upper_shadow_out(F, n):   # Karpas 定理1.3 の量 |∂⁺F ∖ F|（どの和閉族でも ≤ 2^{n-1}）
    S = set(F); return len({A | (1 << i) for A in F for i in range(n) if not A >> i & 1} - S)
def bits(s, letters): return sum(1 << letters.index(c) for c in s)

def pentagon():               # 五角形の辺（2点集合）が生成する非空の和の全体：5点16成員（単射版の反例）
    edges = [(1 << i) | (1 << ((i + 1) % 5)) for i in range(5)]
    return closure(edges), 5
def eight27():                # 8点27成員（唯一の最多点 h が 20/27、単射が無い）
    L = "abcdefgh"
    S = "b,fh,ach,bfh,efh,bdeg,abch,acdh,acfh,befh,abdeg,bdefg,abcdh,abcfh,acdfh,acefh,abcdeg,abdefg,abcdfh,abcefh,acdefh,bdefgh,abcdefg,abcdefh,abcdegh,abdefgh,abcdefgh".split(",")
    return frozenset(bits(s, L) for s in S), 8
def z11_343():                # Z/11 の {1,3,4,5,7,9} を x↦ax+b（a は平方剰余）で動かした55集合の和閉包＋∅、343成員
    base = [1, 3, 4, 5, 7, 9]; QR = {(x * x) % 11 for x in range(1, 11)}
    gens = {sum(1 << ((a * x + b) % 11) for x in base) for a in QR for b in range(11)}
    return closure(gens, empty=True), 11
def hard_instances():      # 上の段：本番の難例。密度 |F|/2^n も表示する（五角形16 は 1/2 で Karpas 1.2 の前提を満たすので、疎な例は 8点27・343）
    for name, f in [("五角形16（密度 1/2）", pentagon), ("8点27（密度 0.105）", eight27), ("Z/11 の343（密度 0.167）", z11_343)]:
        F, n = f(); yield name, F, n
def chase_lovett(n, k1=None, k2=None):  # ほぼ和で閉じた族（Chase–Lovett 例1.4）：|x| = k1 の層と |x| ≥ k2 の層（k1 < k2）
    psi = (3 - 5 ** 0.5) / 2
    k1 = round(psi * n + n ** (2 / 3)) if k1 is None else k1; k2 = math.ceil((1 - psi) * n) if k2 is None else k2
    if k1 >= k2: raise ValueError(f"n={n} では k1={k1} ≥ k2={k2}（漸近的な構成で、小さい n では成り立たない）")
    F = [sum(1 << i for i in c) for k in [k1] + list(range(k2, n + 1)) for c in itertools.combinations(range(n), k)]
    return frozenset(F), n
def chase_lovett_stats(n, samples=20000, seed=0):  # 大きい n の Chase–Lovett 例を列挙せずに測る：各点の頻度（厳密、二項係数）と和の閉包率（標本）
    psi = (3 - 5 ** 0.5) / 2; k1 = round(psi * n + n ** (2 / 3)); k2 = math.ceil((1 - psi) * n)
    if k1 >= k2: return None
    tot = math.comb(n, k1) + sum(math.comb(n, k) for k in range(k2, n + 1))
    inn = math.comb(n - 1, k1 - 1) + sum(math.comb(n - 1, k - 1) for k in range(k2, n + 1))
    rnd = random.Random(seed); w = [math.comb(n, k1)] + [math.comb(n, k) for k in range(k2, n + 1)]; ks = [k1] + list(range(k2, n + 1))
    def draw():
        k = rnd.choices(ks, weights=w)[0]; return set(rnd.sample(range(n), k))
    ok = 0
    for _ in range(samples):
        u = len(draw() | draw()); ok += (u == k1 or u >= k2)
    return {"n": n, "k1": k1, "k2": k2, "頻度": inn / tot, "閉包率（標本）": ok / samples}
def complement_full(n):    # 2^[n] から [n] を除いた族：ほぼ和で閉じ（A∪B=[n] のときだけ閉じない）、各点の頻度は (2^{n−1}−1)/(2^n−1) < 1/2
    return frozenset(range((1 << n) - 1)), n
def perturb(F, k, seed=0):     # 厳密な和閉性を少しだけ壊す：極小でない（和として出る）成員を k 個抜く
    rnd = random.Random(seed); S = set(F)
    unions = [C for C in F if any((a | b) == C and a != C and b != C for a in F for b in F)]
    for C in rnd.sample(unions, min(k, len(unions))): S.discard(C)
    return frozenset(S)
def gate_worlds():
    # 有限例の注意：Chase–Lovett 例1.4 は漸近的な構成で、小さい n では最大頻度が 1/2 を下回らない（n=12, 層 3 と ≥6 で閉包率 0.996・最大頻度 0.564）。
    # 小さい n の関門は「本番の難例から和の成員を少し抜いた族」で、補題が破れるか（厳密な和閉性を使っているか）を見る。
    for m in (8, 10): F, n = complement_full(m); yield f"2^[{m}]∖{{[{m}]}}（頻度 < 1/2、閉包率 ≈ 1−(3/4)^n）", F, n
    F, n = chase_lovett(12, 3, 6); yield "Chase–Lovett 型 n=12（層 3 と ≥6、頻度は 1/2 を下回らない）", F, n
    for name, F, n in hard_instances():
        for k in (1, 3):
            for sd in range(3):
                G = perturb(F, k, sd); yield f"{name} から和の成員を {k} 個抜く（seed {sd}）", G, n
