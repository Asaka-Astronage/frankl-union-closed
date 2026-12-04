"""Independently count cube edges, matchings, influence and Fourier weights."""
import sys, random, itertools
from fractions import Fraction as Q
from math import comb, log
sys.dont_write_bytecode = True

import families as kit

def walsh_direct(G, n):
    """定義どおり f^(D)=E[f chi_D] を N*f^ の整数で返す（O(N^2) でなく一座標ずつの和・差。verify.py と同型だが独立に書いた）"""
    N = 1 << n
    v = [1 if x in G else -1 for x in range(N)]
    h = 1
    while h < N:
        for s in range(0, N, 2*h):
            for x in range(s, s+h):
                a, b = v[x], v[x+h]; v[x], v[x+h] = a+b, a-b
        h *= 2
    return v

def walsh_naive(G, n):   # 小さい n の照合用、本当に定義どおり
    N = 1 << n
    return [sum((1 if x in G else -1) * (-1)**bin(x & D).count("1") for x in range(N)) for D in range(N)]

def stats(G, n, naive=False):
    G = set(G); N = 1 << n; M = len(G)
    w = walsh_naive(G, n) if naive else walsh_direct(G, n)
    W = [Q(0)]*(n+1)
    for D, c in enumerate(w): W[bin(D).count("1")] += Q(c*c, N*N)
    assert sum(W) == 1
    Ii = [Q(sum(1 for x in range(N) if (x in G) != ((x ^ (1 << i)) in G)), N) for i in range(n)]
    I = sum(Ii); assert I == sum(k*W[k] for k in range(n+1))
    T = sum((k-2)*W[k] for k in range(3, n+1))
    m = Q(2*M, N) - 1
    assert I + W[1] == 2 - 2*m*m + T                      # 式(1) 第3
    deg = [sum(1 for x in G if x >> i & 1) for i in range(n)]
    a = [Q(w[1 << i], N) for i in range(n)]
    assert a == [Q(2*(M - 2*d), N) for d in deg]   # 式(1) 第1
    S = {}                                                 # 外部上影：点 -> 親の座標の集合
    for A in G:
        for i in range(n):
            if not A >> i & 1 and (A | 1 << i) not in G: S.setdefault(A | 1 << i, set()).add(i)
    h = len(S); e = sum(len(t) for t in S.values())
    assert I + sum(a) == Q(4*e, N)                         # 式(1) 第2
    b = len({z ^ (1 << i) for z in S for i in range(n)} - set(S))
    J = [i for i in range(n) if Ii[i] > Q(1, 4)]
    Jm = sum(1 << i for i in J)
    fib = {}
    for x in range(N): fib.setdefault(x & Jm, [0, 0])[x in G] += 1
    err = Q(sum(min(c) for c in fib.values()), N)          # J だけに依存する最良の g との不一致率
    lowI = sum(Ii[i] for i in range(n) if i not in J)
    assert err <= lowI/2 <= 12*T, ("補題J 破れ", err, lowI, T)
    return dict(M=M, p=Q(M, N), h=h, e=e, b=b, I=I, W1=W[1], T=T, L=I+W[1]-2, R=I+W[1]-Q(4*e, N),
                J=len(J), err=err, qmax=Q(max(deg), M) if M else None, S=S, a=a, m=m)

def is_uc(G): return all((x | y) in G for x in G for y in G)

def matching(left, n, forbid):
    """left の各点を、1座標違いで forbid に入らない相異なる点へ。Kuhn の増加路（自前）。"""
    sys.setrecursionlimit(100000)
    mt = {}
    def try_(x, seen):
        for i in range(n):
            y = x ^ (1 << i)
            if y in forbid or y in seen: continue
            seen.add(y)
            if y not in mt or try_(mt[y], seen): mt[y] = x; return True
        return False
    return sum(try_(x, set()) for x in left)

def show(name, d):
    print(f"{name}: M={d['M']} p={d['p']} h={d['h']} e={d['e']} b={d['b']} I={d['I']} W1={d['W1']} T={d['T']} "
          f"I+W1-2={d['L']} R_e={d['R']} #J={d['J']} err={d['err']} qmax={d['qmax']}")

print("== 1. 上の段3族（別実装の検算の再現、naive Walsh との照合は五角形のみ）")
for name, F, n in kit.hard_instances():
    F = set(F); assert is_uc(F)
    d = stats(F, n); show(name, d)
    if n <= 5: assert stats(F, n, naive=True)['L'] == d['L']
    assert all(len(t) == 1 for t in d['S'].values()) and d['e'] == d['h']        # 補題A
    assert matching(list(d['S']), n, set(d['S'])) == d['h'] <= (1 << n)//2       # 補題B

print("== 2. 下の段：対角−全体集合（n=4..9 の式）、密な丸めの例、5点10成員")
for n in range(4, 10):
    G = {x for x in range((1 << n) - 1) if (x & 3) in (0, 3)}
    d = stats(G, n); N = 1 << n
    bad = sum(1 for x in G for y in G if (x | y) not in G)
    assert (d['M'], d['h'], d['e'], bad) == (N//2 - 1, N//2 + 1, N//2 + n - 2, 3**(n-1) - 2**n + 1)
    assert d['qmax'] == Q(N//4 - 1, N//2 - 1)
    if n == 8: show("対角−[8]", d); print("   影のマッチング数", matching(list(d['S']), n, set(d['S'])), "/", d['h'], " 違反順序対", bad)
up = {x for x in range(256) if x & 1 and x != 1}; assert is_uc(up); show("第1座標を含む全て−{1}", stats(up, 8))
ch = set(range(8)) | {15, 31}; assert is_uc(ch); d = stats(ch, 5); show("2^[3]∪{[4],[5]}", d)
r = sorted(sum(1 for x in ch for y in ch if x | y == z) for z in ch)
prod = 1
for v in r: prod *= v**(6*v)
HU = 2*log(10) - sum(v*log(v) for v in r)/100
phi = (5**.5 - 1)/2
print("   r(z) =", r, " 10^700>Π r^{6r}:", 10**700 > prod, " H(U)/log M =", HU/log(10), " 1/(2φ) =", 1/(2*phi),
      " (5)の右辺 =", 1 - phi*HU/log(10))

print("== 3. 補題A・B・定理1.3・式(2)・(7)：乱択の和閉族")
rng = random.Random(1); cnt = 0; dense = 0; worstL = None
for trial in range(4000):
    n = rng.randint(3, 8)
    k = rng.randint(1, 7)
    gens = [rng.randrange(1, 1 << n) for _ in range(k)]
    if rng.random() < .5:                                   # 密な族：上方集合に近いもの
        gens += [x for x in range(1, 1 << n) if x & (1 << rng.randrange(n)) and rng.random() < .9]
    G = {0} if rng.random() < .3 else set()
    for g in gens: G |= {g | x for x in G} | {g}
    G = set(G);
    if not any(G): continue
    assert is_uc(G)
    d = stats(G, n); N = 1 << n; S = d['S']; cnt += 1
    assert all(len(t) == 1 for t in S.values()) and d['e'] == d['h']
    col = {z: next(iter(t)) for z, t in S.items()}
    for z in S:
        assert z >> col[z] & 1
        for i in range(n):
            if (z ^ (1 << i)) in S: assert col[z ^ (1 << i)] == col[z] and i != col[z]
    assert d['h'] <= N//2 and d['h'] <= d['b']
    assert matching(list(S), n, set(S)) == d['h']
    assert d['R'] == sum(x*x - x for x in d['a'])
    if d['R'] >= 0: assert d['qmax'] >= Q(1, 2)             # (7)
    if d['p'] >= Q(127, 256):
        dense += 1; assert d['qmax'] >= Q(1, 2)             # 定理1.4（n≤7 では 1.2 と同じ範囲）
    if 0 < abs(d['p'] - Q(1, 2)) <= Q(1, 256): assert d['L'] > 0
print(f"   {cnt} 族で破れなし（密度≥127/256 は {dense} 族）")

print("== 4. 補題B の行列：GF(2^8) に乱数を入れて L^2=0、A 可逆、A^2=BC")
EXP = [0]*512; LOG = [0]*256; x = 1
for i in range(255):
    EXP[i] = x; LOG[x] = i; x <<= 1
    if x & 256: x ^= 0x11d
for i in range(255, 512): EXP[i] = EXP[i-255]
mul = lambda a, b: 0 if not a or not b else EXP[LOG[a] + LOG[b]]
inv = lambda a: EXP[255 - LOG[a]]
def rank(Mx):
    Mx = [r[:] for r in Mx]; rk = 0
    for c in range(len(Mx[0]) if Mx else 0):
        p = next((i for i in range(rk, len(Mx)) if Mx[i][c]), None)
        if p is None: continue
        Mx[rk], Mx[p] = Mx[p], Mx[rk]; iv = inv(Mx[rk][c])
        for i in range(len(Mx)):
            if i != rk and Mx[i][c]:
                f = mul(Mx[i][c], iv); Mx[i] = [u ^ mul(f, w) for u, w in zip(Mx[i], Mx[rk])]
        rk += 1
    return rk
ok = 0; tried = 0
for trial in range(60):
    n = rng.randint(3, 6); N = 1 << n
    G = set()
    for g in [rng.randrange(1, N) for _ in range(rng.randint(1, 6))]: G |= {g | x for x in G} | {g}
    S = sorted(stats(G, n)['S']); Sc = [x for x in range(N) if x not in set(S)]
    if not S: continue
    tried += 1
    t = [rng.randrange(1, 256) for _ in range(n)]; tot = 0
    for v in t: tot ^= v
    Lm = [[0]*N for _ in range(N)]
    for xx in range(N):
        Lm[xx][xx] = tot
        for i in range(n): Lm[xx][xx ^ (1 << i)] = t[i]
    L2 = [[0]*N for _ in range(N)]
    for i_ in range(N):
        for k_ in range(N):
            if Lm[i_][k_]:
                for j_ in range(N):
                    if Lm[k_][j_]: L2[i_][j_] ^= mul(Lm[i_][k_], Lm[k_][j_])
    assert not any(any(r_) for r_ in L2)
    A = [[Lm[a_][b_] for b_ in S] for a_ in S]; B = [[Lm[a_][b_] for b_ in Sc] for a_ in S]
    if rank(A) == len(S): ok += 1                           # 乱数代入なので稀に落ちてもよい
    assert rank(B) >= rank(A)
print(f"   L^2=0 は全 {tried} 例。A が可逆（乱数点で）: {ok} 例（落ちた例は GF(256) の乱数点が零点に当たったもの。証明は多項式として非零）")

print("== 5. 補題J：n=4 の全 65536 関数、n=5..9 の乱択（低影響の関数を混ぜる）")
for bitsf in range(1 << 16):
    G = {x for x in range(16) if bitsf >> x & 1}
    N = 16; n = 4
    w = walsh_direct(G, n)
    Ii = [sum(c*c for D, c in enumerate(w) if D >> i & 1) for i in range(n)]      # N^2 * I_i
    T = sum((bin(D).count("1") - 2)*c*c for D, c in enumerate(w) if bin(D).count("1") >= 3)
    Jm = sum(1 << i for i in range(n) if 4*Ii[i] > N*N)
    low = sum(Ii[i] for i in range(n) if not Jm >> i & 1)
    fib = {}
    for x in range(N): fib.setdefault(x & Jm, [0, 0])[x in G] += 1
    err = sum(min(c) for c in fib.values())                 # N * 不一致率
    assert 2*err*N <= low <= 24*T, (bitsf, err, low, T)
print("   n=4 全数：破れなし")
cntD = 0; minL = None
for trial in range(1500):
    n = rng.randint(5, 9); N = 1 << n
    kind = rng.randrange(4)
    j = rng.randint(1, min(4, n)); table = [rng.random() < .5 for _ in range(1 << j)]
    if kind == 0: G = {x for x in range(N) if rng.random() < .5}
    else:
        G = {x for x in range(N) if table[x & ((1 << j) - 1)]}
        for _ in range(rng.randint(0, 6 if kind < 3 else N//8)): G ^= {rng.randrange(N)}
    d = stats(G, n)                                         # stats 内で補題J を assert
    if 0 < abs(d['p'] - Q(1, 2)) <= Q(1, 256):
        cntD += 1; assert d['L'] > 0, ("補題D 破れ", n, sorted(G))
        minL = d['L'] if minL is None else min(minL, d['L'])
print(f"   乱択 1500 関数で補題J 破れなし。補題D の前件を満たした {cntD} 関数で I+W1>2（最小の余裕 {minL}）")

print("== 6. 補題D を狙った探索：平衡な少数座標関数から1〜2点ずらす（n=8,9,10）")
best = None; tested = 0
for n in (8, 9, 10):
    N = 1 << n
    for j in (1, 2, 3):
        for tb in range(1 << (1 << j)):
            if bin(tb).count("1") != (1 << j)//2: continue
            base = {x for x in range(N) if tb >> (x & ((1 << j) - 1)) & 1}
            for _ in range(6 if n < 10 else 2):
                G = set(base)
                for _ in range(rng.randint(1, N//256)): G ^= {rng.randrange(N)}
                dd = abs(Q(len(G), N) - Q(1, 2))
                if not 0 < dd <= Q(1, 256): continue
                d = stats(G, n); tested += 1; assert d['L'] > 0
                if best is None or d['L'] < best[0]: best = (d['L'], n, j, d['I'], d['T'])
print(f"   {tested} 関数で破れなし。最小の I+W1-2 = {best}")

print("== 7. 補題E：乱択の（和閉でない）族")
for trial in range(3000):
    n = rng.randint(3, 7); N = 1 << n
    G = {x for x in range(N) if rng.random() < rng.choice([.1, .3, .6, .9])}
    if rng.random() < .5:
        H = set()
        for g in list(G)[:5]: H |= {g | x for x in H} | {g}
        G = H - {rng.choice(sorted(H))} if len(H) > 2 else H
    if not G: continue
    S = {}
    for A in G:
        for i in range(n):
            if not A >> i & 1 and (A | 1 << i) not in G: S.setdefault(A | 1 << i, set()).add(i)
    rr = {}
    for x in G:
        for y in G: rr[x | y] = rr.get(x | y, 0) + 1
    S0 = {z for z in S if rr.get(z, 0) == 0}
    assert all(len(S[z]) == 1 for z in S0)
    assert matching(list(S0), n, S0) == len(S0)             # S_0 の補集合へ
    assert len(S) <= N//2 + len(S) - len(S0)
    assert 2*(sum(len(t) for t in S.values()) - len(S)) <= sum(rr.get(z, 0) for z in S)
print("   3000 族で (6) とマッチングに破れなし")

print("== 8. Wang の二水準（自前の和閉包）と Chase–Lovett の二項係数")
Y = [0x3f, 0x3f << 6]; X = [0xff << 12, 0xff << 20]
E = lambda A: sum(0b11 << (6*j + 2*v) for v in range(3) if A >> v & 1 for j in range(2))
F1 = {E(A) for A in range(1, 8)}
def subs(m):
    s = m
    while True:
        yield s
        if not s: return
        s = (s - 1) & m
P = [{X[j] | B | C for B in subs(X[1-j]) for C in subs(Y[j])} for j in range(2)]
F2 = set(F1) | P[0] | P[1]
F2 |= {a | p for a in F1 for j in range(2) for p in P[j]}
F2 |= {X[0] | X[1] | c for c in subs(Y[0] | Y[1])}          # P1∨P2（両 Y が自由）。E(A) を足しても同じ型
# 閉包の確認：標本で和を取り F2 に入るか
L2 = list(F2)
assert all((rng.choice(L2) | rng.choice(L2)) in F2 for _ in range(300000)) and is_uc(F1)
fr = [(Q(sum(1 for x in F1 if x >> i & 1), 7) + Q(sum(1 for x in F2 if x >> i & 1), len(F2)))/2 for i in range(28)]
print("   #F2 =", len(F2), " 継承座標", set(fr[:12]), " 補助座標", set(fr[12:]), " 最大<1/2:", max(fr) < Q(1, 2))
for (n, k, l) in ((200, 111, 124), (1000, 482, 619)):
    M = comb(n, k) + sum(comb(n, j) for j in range(l, n+1))
    dg = comb(n-1, k-1) + sum(comb(n-1, j-1) for j in range(l, n+1))
    bad = comb(n, k)*sum(comb(k, j)*comb(n-k, j) for j in range(1, l-k))   # |A∪B|=k+j, 1≤j<l−k
    print(f"   CL n={n}: 頻度={float(Q(dg, M)):.6f} 閉包率>999/1000: {bad*1000 < M*M}  e=(k+1)C(n,k+1)>N/2: {2*(k+1)*comb(n, k+1) > 2**n}")
print("ALL OK")
