"""S1（Karpas 予想6.1 の滑らかな形）：和閉族 G ⊆ 2^[n] で  |∂+G∖G| <= N (n - log2 N)   <=>  N^N <= 2^(nN - E+)   <=>  m + ubar >= log2 N。
 (a) n<=5 の全ての和閉族（空族を除く）を全数、整数だけで判定。等号の族も数える。
 (b) n=6..10 の乱択（生成元をランダムに取り閉包）と、D_up を小さくする山登り。
 (c) Karpas 予想6.1 の原文の形（|G| <= 2^(n-k-1) なら E+ <= (k+1) 2^(n-k-1)）も同じ族で判定。
 すべて整数の比較（厳密）。"""
import sys, random, math, itertools
def eplus(S, n): return sum(1 for a in S for i in range(n) if not a >> i & 1 and (a | 1 << i) not in S)
def s1_ok(S, n):       # 戻り値: 1 (狭義), 0 (等号), -1 (破れ)
    N = len(S); E = eplus(S, n); ex = n * N - E
    if ex < 0: return -1
    a, b = N ** N, 1 << ex
    return (b > a) - (b < a)
def conj61_ok(S, n):
    N = len(S); E = eplus(S, n)
    for k in range(0, n):
        if N <= 2 ** (n - k - 1) and E > (k + 1) * 2 ** (n - k - 1): return False
    return True
def add(Fm, s, M):     # 和閉族（ビット集合 Fm：部分集合 x が成員なら bit x）に s を足した閉包
    new = Fm | 1 << s
    for x in range(M):
        if Fm >> x & 1: new |= 1 << (x | s)
    return new
def all_uc(n):
    M = 1 << n; seen = {0}; stack = [0]
    while stack:
        Fm = stack.pop()
        for s in range(M):
            if not Fm >> s & 1:
                G = add(Fm, s, M)
                if G not in seen: seen.add(G); stack.append(G)
    return seen
def members(Fm, M): return [x for x in range(M) if Fm >> x & 1]
def closure(gens):
    F = set(gens); ch = True
    while ch:
        ch = False
        for a in list(F):
            for b in list(F):
                if a | b not in F: F.add(a | b); ch = True
    return F
def dup(S, n):
    N = len(S); size = sum(bin(a).count("1") for a in S); e = sum(1 for a in S for i in range(n) if not a >> i & 1 and (a | 1 << i) in S)
    return (size + e) / N - math.log2(N)
if __name__ == "__main__":
    for n in range(1, 6):
        fams = all_uc(n); M = 1 << n; bad = eq = tot = bad61 = 0; eqex = []
        for Fm in fams:
            if Fm == 0: continue
            S = set(members(Fm, M)); tot += 1; r = s1_ok(S, n)
            if r < 0: bad += 1; print("  S1 の破れ", n, sorted(S))
            if r == 0:
                eq += 1
                if len(eqex) < 400: eqex.append(sorted(S))
            if not conj61_ok(S, n): bad61 += 1
        # 等号の族の分類：区間 [A, A∪T]（立方体の平行移動）かどうか
        def is_interval(S):
            lo = min(S, key=lambda x: bin(x).count("1")); hi = max(S, key=lambda x: bin(x).count("1"))
            return lo & hi == lo and len(S) == 1 << bin(hi ^ lo).count("1") and all(x & lo == lo and x | hi == hi for x in S)
        nonint = [S for S in eqex if not is_interval(S)]
        print(f"n={n}: 和閉族 {tot} 個、S1 の破れ {bad}、等号 {eq}（うち区間でないもの {len(nonint)}）、予想6.1（原文の形）の破れ {bad61}")
        if nonint: print("   区間でない等号の例:", nonint[:6])
    rnd = random.Random(1)
    for n in range(6, 11):
        bad = 0; best = (9e9, None); T = 4000 if n <= 8 else 1200
        for _ in range(T):
            g = rnd.randint(1, 2 * n); gens = {rnd.randrange(1 << n) for _ in range(g)}
            if rnd.random() < 0.5: gens = {x | rnd.randrange(1 << n) & rnd.randrange(1 << n) for x in gens}
            S = closure(gens)
            if s1_ok(S, n) < 0 or not conj61_ok(S, n): bad += 1; print("  破れ", n, sorted(S))
            d = dup(S, n)
            if d < best[0] and len(S) & (len(S) - 1): best = (d, sorted(S))
        print(f"n={n}: 乱択 {T} 族、破れ {bad}、2冪でない族での最小 D_up = {best[0]:.4f}（N={len(best[1])}）")
    # 山登り：D_up を最小化（生成元の入れ替え）
    for n in (6, 7, 8):
        best = None
        for rep in range(30):
            gens = {rnd.randrange(1 << n) for _ in range(rnd.randint(2, n))}; S = closure(gens); cur = dup(S, n)
            for it in range(300):
                g2 = set(gens)
                if rnd.random() < 0.5 and len(g2) > 1: g2.discard(rnd.choice(sorted(g2)))
                else: g2.add(rnd.randrange(1 << n))
                S2 = closure(g2); d2 = dup(S2, n)
                if d2 <= cur + 1e-12:
                    gens, S, cur = g2, S2, d2
                    if s1_ok(S, n) < 0: print("  山登りで破れ", n, sorted(S))
            if best is None or cur < best[0]: best = (cur, sorted(S))
        print(f"n={n}: 山登りの最小 D_up = {best[0]:.6f}  N={len(best[1])}  S1判定={s1_ok(set(best[1]), n)}")
