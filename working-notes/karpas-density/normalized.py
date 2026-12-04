"""Per-member normalizations, L4 tests and the signed Fourier identity."""
import sys, math, itertools
from fractions import Fraction as Fr

import families as K

def stats(F, n):
    S = set(F); N = len(S)
    size = sum(bin(a).count("1") for a in S)
    e = sum(1 for a in S for i in range(n) if not a >> i & 1 and (a | 1 << i) in S)
    Eplus_edge = sum(1 for a in S for i in range(n) if not a >> i & 1 and (a | 1 << i) not in S)
    Eminus = sum(1 for a in S for i in range(n) if a >> i & 1 and (a ^ 1 << i) not in S)
    cover = {}
    for a in S:
        for i in range(n):
            b = a | 1 << i
            if b != a and b not in S: cover[b] = cover.get(b, 0) + 1
    shadow = len(cover); multi = sum(c - 1 for c in cover.values())   # multi = Remark 3.1 の性質（非成員は成員を高々1つ覆う）の破れの総量
    cnt = [sum(1 for a in S if a >> i & 1) for i in range(n)]
    tau = [Fr(N - 2 * c, N) for c in cnt]
    return dict(N=N, n=n, size=size, e=e, Eplus_edge=Eplus_edge, Eminus=Eminus, shadow=shadow, multi=multi, tau=tau)

def val(r, s, N):   # r + s*log2(N) の浮動小数値
    return float(r) + float(s) * math.log2(N)
def sign_exact(r, s, N):
    """r + s*log2 N の符号（r,s は有理数）。まず浮動小数、0 に近いときだけ整数の冪の比較（厳密）。戻り値 (符号, '数値' or '厳密')"""
    v = val(r, s, N)
    if abs(v) > 1e-7: return (1 if v > 0 else -1), "数値"
    r, s = Fr(r), Fr(s); L = r.denominator * s.denominator // math.gcd(r.denominator, s.denominator)
    R, Sg = int(r * L), int(s * L)           # 符号(R + Sg*log2 N)
    if Sg == 0: return (R > 0) - (R < 0), "厳密"
    if N == 1: return (R > 0) - (R < 0), "厳密"
    if abs(Sg) > 200000: return 0, "未判定（冪が大きすぎる）"
    # R + Sg log2 N > 0  <=>  N^Sg > 2^(-R)   (Sg>0)   /   N^(-Sg) < 2^R (Sg<0)
    if Sg > 0:
        if R >= 0: return 1, "厳密"
        a, b = N ** Sg, 1 << (-R); return (a > b) - (a < b), "厳密"
    else:
        if R <= 0: return -1, "厳密"
        a, b = N ** (-Sg), 1 << R; return (b > a) - (b < a), "厳密"

def skeleton(F, n):
    st = stats(F, n); N = st["N"]
    m = Fr(st["size"], N); ub = Fr(st["e"], N); tau = st["tau"]
    st1, st2, stp = sum(tau), sum(t * t for t in tau), sum(t * (1 - t) for t in tau)
    lg = math.log2(N)
    out = dict(st)
    out.update(m=float(m), ubar=float(ub), codim=n - lg, D_iso=lg - 2 * float(ub), D_up=float(m + ub) - lg,
               sum_tau=float(st1), sum_tau2=float(st2), sum_tau_1mtau=float(stp), min_tau=float(min(tau)))
    # S1e（辺の形）：m + ubar - log2 N >= 0
    out["S1e"] = sign_exact(m + ub, -1, N)
    # S1s（影の形）：|∂+G∖G| <= N (n - log2 N)   <=>  n - shadow/N - log2 N >= 0
    out["S1s"] = sign_exact(n - Fr(st["shadow"], N), -1, N)
    # Karpas 1.3（影の形、厳密な整数）と辺の形
    out["K13_shadow"] = st["shadow"] <= 2 ** (n - 1); out["K13_edge"] = st["Eplus_edge"] <= 2 ** (n - 1)
    # L4：D_iso >= codim - sum tau^2   <=>  2 log2 N - 2ubar - n + sum tau^2 >= 0
    out["L4"] = sign_exact(-2 * ub - n + st2, 2, N)
    out["L4_gap"] = (n - lg) - float(st2) - (lg - 2 * float(ub))     # = 2 D_up + sum tau(1-tau)（正なら L4 は偽）
    out["kappa_star"] = (lg - 2 * float(ub) + float(st2)) / (n - lg) if n - lg > 1e-12 else float("inf")
    # 真の Poincare+水準1（全ての族で成り立つ定理）：n - 2ubar >= 4(1-mu) - 2 mu sum tau^2   （有理数、厳密）
    mu = Fr(N, 2 ** n); out["Poincare_true"] = (n - 2 * ub >= 4 * (1 - mu) - 2 * mu * st2)
    out["Poincare_slack"] = float(n - 2 * ub - 4 * (1 - mu) + 2 * mu * st2)
    return out

def wht(v):
    v = list(v); h = 1
    while h < len(v):
        for i in range(0, len(v), 2 * h):
            for j in range(i, i + h):
                x, y = v[j], v[j + h]; v[j], v[j + h] = x + y, x - y
        h *= 2
    return v
def star_identity(F, n):
    """恒等式(★)：sum a_i(1-a_i) + sum_{k>=3}(k-2)W^k + 2(1-I^+) = 2 W^0 を有理数で検算。f=+1（成員）, -1（非成員）。"""
    S = set(F); M = 1 << n
    fh = wht([1 if x in S else -1 for x in range(M)])
    W = [Fr(0)] * (n + 1)
    for x in range(M): W[bin(x).count("1")] += Fr(fh[x] * fh[x], M * M)
    a = [Fr(fh[1 << i], M) for i in range(n)]
    Eplus = sum(1 for b in S for i in range(n) if not b >> i & 1 and (b | 1 << i) not in S)
    Iplus = Fr(Eplus, M // 2)
    T1 = sum(x * (1 - x) for x in a); T2 = sum((k - 2) * W[k] for k in range(3, n + 1)); T3 = 2 * (1 - Iplus)
    return dict(ok=(T1 + T2 + T3 == 2 * W[0]), T1=float(T1), T2=float(T2), T3=float(T3), rhs=float(2 * W[0]),
                t=float(-Fr(fh[0], M)), W1=float(W[1]), W2=float(W[2]), Iplus=float(Iplus), amax=float(max(a)), amin=float(min(a)))

def show(name, F, n, star=True):
    o = skeleton(F, n)
    print(f"\n== {name}  N={o['N']} n={n} 和閉={K.is_union_closed(F) if o['N'] <= 3000 else '?'}")
    print(f"   m={o['m']:.4f} ubar={o['ubar']:.4f} codim={o['codim']:.4f} D_iso={o['D_iso']:.4f} D_up={o['D_up']:.4f}"
          f"  Στ={o['sum_tau']:.4f} Στ²={o['sum_tau2']:.4f} Στ(1-τ)={o['sum_tau_1mtau']:.4f} minτ={o['min_tau']:.4f}")
    print(f"   恒等式 Στ = codim - D_iso - 2D_up : {o['codim'] - o['D_iso'] - 2 * o['D_up']:.6f}")
    print(f"   Karpas1.3 影 {o['shadow']} <= {2 ** (n - 1)}: {o['K13_shadow']}   辺 {o['Eplus_edge']}: {o['K13_edge']}   Remark3.1 の破れ（重複被覆）={o['multi']}")
    print(f"   S1e（m+ubar>=log2N）符号 {o['S1e']}   S1s（影<=N·codim）符号 {o['S1s']}")
    print(f"   L4（D_iso>=codim-Στ²）符号 {o['L4']}  不足 codim-Στ²-D_iso = {o['L4_gap']:.4f}  κ*={(o['kappa_star']):.4f}")
    print(f"   真の Poincaré+水準1（定理）: {o['Poincare_true']}  余裕 {o['Poincare_slack']:.4f}")
    if star and n <= 13:
        s = star_identity(F, n)
        print(f"   (★) 厳密に成立={s['ok']}  Σa(1-a)={s['T1']:.5f} 高水準={s['T2']:.5f} 2(1-I+)={s['T3']:.5f} = 2W0={s['rhs']:.5f}"
              f"  t={s['t']:.4f} W1={s['W1']:.5f} W2={s['W2']:.5f} I+={s['Iplus']:.4f} a∈[{s['amin']:.4f},{s['amax']:.4f}]")
    return o

def cl_two_layer(n):   # Chase–Lovett 例1.4 を列挙せずに（二項係数で厳密に）m, ubar, D_up を出す
    psi = (3 - 5 ** 0.5) / 2; k1 = round(psi * n + n ** (2 / 3)); k2 = math.ceil((1 - psi) * n)
    if k1 + 1 >= k2: return None
    lay = [k1] + list(range(k2, n + 1)); C = math.comb
    N = sum(C(n, k) for k in lay); size = sum(k * C(n, k) for k in lay)
    e = sum(C(n, k) * (n - k) for k in range(k2, n))        # 上の層の内側の辺（下の層は孤立）
    m, ub, lg = size / N, e / N, math.log2(N)
    shadow = C(n, k1 + 1) + (C(n, k2 - 1) if k2 - 1 > k1 + 1 else 0)  # 非成員で成員を覆うもの：k1+1 層と k2-1 層…k2-1 層は成員を覆わない（下が非成員）
    shadow = C(n, k1 + 1)
    return dict(n=n, k1=k1, k2=k2, log2N=lg, m=m, ubar=ub, D_up=m + ub - lg, D_iso=lg - 2 * ub, codim=n - lg,
                S1s_ok=shadow <= N * (n - lg), 重複被覆_成員あたり=C(n, k1 + 1) * k1 / N, p=size / N / n)

if __name__ == "__main__":
    print("######## 上の段：本番の難例")
    for name, F, n in K.hard_instances(): show(name, F, n)
    print("\n######## 対照：立方体・Karpas の等号例")
    show("2^[4] を [6] に置く", frozenset(range(16)), 6)
    show("χ_{12} 型（1,2 を両方含むか両方含まない）n=6", frozenset(x for x in range(64) if (x & 3) in (0, 3)), 6)
    show("{∅,[5]}", frozenset([0, 31]), 5)
    show("鎖 n=8", frozenset((1 << j) - 1 for j in range(9)), 8)
    print("\n######## 下の段：関門の世界")
    for name, F, n in K.gate_worlds(): show(name, F, n)
    print("\n######## Chase–Lovett 例1.4（二項係数）")
    for n in (60, 100, 200, 400): print(cl_two_layer(n))
