import math
import numpy as np
from scipy.optimize import brentq, minimize_scalar

def h(x):
    if x <= 0.0 or x >= 1.0:
        return 0.0
    return -x * math.log(x) - (1.0 - x) * math.log(1.0 - x)

def h_vec(x):
    x = np.asarray(x, dtype=float)
    out = np.zeros_like(x)
    m = (x > 0.0) & (x < 1.0)
    xm = x[m]
    out[m] = -xm * np.log(xm) - (1.0 - xm) * np.log(1.0 - xm)
    return out

def R(m):
    return (h(m) - h(m*m)) / (m * (1.0 - m))

def q_ind(beta):
    if beta == 0.0:
        return (3.0 - math.sqrt(5.0)) / 2.0
    m = brentq(lambda x: R(x) - beta, 1e-12, (math.sqrt(5.0)-1.0)/2.0)
    return 1.0 - m

# 1. Inspect WHERE the minimum of W(m, q; beta, lam) occurs for U-Reimer at beta = 0.001, 0.01, 0.1!
c_UR = 0.5 / math.log(2.0)
phi = (1.0 + math.sqrt(5.0)) / 2.0
inv_phi = 1.0 / phi
psi = 1.0 - inv_phi

print("=== 1. Exact binding point of KL-ind + lam * U-Reimer as beta -> 0 ===")
for beta in [1e-4, 1e-3, 1e-2, 0.1, 0.2, 0.3, 0.4]:
    # Binary search m0 with VERY fine grid and optimal lam in [0, beta*m0]
    def best_min_and_arg(m0):
        ms = np.concatenate([np.linspace(m0, min(0.7, m0 + 0.05), 150), np.linspace(min(0.7, m0 + 0.05), 0.9999, 100)])[:, None]
        us = np.linspace(0.0, 1.0, 300)[None, :]
        qs = ms + us * (1.0 - ms)
        ratio = ms / qs
        hq2 = (ratio**2) * h_vec(qs**2)
        hq = ratio * h_vec(qs)
        kl = beta * ms * (1.0 - ms)
        om = 1.0 - ms
        best_v = -1e9
        best_info = None
        for frac in np.linspace(0.0, 1.0, 101):
            lam = frac * beta * m0
            W = hq2 - (1.0 - lam * c_UR) * hq + kl - lam * om
            idx = np.unravel_index(np.argmin(W), W.shape)
            v = float(W[idx])
            if v > best_v:
                best_v = v
                best_info = (frac, float(ms[idx[0], 0]), float(qs[idx]))
        return best_v, best_info

    m_ind = 1.0 - q_ind(beta)
    lo, hi = m_ind - 0.1 * beta - 0.01, m_ind
    lo = max(0.5, lo)
    for _ in range(30):
        mid = 0.5 * (lo + hi)
        v, _ = best_min_and_arg(mid)
        if v > 0:
            hi = mid
        else:
            lo = mid
    v, info = best_min_and_arg(hi)
    q_ur = 1.0 - hi
    qi = q_ind(beta)
    print(f"  beta={beta:7.4f}: q_UR={q_ur:.7f}, (q_UR-q_ind)/b={(q_ur-qi)/beta:.6f}, lam/(b*m0)={info[0]:.3f}, worst (m,q)=({info[1]:.5f},{info[2]:.5f})")

# Analytical check of WHY frac < 1 at beta -> 0!!
# Look at m = 1/phi, q = 1/phi vs q = 1:
# At m = m0, q = m0:
#   W(m0, m0) = h(m0^2) - (1 - lam*c_UR)*h(m0) + beta*m0*(1-m0) - lam*(1-m0)
# At m = 1/phi, q -> 1 (Wait: at m = 1/phi, q = 1 - eps):
#   By Boppana: h(q^2)/q^2 - (1/phi)*h(q)/q? No: (m/q)^2 h(q^2) - (1 - lam*c_UR)*(m/q)*h(q)
#   Let's check d/dq W(m, q) at q = 1 (or near q = 1)!
#   As q -> 1, h(q) ~ (1-q)*log(1/(1-q)), h(q^2) ~ 2(1-q)*log(1/(1-q))!
#   So near q = 1:
#     (m/q)^2 h(q^2) - (1 - lam*c_UR)*(m/q)*h(q) ~ m*(2m - 1 + lam*c_UR)*(1-q)*log(1/(1-q))!
#   Since m >= 1/2, 2m - 1 + lam*c_UR > 0, so W approaches W(m, 1) from ABOVE as q -> 1!
#   WAIT: THEN WHY wasn't frac = 1.0 optimal?! Check what worst (m, q) was printed above!

# 2. Check Weighted Reimer + shared-threshold threshold-sharing coupling combined at m0 = 0.5!
print("\n=== 2. Weighted Reimer + shared-threshold threshold-sharing coupling at m0 = 0.5 ===")
# Wait: the shared-threshold method’s linearized inequality is: E[h(Q)] <= (A/kappa)*(1-m), which is ALGEBRAICALLY identical to Reimer
# with c_Fab < c_WR = p/h(p)! So linearizing shared-threshold doesn't help on top of Weighted Reimer!
# What about the shared-threshold method’s NON-linearized Lemma 1: E[-lam_F(Q)] <= 0 (NO linearization!)?
# Let's check on 2-point distributions {0, q} AND general 3-point distributions!
def fable_neg_lam_scalar(x, beta):
    c = 1.0 / (1.0 + math.exp(beta))
    gc = h(c) - beta * c
    if x <= c:
        return (h(x) - beta * x) - gc
    rxx = c + ((x - c)**2) / (1.0 - c)
    return (h(rxx) - beta * rxx) - (h(x) - beta * x)

for beta in [0.425, 0.420, 0.410, 0.400, 0.390, 0.380]:
    p = math.exp(beta) / (1.0 + math.exp(beta))
    c_WR = p / h(p)
    # Test mixture: (KL-ind) + lam * (W-Reimer) + mu * (shared-threshold Lemma 1) on {0, q} with m = 0.5
    # At {0, q} (mass m/q at q, 1-m/q at 0):
    #   KL-ind: (m/q)^2 h(q^2) - (m/q) h(q) + beta*m*(1-m)
    #   W-Reimer: c_WR*(m/q)*h(q) - (1-m)
    #   shared-threshold L1: (1-m/q)*(-g(c)) + (m/q)*(-lam_F(q))
    c = 1.0 / (1.0 + math.exp(beta))
    gc = h(c) - beta * c
    qs = np.linspace(0.5, 1.0, 501)
    m = 0.5
    ind_v = np.array([(m/q)**2 * h(q*q) - (m/q)*h(q) + beta*m*(1-m) for q in qs])
    wr_v = np.array([c_WR * (m/q) * h(q) - (1.0 - m) for q in qs])
    fab_v = np.array([(1.0 - m/q)*(-gc) + (m/q)*fable_neg_lam_scalar(q, beta) for q in qs])
    # Maximize min_q (ind_v + lam*wr_v + mu*fab_v) over lam >= 0, mu >= 0!
    # At q=1: ind_v[-1] = beta/4, wr_v[-1] = -0.5, fab_v[-1] = -0.5*gc.
    # So 0.5*lam + 0.5*gc*mu <= beta/4 => lam + gc*mu <= beta/2.
    best = -1e9
    best_lm = None
    for s_tot in np.linspace(0.0, beta / 2.0, 41):
        for t_split in np.linspace(0.0, 1.0, 41):
            lam = t_split * s_tot
            mu = (1.0 - t_split) * s_tot / gc
            val = float(np.min(ind_v + lam * wr_v + mu * fab_v))
            if val > best:
                best = val
                best_lm = (lam, mu)
    print(f"  beta={beta:.3f} (t={math.exp(-beta):.5f}): best min over {{0,q}} = {best:+.6e} at (lam={best_lm[0]:.4f}, mu={best_lm[1]:.4f})")

# 3. Check EXACT universal CondIID upper bound curve q_wall(beta) for ALL beta >= 0 (including beta = 0!)
print("\n=== 3. Universal CondIID upper bound curve q_wall(beta) from nu_eps = eps*d_0 + (1-eps)*d_{m/(1-eps)} ===")
def g(r, beta):
    return h(r) - beta * r
def max_g_on(lo, hi, beta):
    c = 1.0 / (1.0 + math.exp(beta))
    if lo <= c <= hi:
        return g(c, beta)
    return max(g(lo, beta), g(hi, beta))
def min_ub_m(m, beta):
    eps_grid = np.linspace(0.0, 1.0 - m, 1001)
    best = 1e9
    for e in eps_grid:
        q = m / (1.0 - e) if e < 1.0 - m else 1.0
        if q > 1.0: q = 1.0
        # max over k >= 2
        val_k = max(((1.0 - e)**k) * max_g_on(max(0.0, 1.0 - k*(1.0 - q)), q, beta) - (1.0 - e)*g(q, beta) for k in [2, 3, 4, 5])
        if val_k < best:
            best = val_k
    return best

for beta in [0.0, 0.05, 0.1, 0.2, 0.3, 0.4, 0.425509, 0.46322, 0.5]:
    m_wall = brentq(lambda m: min_ub_m(m, beta), 0.1, 0.99)
    print(f"  beta={beta:8.5f} (t={math.exp(-beta):.5f}): q_ind={q_ind(beta):.6f}, q_wall(all k>=2 CondIID) <= {1.0 - m_wall:.6f}")
