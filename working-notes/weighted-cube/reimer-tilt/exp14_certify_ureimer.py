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

c_UR = 0.5 / math.log(2.0)
phi = (1.0 + math.sqrt(5.0)) / 2.0
inv_phi = 1.0 / phi
psi = 1.0 - inv_phi

# Compute analytical constants at beta = 0
Rprime_invphi = math.log(inv_phi) / ((1.0 - inv_phi)**2) - math.log(1.0 + inv_phi) / (inv_phi**2)
q_ind_prime0 = -1.0 / Rprime_invphi
h_invphi = h(inv_phi)
q_UR_prime0 = (h_invphi / (2.0 * psi * math.log(2.0))) * q_ind_prime0
c_UR_slope = q_UR_prime0 - q_ind_prime0

print("=== Exact analytical derivatives at beta = 0 ===")
print(f"  1/phi         = {inv_phi:.10f}")
print(f"  psi = 1-1/phi = {psi:.10f}")
print(f"  h(1/phi)      = {h_invphi:.10f}")
print(f"  R'(1/phi)     = {Rprime_invphi:.10f}")
print(f"  q_ind'(0)     = {q_ind_prime0:.10f}")
print(f"  q_UR'(0)      = {q_UR_prime0:.10f}")
print(f"  c_UR (gain)   = {c_UR_slope:.10f}")
print(f"  ratio         = {q_UR_prime0 / q_ind_prime0:.10f}")

# Check exact equation W(m0, m0; beta, lam=beta*m0) = 0:
#   h(m0^2) - (1 - beta*m0/(2 ln 2)) * h(m0) = 0
#   <=> (h(m0) - h(m0^2)) / (m0 * h(m0)) = beta / (2 ln 2)
# WAIT A SECOND!! LOOK AT THAT EQUATION!!
# At m = m0, q = m0, lam = beta * m0:
#   beta*m0*(1-m0) - lam*(1-m0) = 0!!
#   So W(m0, m0; beta, beta*m0) = h(m0^2) - (1 - beta*m0*c_UR)*h(m0) = 0
#   <=>  S(m0) := (2 ln 2) * (h(m0) - h(m0^2)) / (m0 * h(m0)) = beta!!
# CHECK IF W(m, q; beta, beta*m0) >= 0 FOR ALL m >= m0, q in [m, 1] when S(m0) = beta!!

def S_func(m):
    return (2.0 * math.log(2.0)) * (h(m) - h(m*m)) / (m * h(m))

print("\n=== Checking closed-form equation S(m0) = beta (with lam = beta*m0) ===")
print(f"{'beta':>8s} | {'m0(S=b)':>9s} {'q0=1-m0':>9s} | {'min W(m>=m0,q>=m)':>18s} | {'arg (m,q)':>18s} | {'(q0-qi)/b':>10s}")
for beta in [1e-4, 1e-3, 5e-3, 1e-2, 2e-2, 5e-2, 0.1, 0.15, 0.2, 0.25, 0.3, 0.4, 0.5]:
    # S(1/2) = 2 ln 2 * (h(1/2) - h(1/4)) / (0.5 * ln 2) = 4*(h(1/2) - h(1/4)) = log(27/16) = R(1/2)!!
    # WHOA!! S(1/2) = R(1/2) = log(27/16) AND S(1/phi) = 0 = R(1/phi)!!
    m0 = brentq(lambda m: S_func(m) - beta, 0.5, inv_phi)
    lam = beta * m0
    # Check min of W(m, q; beta, lam) on m in [m0, 1), q in [m, 1]
    # Note at m=m0, q=m0: W = 0; at m=m0, q=1: W = 0!
    ms = np.concatenate([np.linspace(m0, min(0.7, m0 + 0.05), 300), np.linspace(min(0.7, m0 + 0.05), 0.9999, 200)])[:, None]
    us = np.linspace(0.0, 1.0, 500)[None, :]
    qs = ms + us * (1.0 - ms)
    ratio = ms / qs
    W = (ratio**2) * h_vec(qs**2) - (1.0 - lam * c_UR) * ratio * h_vec(qs) + beta * (1.0 - ms) * (ms - m0)
    idx = np.unravel_index(np.argmin(W), W.shape)
    qi = q_ind(beta)
    print(f"{beta:8.5f} | {m0:9.6f} {1-m0:9.6f} | {float(W[idx]):+18.6e} | ({float(ms[idx[0],0]):.5f},{float(qs[idx]):.5f}) | {(1-m0-qi)/beta:10.6f}")

# Check derivative d/dq W(m0, q; beta, beta*m0) at q = m0!!
# W(m0, q) = (m0/q)^2 h(q^2) - lam_S (m0/q) h(q), where lam_S = 1 - beta*m0/(2 ln 2) = h(m0^2)/h(m0)!
# Notice:
#   W(m0, q) = m0 * [ m0 * h(q^2)/q^2 - (h(m0^2)/h(m0)) * h(q)/q ]!!
#   Derivative wrt q:
#     d/dq [ m0*h(q^2)/q^2 - lam_S*h(q)/q ] = (1/q^3) * [ 2*m0*log(1-q^2) - lam_S*q*log(1-q) ]
#     = (-log(1-q^2)/q^3) * [ lam_S * F(q) - 2*m0 ]!!
#   AT q = m0: sign is lam_S * F(m0) - 2*m0 = (h(m0^2)/h(m0)) * F(m0) - 2*m0!
#   Let's check for which m0 in [0.5, 1/phi] we have (h(m0^2)/h(m0)) * F(m0) >= 2*m0!
print("\n=== Sign of d/dq W(m0, q) at q = m0: lam_S * F(m0) - 2*m0 ===")
for m0 in [0.50, 0.52, 0.54, 0.56, 0.58, 0.60, 0.61, 0.615, inv_phi]:
    lam_S = h(m0*m0) / h(m0)
    Fm0 = m0 * math.log(1.0 - m0) / math.log(1.0 - m0*m0)
    print(f"  m0={m0:.5f} (beta=S(m0)={S_func(m0):.5f}): lam_S*F(m0) - 2*m0 = {lam_S*Fm0 - 2*m0:+.6e}")
