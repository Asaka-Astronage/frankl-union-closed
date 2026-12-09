"""Independent 40-digit Decimal check of the finite model and entropy tangent."""

from decimal import Decimal as D, getcontext

getcontext().prec = 40


class _MP:
    def mpf(self, x):
        return D(x) if not isinstance(x, D) else x

    def log(self, x):
        return D(x).ln()

    def sqrt(self, x):
        return D(x).sqrt()

    def nstr(self, x, n):
        return ("%." + str(n) + "g") % float(x)

    def findroot(self, f, x0, h=D("1e-6")):
        x = D(x0)
        for _ in range(200):
            fx = f(x)
            d = (f(x + h) - f(x - h)) / (2 * h)
            if d == 0:
                break
            nx = x - fx / d
            if abs(nx - x) < D("1e-34"):
                return nx
            x = nx
            h = max(min(h, abs(fx) * 1000), D("1e-30"))
        return x


mp = _MP()
L2 = mp.log(2)


def h(x):
    x = mp.mpf(x)
    if x <= 0 or x >= 1:
        return mp.mpf(0)
    return -x * mp.log(x) - (1 - x) * mp.log(1 - x)


CW = mp.mpf(382885259) / 10**9
LAM = mp.mpf(209) / 250
TH = mp.mpf(4) / 25
T0 = mp.mpf(83) / 250

# ---------- explicit model ladder manuscript 523-542 ----------
p = mp.mpf("0.3852")
s = 1 - p
r = mp.mpf("0.803")
q = [s + j * (mp.mpf("0.68842") - s) / 23 for j in range(24)]
A = [h(x) / x for x in q]
B = [h(x * x) / x**2 for x in q]
C = [L2 / x**2 for x in q]
g = [(L2 - h(x)) / x for x in q]
d = [mp.mpf(0)] * 24
d[23] = mp.mpf(1)
for j in range(22, -1, -1):
    d[j] = (
        (q[j + 1] - q[j])
        / (q[j] * C[j] - A[j])
        * sum(d[k] * C[k] for k in range(j + 1, 24))
    )
Z = sum(d)
w = [x / Z for x in d]
cut = [
    q[i] * sum(w[k] * C[k] for k in range(i, 24))
    - sum(w[k] * A[k] for k in range(i, 24))
    for i in range(24)
]
T = max(D(0), max(cut))
G = sum(w[i] * g[i] for i in range(24))
delta = s * h(r * r) / (r * h(r)) - 1
gamma = 2 * s - 1
e = (T + delta * G) / (1 + delta)
m = (G - T) / (1 + delta)
row1 = sum(w[i] * (s * B[i] - A[i]) for i in range(24)) + gamma * e + delta * m
print(
    "model: T=%s G=%s e=%s m=%s delta=%s"
    % tuple(mp.nstr(x, 8) for x in (T, G, e, m, delta))
)
print(
    "  s*h(r)/r=%s  s*A23=%s  last mass=%s"
    % (mp.nstr(s * h(r) / r, 8), mp.nstr(s * A[23], 8), mp.nstr(w[23], 6))
)
print(
    "  row1 =",
    mp.nstr(row1, 6),
    " cut values equal? spread",
    mp.nstr(max(cut) - min(cut), 3),
)

# ---------- (a) Lemma 6.1 ----------
Bth = [h(TH * x + (1 - TH) * x * x) / x**2 for x in q]
dth = s * h(TH * r + (1 - TH) * r * r) / (r * h(r)) - 1
br1 = row1


def br2(kappa):
    return (
        sum(w[i] * (s * Bth[i] - A[i]) for i in range(24))
        + dth * m
        - (1 - 2 * s * kappa) * e
    )


tot = lambda k: LAM * br1 + (1 - LAM) * br2(k)
print(
    "(a) Lemma6.1 sum kappa=0:",
    mp.nstr(tot(0), 6),
    " kappa=1:",
    mp.nstr(tot(1), 6),
    " break-even kappa:",
    mp.nstr(mp.findroot(tot, D("0.5")), 5),
)
row2_cs = cut[0] + delta * m - e
print(
    "    bracket2(kappa=0)=%s <= row2(c=s)=%s ; dth=%s <= delta=%s"
    % (mp.nstr(br2(0), 6), mp.nstr(row2_cs, 6), mp.nstr(dth, 6), mp.nstr(delta, 6))
)
# low group: law on absence rates (1/2, 1, 0) with masses (a, s-a/2, p-a/2); J = mu mu^T + v v^T
for a in (mp.mpf("1e-3"), mp.mpf("1e-5")):
    mu = [a, s - a / 2, p - a / 2]
    rates = [mp.mpf(1) / 2, mp.mpf(1), mp.mpf(0)]
    v = [4 * a, -mu[1] / 4, mu[1] / 4 - 4 * a]
    J = [[mu[i] * mu[j] + v[i] * v[j] for j in range(3)] for i in range(3)]
    rowsum = [sum(J[i]) - mu[i] for i in range(3)]
    inp = a * L2

    def out(Jm, th):
        return sum(
            Jm[i][j] * h(th * min(rates[i], rates[j]) + (1 - th) * rates[i] * rates[j])
            for i in range(3)
            for j in range(3)
        )

    P = [[mu[i] * mu[j] for j in range(3)] for i in range(3)]
    ctrl = sum(v[i] ** 2 / mu[i] for i in range(3))
    print(
        "    low a=%s: minJ=%s, marg err=%s, J(amb,abs)=%s, ctrl=%s ; mix out/input J=%s  prod=%s (2s=%s); indep out/input=%s"
        % (
            mp.nstr(a, 2),
            mp.nstr(min(min(x) for x in J), 4),
            mp.nstr(max(abs(x) for x in rowsum), 3),
            mp.nstr(J[0][1], 3),
            mp.nstr(ctrl, 5),
            mp.nstr(out(J, TH) / inp, 5),
            mp.nstr(out(P, TH) / inp, 5),
            mp.nstr(2 * s, 5),
            mp.nstr(out(P, 0) / inp, 5),
        )
    )

# ---------- (b) Thm 4.2 on high-prefix fibres, fine cuts incl. inside atoms ----------
worst_f = None
worst_u = None
need = None
for i in range(24):
    for frac in [
        mp.mpf(k) / 20 for k in range(1, 21)
    ]:  # fraction of atom i still unread
        tailA = frac * w[i] * A[i] + sum(w[k] * A[k] for k in range(i + 1, 24))
        deficit = (CW - (1 - q[i])) * tailA
        fav = (1 - CW) * e + (p - CW) * m - deficit
        unf = (p - CW) * (e + m) - deficit
        nd = CW + (deficit - (p - CW) * m) / e
        if worst_f is None or fav < worst_f[0]:
            worst_f = (fav, q[i], frac)
        if worst_u is None or unf < worst_u[0]:
            worst_u = (unf, q[i], frac)
        if need is None or nd > need[0]:
            need = (nd, q[i], frac)
print(
    "(b) favourable min margin %s at q=%s frac=%s ; unfavourable min %s ; needed low freq max %s"
    % (
        mp.nstr(worst_f[0], 6),
        mp.nstr(worst_f[1], 6),
        mp.nstr(worst_f[2], 3),
        mp.nstr(worst_u[0], 6),
        mp.nstr(need[0], 5),
    )
)
# paper chain: deficit - (p-cw)m <= (1-cw)(cut_c + delta m) pointwise per atom
ok = all(
    (CW - (1 - q[i])) * sum(w[k] * A[k] for k in range(i, 24)) - (p - CW) * m
    <= (1 - CW) * (cut[i] + delta * m)
    for i in range(24)
)
print("    chain via row2 holds at all atom cuts:", ok)

# ---------- pointwise lemma: max_{q in [0,1]} q h(q) vs (1-cw) log 2 ----------
f = lambda x: x * h(x)
fp = lambda x: h(x) + x * mp.log((1 - x) / x)
qs = mp.findroot(fp, D("0.7"))
# f concave on [1/2,1): f'' = 2 log((1-x)/x) - 1/(1-x) < 0; on (0,1/2] f <= x log2 <= log2/2.
# tangent bound with interval arithmetic at q0 = rational near qs:
Q0 = D("0.7035")
H0 = -Q0 * Q0.ln() - (1 - Q0) * (1 - Q0).ln()
F0 = Q0 * H0
FP0 = H0 + Q0 * ((1 - Q0) / Q0).ln()
eps = D("1e-36")  # generous allowance for the 1/2-ulp roundings at 40 digits
ub = F0 + abs(FP0) * D("0.5") + eps
rhs_lo = (1 - D("0.382885259")) * D(2).ln() - eps
print(
    "pointwise: argmax=%s max=%s ; (1-cw)log2=%s ; tangent upper bound of max on [1/2,1]: %s ; rhs lower: %s ; ub<rhs: %s"
    % (
        mp.nstr(qs, 8),
        mp.nstr(f(qs), 10),
        mp.nstr((1 - CW) * L2, 10),
        mp.nstr(ub, 12),
        mp.nstr(rhs_lo, 12),
        ub < rhs_lo,
    )
)
print(
    "   1 - max/log2 =",
    mp.nstr(1 - f(qs) / L2, 9),
    " Moffat 1-h(1/sqrt2)/sqrt2 =",
    mp.nstr(1 - h(1 / mp.sqrt(2)) / mp.sqrt(2) / L2, 9),
)

# ---------- p0 (Chen-Zhang v1 1611-1617), in nats (ratio-invariant) ----------
F = lambda x: (
    LAM * h(2 * x - x * x) + (1 - LAM) * h(TH * x + (1 - TH) * (2 * x - x * x)) - h(x)
)
print("p0 =", mp.nstr(mp.findroot(F, D("0.3843")), 12))

# ---------- (c) Thm 5.3, T = high group, bits, fine grid in time ----------
cum = [mp.mpf(0)]
for x in w:
    cum.append(cum[-1] + x)
hk = [s * A[i] / L2 for i in range(24)]
qk = [(s / q[i]) * max(D(0), 1 - q[i] - T0) * h(q[i]) / L2 for i in range(24)]
Bbits = s * (e + m) / L2
worst = None
worst0 = None
for i in range(24):
    for frac in [mp.mpf(k) / 50 for k in range(0, 50)]:
        u = cum[i] + frac * w[i]
        tail = (1 - frac) * w[i] * hk[i] + sum(w[k] * hk[k] for k in range(i + 1, 24))
        rhs = ((CW - T0) * tail - (1 - CW) * Bbits) / (1 - u)
        rhs0 = (CW - T0) * tail / (1 - u)
        mg = qk[i] - rhs
        mg0 = qk[i] - rhs0
        if worst is None or mg < worst[0]:
            worst = (mg, u)
        if worst0 is None or mg0 < worst0[0]:
            worst0 = (mg0, u)
print(
    "(c) Thm5.3 min margin %s bits at u=%s ; with B=0: %s at u=%s ; B=%s bits"
    % (
        mp.nstr(worst[0], 5),
        mp.nstr(worst[1], 4),
        mp.nstr(worst0[0], 5),
        mp.nstr(worst0[1], 4),
        mp.nstr(Bbits, 5),
    )
)
print(
    "    middle input bits = %s (> delta_CZ=0.3 -> middles violate (10) for T=high)"
    % mp.nstr(s * h(r) / r / L2, 5)
)
