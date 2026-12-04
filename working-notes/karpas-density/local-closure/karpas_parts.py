"""Frankl (i)：Karpas 2017 の定理1.2・1.3・1.4 の証明の部品を、密度を下げながら測る。
族 G（和閉族）⊂2^[n]、F=補集合、f=−1 on F。全て整数か有理数（Fraction）で計算する。"""
import sys, itertools, random
from fractions import Fraction as Fr
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import families as fk

def walsh(v):            # 整数の Walsh–Hadamard 変換（正規化なし）
    v = list(v); h = 1; N = len(v)
    while h < N:
        for i in range(0, N, 2 * h):
            for j in range(i, i + h):
                a, b = v[j], v[j + h]; v[j], v[j + h] = a + b, a - b
        h *= 2
    return v
def stats(G, n):
    S = set(G); N = 1 << n; g = Fr(len(S), N); mu = 1 - g
    fvec = [1 if x in S else -1 for x in range(N)]
    hat = walsh(fvec)                           # hat[T] = 2^n f^(T)
    W = [Fr(0)] * (n + 1)
    for T in range(N): W[bin(T).count("1")] += Fr(hat[T] * hat[T], N * N)
    # 辺の数え上げ
    eplus = 0   # x∉G, x∖i∈G の辺（Karpas の I⁺ ×2^{n−1}）
    eminus = 0  # x∈G, x∖i∉G の辺
    usets = 0   # G の下の隣を持つ x∉G の数 = |∂⁺G∖G|
    maxcov = 0
    for x in range(N):
        low = [x & ~(1 << i) for i in range(n) if x >> i & 1]
        if x in S: eminus += sum(1 for y in low if y not in S)
        else:
            c = sum(1 for y in low if y in S); eplus += c; usets += (c > 0); maxcov = max(maxcov, c)
    half = N // 2
    Ip, Im, U = Fr(eplus, half), Fr(eminus, half), Fr(usets, half)
    I = Ip + Im
    assert I == sum(k * W[k] for k in range(n + 1))
    fr = [Fr(sum(1 for A in S if A >> i & 1), len(S)) for i in range(n)]
    sumf1 = sum(Fr(hat[1 << i], N) for i in range(n))
    assert sumf1 == Ip - Im
    T = sum((k - 2) * W[k] for k in range(3, n + 1))
    return dict(n=n, size=len(S), g=g, mu=mu, Ip=Ip, Im=Im, U=U, maxcov=maxcov, W0=W[0], W1=W[1], W2=W[2], T=T,
                sumf1=sumf1, pmax=max(fr), pmin=min(fr), pavg=sum(fr) / n, uc=fk.is_union_closed(S))
def checks(s):
    """Karpas の部品を補題として判定。True=成立。"""
    d = Fr(1, 2) - s["g"]            # δ（密度 1/2 からの不足。負なら密度 ≥ 1/2）
    return {
      "P1 補題2.8（非成員が覆う成員 ≤1）": s["maxcov"] <= 1,
      "式(4) I⁺ ≤ 2μ": s["Ip"] <= 2 * s["mu"],
      "P2 定理1.3（|∂⁺G∖G| ≤ 2^{n−1}）": s["U"] <= 1,
      "系2.3(k=2) I ≥ 2−W¹−2W⁰": s["Ip"] + s["Im"] >= 2 - s["W1"] - 2 * s["W0"],
      "閉じる段 I⁺ ≤ 1−W⁰": s["Ip"] <= 1 - s["W0"],
      "平均の形 Σf̂(i) ≤ W¹": s["sumf1"] <= s["W1"],
      "Frankl（p_max ≥ 1/2）": s["pmax"] >= Fr(1, 2),
    }
def fmt(x): return f"{float(x):.4f}"
def row(name, G, n):
    s = stats(G, n); c = checks(s)
    need = max(Fr(0), min(2 * s["mu"], Fr(1)) - (1 - s["W0"]))     # 定理1.2 の型の証明が閉じるのに足りない量（密度だけの関数）
    print(f"| {name} | {n} | {s['size']} | {fmt(s['g'])} | {'○' if s['uc'] else '×'} | {fmt(s['pmax'])} | {fmt(s['pavg'])} | {s['maxcov']} | {fmt(s['Ip'])} | {fmt(s['Im'])} | {fmt(s['U'])} | {fmt(1-s['W0'])} | {fmt(s['W1'])} | {fmt(s['W2'])} | {fmt(s['T'])} | {fmt(need)} | "
          + " | ".join('○' if v else '×' for v in c.values()) + " |")
    return s, c
HEAD = "| 族 | n | 成員 | 密度 g | 和閉 | p_max | 平均頻度 | 最大被覆 | I⁺ | I⁻ | U=|∂⁺G∖G|/2^{n−1} | 1−W⁰ | W¹ | W² | T=Σ_{k≥3}(k−2)W^k | 不足 | P1 | (4) | P2 | 系2.3 | 閉じる段 | 平均の形 | Frankl |"
def subcube(n, k): return frozenset(x for x in range(1 << n) if x & ((1 << k) - 1) == 0), n      # 先頭 k 点を含まない集合全部：密度 2^{-k}
def cube_plus_top(n, m): return frozenset(list(range(1 << m)) + [(1 << n) - 1]), n                # 2^[m] ∪ {[n]}
def upset_family(n, gens): return frozenset(x for x in range(1 << n) if any(x & a == a for a in gens)), n
def random_uc(n, k, seed, p=0.5):
    rnd = random.Random(seed); gens = set()
    while len(gens) < k:
        gens.add(sum(1 << i for i in range(n) if rnd.random() < p))
    return fk.closure(gens, empty=True), n
if __name__ == "__main__":
    print("## A. 公開例の難例と関門の世界"); print(HEAD); print("|" + "---|" * 23)
    for name, F, n in fk.hard_instances(): row(name, F, n)
    for name, F, n in fk.gate_worlds(): row(name, F, n)
    print("\n## B. 密度の梯子（自作の和閉族）"); print(HEAD); print("|" + "---|" * 23)
    n = 10
    for k in range(0, 7): row(f"部分立方体 {{x: x_1..x_{k}=0}}", *subcube(n, k))
    for m in (9, 8, 6, 4): row(f"2^[{m}]∪{{[10]}}", *cube_plus_top(n, m))
    res = []
    for k in (2, 3, 4, 6, 8, 12, 16, 24, 40):
        for p in (0.3, 0.5, 0.7):
            for sd in range(4):
                G, _ = random_uc(n, k, sd * 100 + k, p)
                s = stats(G, n); c = checks(s); res.append((s, c, k, p))
    res.sort(key=lambda t: -t[0]["g"])
    for s, c, k, p in res[::6]:
        row(f"乱択の和閉包（生成元 {k}、p={p}）", fk.closure([0]), 1) if False else None
    # 密度の帯ごとの集計
    print("\n## C. 乱択の和閉包 108 族（n=10）の密度の帯ごとの集計（成立した族の割合）")
    bands = [(Fr(1, 2), Fr(2)), (Fr(1, 4), Fr(1, 2)), (Fr(1, 16), Fr(1, 4)), (Fr(1, 64), Fr(1, 16)), (Fr(0), Fr(1, 64))]
    keys = list(res[0][1].keys())
    print("| 密度の帯 | 族の数 | " + " | ".join(keys) + " | U の最大 | I⁺/(1−W⁰) の中央値 | T の中央値 |"); print("|" + "---|" * (len(keys) + 5))
    for lo, hi in bands:
        sub = [(s, c) for s, c, k, p in res if lo <= s["g"] < hi]
        if not sub: continue
        med = lambda L: sorted(L)[len(L) // 2]
        print(f"| [{float(lo):.4f},{float(hi):.4f}) | {len(sub)} | " + " | ".join(f"{sum(c[k] for s, c in sub)}/{len(sub)}" for k in keys)
              + f" | {fmt(max(s['U'] for s, c in sub))} | {fmt(med([s['Ip'] / (1 - s['W0']) for s, c in sub]))} | {fmt(med([s['T'] for s, c in sub]))} |")
