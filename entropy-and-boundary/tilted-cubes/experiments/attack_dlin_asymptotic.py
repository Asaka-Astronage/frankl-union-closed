#!/usr/bin/env python3

import math
import numpy as np
from scipy.optimize import minimize

def h2(p):
    if p <= 0.0 or p >= 1.0: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

H34 = h2(0.75)
DELTA0 = 1.0 - H34

def max_ent_two_block(alpha, beta, rho=0.5):

    b_over_a = (1.0 - h2(beta)) / h2(rho) if h2(rho) > 1e-12 else 0.0
    # Marginals of F:
    pA = (0.5 + alpha * beta) / (1.0 + alpha)
    pB = (alpha * rho) / (1.0 + alpha)
    pmax = max(pA, pB)
    rA = 2.0 * pA - pA * pA
    rB = 2.0 * pB - pB * pB

    # 1. Exact H(X v Y) / a:
    #   - both in A (prob 1/(1+alpha)^2): h2(3/4)
    #   - one in A, one in B (prob 2*alpha/(1+alpha)^2):
    #       first a bits: Bern(1/2) v Bern(beta) = Bern((1+beta)/2) -> h2((1+beta)/2)
    #       last b bits:  0 v Bern(rho) = Bern(rho) -> b_over_a * h2(rho) = 1 - h2(beta)
    #   - both in B (prob alpha^2/(1+alpha)^2):
    #       first a bits: h2(2*beta - beta^2)
    #       last b bits:  b_over_a * h2(2*rho - rho^2)
    w_AA = 1.0 / ((1.0 + alpha) ** 2)
    w_AB = 2.0 * alpha / ((1.0 + alpha) ** 2)
    w_BB = (alpha * alpha) / ((1.0 + alpha) ** 2)
    R_or = (w_AA * H34
            + w_AB * (h2(0.5 * (1.0 + beta)) + b_over_a * h2(rho))
            + w_BB * (h2(2*beta - beta*beta) + b_over_a * h2(2*rho - rho*rho)))
    d_or = 1.0 - R_or

    # 2. Exact D_lin / a = 1 - max H(nu)/a over (w, gA, gAp) where:
    #   nu puts weight w on A, (1-w) on B
    #   gB = rB / (1 - w) must be in [rho, 1] -> so 1 - w in [rB, rB / rho] (and <= 1)
    #   w * gA + (1 - w) * gAp = rA, with gA in [0, 1], gAp in [beta, 1]
    #   H(nu)/a = w * h2(gA) + (1 - w) * (h2(gAp) + b_over_a * h2(gB))
    best_H = -1.0
    # Scan w and gAp finely
    w_min = max(0.0, 1.0 - rB / rho) if rho > 0 else 0.0
    w_max = min(1.0, 1.0 - rB)
    if w_max < w_min - 1e-12:
        best_H = 0.0
    else:
        for iw in range(101):
            w = w_min + (w_max - w_min) * iw / 100.0
            gB = rB / (1.0 - w) if (1.0 - w) > 1e-12 else rho
            if gB < rho - 1e-9 or gB > 1.0 + 1e-9:
                continue
            gB = min(1.0, max(rho, gB))
            # Given w, maximize w*h2(gA) + (1-w)*h2(gAp) s.t. w*gA + (1-w)*gAp = rA, gAp in [beta, 1], gA in [0, 1]
            if w < 1e-12:
                gAp = rA
                if gAp >= beta - 1e-9 and gAp <= 1.0 + 1e-9:
                    val = h2(min(1.0, max(beta, gAp))) + b_over_a * h2(gB)
                    if val > best_H: best_H = val
            else:
                # Try gAp in [beta, 1]
                lo = max(beta, (rA - w) / (1.0 - w)) if (1.0 - w) > 1e-12 else beta
                hi = min(1.0, rA / (1.0 - w)) if (1.0 - w) > 1e-12 else 1.0
                if hi >= lo - 1e-9:
                    # Concave in gAp! Optimal unconstrained is gA = gAp = rA
                    cands = [lo, hi]
                    if lo <= rA <= hi:
                        cands.append(rA)
                    for ig in range(21):
                        cands.append(lo + (hi - lo) * ig / 20.0)
                    for gAp in cands:
                        gA = (rA - (1.0 - w) * gAp) / w
                        if -1e-9 <= gA <= 1.0 + 1e-9:
                            gA = min(1.0, max(0.0, gA))
                            val = w * h2(gA) + (1.0 - w) * (h2(gAp) + b_over_a * h2(gB))
                            if val > best_H: best_H = val

    d_lin = 1.0 - best_H
    bnd = 4.0 * DELTA0 * ((1.0 - pmax) ** 2)
    return d_or, d_lin, bnd, pmax

def main():
    print(f"Target 4 * delta0 = {4 * DELTA0:.8f}\n")
    worst_or = (1e9, None)
    worst_lin = (1e9, None)
    for ir in [50, 55, 60, 70, 80, 90]:
        rho = ir / 100.0
        for ib in range(52, 100, 2):
            beta = ib / 100.0
            for alpha in [0.02, 0.05, 0.1, 0.2, 0.35, 0.5, 0.75, 1.0, 1.5, 2.0, 3.0, 5.0]:
                d_or, d_lin, bnd, pmax = max_ent_two_block(alpha, beta, rho)
                c_or = d_or / ((1.0 - pmax) ** 2)
                c_lin = d_lin / ((1.0 - pmax) ** 2)
                if c_or < worst_or[0]:
                    worst_or = (c_or, (alpha, beta, rho, pmax, d_or, bnd))
                if c_lin < worst_lin[0]:
                    worst_lin = (c_lin, (alpha, beta, rho, pmax, d_lin, bnd))
    print(f"Worst C_eff for D_KL(XvY || Unif): {worst_or[0]:.8f} (vs {4*DELTA0:.8f})")
    print(f"  params (alpha, beta, rho, pmax, d_or, bnd) = {worst_or[1]}")
    print(f"\nWorst C_eff for D_lin(F):          {worst_lin[0]:.8f} (vs {4*DELTA0:.8f})")
    print(f"  params (alpha, beta, rho, pmax, d_lin, bnd) = {worst_lin[1]}")

if __name__ == "__main__":
    main()
