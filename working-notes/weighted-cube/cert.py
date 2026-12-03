#!/usr/bin/env python3
"""
厳密な有理数区間演算による証明書（浮動小数点は不使用）。the accompanying proof の定理 T(t) 用。

パラメータ（すべて有理数）: t (= e^{-beta0}), kap, A, w, m1, 格子の細かさ。
  beta0 = log(1/t),  c = t/(1+t),  g(x) = h(x) - beta0*x,  g(c) = log(1+t)
  r(x) = c + (x-c)^2/(1-c)
  lamS = 1 - w*kap/(1-w)

証明する不等式:
 (a1) x in [0,c]:        P1(x) = (1-kap) h(x) - beta0 x - g(c) + A(1-x) >= 0
 (a2) x in [c, 1-d1]:    P2(x) = h(r(x)) - beta0 r(x) - (1+kap) h(x) + beta0 x + A(1-x) >= 0
 (a3) 尾 x in [1-d1,1):  定数の不等式 (s1-1-kap)(log(1/d1)+1) - 2 log 2 - 4 d1 > 0,  s1 = 2 - d1/(1-c)
 (b)  m in [1/2,m1], q in [m,1]:
        W(m,q) = (1-w)[ m^2 h(q^2)/q^2 - lamS m h(q)/q + beta0 m(1-m) ] - w A (1-m) > 0
 (c)  定数: m1*1.618 >= lamS,  (1-w) beta0 /2 > w A   （m>=m1 は Boppana で手で示す）
"""
from fractions import Fraction as Fr
import sys, time

PREC = 80
ONE = 1 << PREC
def dn(x): return Fr((x.numerator * ONE) // x.denominator, ONE)
def up(x): return Fr(-((-x.numerator * ONE) // x.denominator), ONE)

def _atanh_series(z, K):
    s = Fr(0); zz = z * z; p = z
    for k in range(K):
        s += p / (2 * k + 1)
        p = dn(p * zz) if p >= 0 else -dn(-p * zz)   # |p| を切り捨て（下で剰余に加える）
    # 切り捨て誤差: 各項 <= 2^-PREC, K 項で K*2^-PREC。尾: 2|z|^(2K+1)/((2K+1)(1-z^2))
    az = abs(z)
    tail = 2 * az ** (2 * K + 1) / ((2 * K + 1) * (1 - zz)) if az > 0 else Fr(0)
    err = 2 * Fr(K * K, ONE) + tail
    s *= 2
    return s - err, s + err

_L2 = _atanh_series(Fr(1, 3), 60)
LOG2 = (dn(_L2[0]), up(_L2[1]))
_logcache = {}
def log_enc(x):
    """lo <= log(x) <= hi （x は正の有理数）"""
    assert x > 0
    if x in _logcache: return _logcache[x]
    k = 0; y = x
    while y > Fr(4, 3): y /= 2; k += 1
    while y < Fr(2, 3): y *= 2; k -= 1
    z = (y - 1) / (y + 1)
    zl = dn(z) if z >= 0 else -up(-z)
    zh = up(z) if z >= 0 else -dn(-z)
    lo = _atanh_series(zl, 30)[0]; hi = _atanh_series(zh, 30)[1]
    if k >= 0: lo += k * LOG2[0]; hi += k * LOG2[1]
    else: lo += k * LOG2[1]; hi += k * LOG2[0]
    res = (dn(lo), up(hi)); _logcache[x] = res
    return res

def h_pt(x):
    """点 x in [0,1] での h(x) の包み (lo,hi)"""
    if x == 0 or x == 1: return (Fr(0), Fr(0))
    a = log_enc(x); b = log_enc(1 - x)
    # h = -x log x - (1-x) log(1-x), log<0
    lo = -x * a[1] - (1 - x) * b[1]
    hi = -x * a[0] - (1 - x) * b[0]
    return (dn(lo), up(hi))

def h_rng(a, b):
    """区間 [a,b] 上の h の包み（単峰性を使う）"""
    half = Fr(1, 2)
    if b <= half: return (h_pt(a)[0], h_pt(b)[1])
    if a >= half: return (h_pt(b)[0], h_pt(a)[1])
    return (min(h_pt(a)[0], h_pt(b)[0]), LOG2[1])

def run(t, kap, A, w, m1, N1, N2, Nm, Nq, d1=Fr(1, 32), verbose=True):
    t0 = time.time()
    ok = True
    c = t / (1 + t)
    b0 = log_enc(1 / t)            # beta0 の包み
    gc = log_enc(1 + t)            # g(c) = log(1+t) の包み
    # g(c) = h(c) - beta0 c の検算（恒等式。包みが交わることだけ見る）
    hc = h_pt(c); chk = (hc[0] - b0[1] * c, hc[1] - b0[0] * c)
    assert chk[0] <= gc[1] and gc[0] <= chk[1]
    lamS = 1 - w * kap / (1 - w)
    assert 0 < lamS < 1 and 0 < kap < 1 and 0 < w < 1 and A > 0 and Fr(1,2) < m1 < 1
    print(f"t={t} beta0 in [{float(b0[0]):.12f},{float(b0[1]):.12f}] c={c} kap={kap} A={A} w={w} lamS={lamS} (~{float(lamS):.6f}) m1={m1}")
    # (a1)
    worst = None
    for i in range(N1):
        xl = c * i / N1; xh = c * (i + 1) / N1
        v = (1 - kap) * h_pt(xl)[0] - b0[1] * xh - gc[1] + A * (1 - xh)
        if worst is None or v < worst: worst = v
        if v <= 0: ok = False; print("  (a1) FAIL at", float(xl), float(v)); break
    print(f"(a1) x in [0,c]: {N1} boxes, worst lower bound {float(worst):.3e}  {'OK' if worst>0 else 'FAIL'}")
    # (a2)
    worst = None; xend = 1 - d1
    for i in range(N2):
        xl = c + (xend - c) * i / N2; xh = c + (xend - c) * (i + 1) / N2
        rl = c + (xl - c) ** 2 / (1 - c); rh = c + (xh - c) ** 2 / (1 - c)
        v = h_rng(rl, rh)[0] - b0[1] * rh - (1 + kap) * h_rng(xl, xh)[1] + b0[0] * xl + A * (1 - xh)
        if worst is None or v < worst: worst = v
        if v <= 0: ok = False; print("  (a2) FAIL at", float(xl), float(v)); break
    print(f"(a2) x in [c,1-d1]: {N2} boxes, worst lower bound {float(worst):.3e}  {'OK' if worst>0 else 'FAIL'}")
    # (a3)
    s1 = 2 - d1 / (1 - c)
    v = (s1 - 1 - kap) * (log_enc(1 / d1)[0] + 1) - 2 * LOG2[1] - 4 * d1
    ok &= (v > 0) and (s1 - 1 - kap > 0) and (2 * d1 <= Fr(1, 2))
    print(f"(a3) tail constant: {float(v):.4f} {'OK' if v>0 else 'FAIL'}")
    # (c)
    v1 = m1 * Fr(1618, 1000) - lamS
    v2 = (1 - w) * b0[0] / 2 - w * A
    ok &= (v1 >= 0) and (v2 > 0)
    print(f"(c) m1*1.618-lamS = {float(v1):.5f}, (1-w)beta0/2 - wA = {float(v2):.5f} {'OK' if (v1>=0 and v2>0) else 'FAIL'}")
    # (b)
    half = Fr(1, 2)
    # q の格子: q_j = 1/2 + (1/2) j/Nq, j=0..Nq。H1(q)=h(q)/q, H2(q)=h(q^2)/q^2 は減少
    qs = [half + half * j / Nq for j in range(Nq + 1)]
    H1hi = []; H2lo = []
    for q in qs:
        H1hi.append(up(h_pt(q)[1] / q)); H2lo.append(dn(h_pt(q * q)[0] / (q * q)))
    worst = None; nbox = 0; fail = False
    for i in range(Nm):
        ml = half + (m1 - half) * i / Nm; mh = half + (m1 - half) * (i + 1) / Nm
        const = (1 - w) * b0[0] * mh * (1 - mh) - w * A * (1 - ml)
        j0 = int((ml - half) * 2 * Nq)       # ml を含むセルの添字（q>=m なので j>=j0 のセルだけ要る）
        for j in range(j0, Nq):
            v = (1 - w) * (ml * ml * H2lo[j + 1] - lamS * mh * H1hi[j]) + const
            nbox += 1
            if worst is None or v < worst: worst = v; warg = (float(ml), float(qs[j]))
            if v <= 0: fail = True; print("  (b) FAIL at m,q=", float(ml), float(qs[j]), float(v)); break
        if fail: break
    ok &= not fail
    print(f"(b) m in [1/2,m1], q in [m,1]: {nbox} boxes, worst lower bound {float(worst):.3e} at {warg}  {'OK' if not fail else 'FAIL'}")
    print(("ALL CERTIFIED" if ok else "NOT CERTIFIED") + f"  ({time.time()-t0:.1f}s)\n", flush=True)
    return ok

if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "35"
    if which == "35":
        run(Fr(3, 5), Fr(2, 5), Fr(497, 1000), Fr(31, 100), Fr(33, 64), 256, 4096, 16, 2048)
    elif which == "813":
        run(Fr(8, 13), Fr(2, 5), Fr(501, 1000), Fr(31, 100), Fr(33, 64), 256, 16384, 64, 8192)
    else:
        a = [Fr(s) for s in sys.argv[1:6]]
        run(a[0], a[1], a[2], a[3], a[4], *[int(s) for s in sys.argv[6:10]])
