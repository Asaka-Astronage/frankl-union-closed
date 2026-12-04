"""UC_t の紙の主張の機械検査。(a) n=4 の全ての族で UC_3 ⇒ P2（|∂⁺G∖G| ≤ 8）、UC_2 ⇒ P1。(b) 例 G=2^[m]∪{C}（|C|=t）が UC_t・全頻度 < 1/2・t≥3 で P2。"""
from fractions import Fraction as Fr
def is_uct(S, t): return all((A | B) in S for A in S for B in S if bin(A ^ B).count("1") <= t)
def cover_stats(S, n):
    N = 1 << n; mx = 0; u = 0
    for A in range(N):
        if A in S: continue
        c = sum(1 for i in range(n) if A >> i & 1 and (A & ~(1 << i)) in S); mx = max(mx, c); u += c > 0
    return mx, u
n = 4; N = 16; cnt = {2: 0, 3: 0}; bad2 = bad3 = 0; p2fail_uc2 = 0
for mask in range(1, 1 << N):
    S = {A for A in range(N) if mask >> A & 1}
    if not is_uct(S, 2): continue
    cnt[2] += 1; mx, u = cover_stats(S, n); bad2 += mx > 1; p2fail_uc2 += u > N // 2
    if is_uct(S, 3): cnt[3] += 1; bad3 += u > N // 2
print(f"n=4：UC_2 の族 {cnt[2]} 個、P1 が破れる数 {bad2}、P2 が破れる数 {p2fail_uc2}；UC_3 の族 {cnt[3]} 個、P2 が破れる数 {bad3}")
S = {0, 1, 6}; print("n=3 の {∅,{1},{2,3}}：UC_2", is_uct(S, 2), "被覆の最大と |∂⁺G∖G|", cover_stats(S, 3), "（P2 の上限 4）")
for t in (2, 3, 4, 5):
    for m in (1, 2, 3, 4):
        nn = m + t
        if nn > 9: continue
        C = ((1 << t) - 1) << m; S = set(range(1 << m)) | {C}
        fr = max(Fr(sum(1 for A in S if A >> i & 1), len(S)) for i in range(nn)); mx, u = cover_stats(S, nn)
        print(f"t={t}, m={m}, n={nn}: UC_t {is_uct(S, t)}、UC_(t+1) {is_uct(S, t+1)}、最大頻度 {fr}、密度 {Fr(len(S), 1 << nn)}、最大被覆 {mx}、|∂⁺G∖G|={u} ≤ 2^(n−1)={1 << (nn-1)}: {u <= 1 << (nn-1)}")
