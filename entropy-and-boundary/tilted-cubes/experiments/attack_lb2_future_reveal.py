import math
import numpy as np

def h2(p):
    if p <= 1e-15 or p >= 1.0 - 1e-15: return 0.0
    return -p * math.log2(p) - (1.0 - p) * math.log2(1.0 - p)

def test_bit1_future_reveal(c1=0.6476):

    print("=== TEST 1: NUMERICAL BIT-1 FUTURE-REVEAL TEST (G0 REVEALS {Z_X, Z_Y} COMPLETELY!) ===")
    c0 = 1.0 - c1
    for p0 in [0.400, 0.4017, 0.402, 0.403, 0.4035]:
        q = 1.0 - p0
        min_dirG0 = (1e9, None)
        min_lb2 = (1e9, None)
        # Scan 2-point mixtures (x1, x2) with E[x] = q
        for x1 in np.linspace(0.0, q - 1e-4, 60):
            for x2 in np.linspace(q + 1e-4, 1.0, 60):
                w2 = (q - x1) / (x2 - x1); w1 = 1.0 - w2
                ws = [w1, w2]; xs = [x1, x2]
                # G0_1 = 0 has prob q^2 (independent of mixture!).
                p_g0_0 = q * q
                # Given unordered pair {a, b} of modes (and G0_1 = 1):
                #   Total prob of (mode pair {a,b}, G0_1 = 1):
                #   For a == b: prob w_a^2 * (1 - x_a^2).
                #     Conditional on G0_1 = 1 and {a,a}, Pr(X_1 = 0) = x_a*(1-x_a)/(1-x_a^2) = x_a/(1+x_a).
                #     So Pr(G1_1 = 0 | {a,a}, G0_1=1) = (x_a / (1 + x_a))^2.
                #   For a < b: prob 2*w_a*w_b * (1 - x_a*x_b).
                #     Conditional on G0_1 = 1 and {a,b}, (X_1=0) happens when (X_1=0, Y_1=1) with either (a,b) or (b,a):
                #     Total prob of (X_1=0, Y_1=1) + (X_1=1, Y_1=0) is:
                #       w_a*w_b*[x_a*(1-x_b) + x_b*(1-x_a)] for X_1=0! (Divide by 2*w_a*w_b*(1-x_a*x_b)!)

                p_g1_0_given_g0_1_mass = 0.0 # Pr(G0_1 = 1, G1_1 = 0)
                H_G1_given_G0 = 0.0
                for a in (0, 1):
                    for b in (0, 1):
                        pab = ws[a] * ws[b]
                        xa, xb = xs[a], xs[b]
                        w_ab = 1.0 - xa * xb
                        if w_ab <= 1e-15: continue
                        r0 = (xa * (1.0 - xb) + xb * (1.0 - xa)) / (2.0 * w_ab)
                        p_g1_0_given_g0_1_mass += pab * w_ab * (r0 * r0)
                        H_G1_given_G0 += pab * w_ab * h2(r0 * r0)
                p_g1_0 = p_g0_0 + p_g1_0_given_g0_1_mass
                HG0_1 = h2(p_g0_0)
                HG1_1 = h2(p_g1_0)
                HX_1 = h2(q)

                HG0_given_G1 = p_g1_0 * h2(p_g0_0 / p_g1_0)

                val_dirG0 = (c0 * HG0_1 + c1 * HG1_1 - HX_1) / HX_1
                val_lb2 = (HG0_1 - c1 * HG0_given_G1 + c1 * H_G1_given_G0 - HX_1) / HX_1
                if val_dirG0 < min_dirG0[0]:
                    min_dirG0 = (val_dirG0, (round(x1, 3), round(x2, 3), round(w2, 3)))
                if val_lb2 < min_lb2[0]:
                    min_lb2 = (val_lb2, (round(x1, 3), round(x2, 3), round(w2, 3)))
        print(f"  p0={p0:.4f} | bit1 lb_dir_G0 min={min_dirG0[0]:+.6f} at {min_dirG0[1]} | bit1 lb_2 min={min_lb2[0]:+.6f} at {min_lb2[1]}")

def test_block_tag_asymptotic(c1=0.6476):

    print("\n=== TEST 2: ADVERSARIAL POSTERIOR r = Pr(X_1=0 | G0) IN [0, 1/2] WITH E[r] = q/(1+q) ===")
    c0 = 1.0 - c1
    for p0 in [0.400, 0.4017, 0.402, 0.403, 0.4035]:
        q = 1.0 - p0
        g = q * q
        w = 1.0 - g
        r_mean = q / (1.0 + q)

        # (Actually even extreme 2-point {0, 0.5} maximizes E[r^2] and minimizes E[h(r^2)] simultaneously!)
        min_dirG0 = (1e9, None)
        min_lb2 = (1e9, None)
        for r1 in np.linspace(0.0, r_mean, 80):
            for r2 in np.linspace(r_mean, 0.5, 80):
                if r2 - r1 < 1e-12:
                    p2 = 0.0; p1 = 1.0
                else:
                    p2 = (r_mean - r1) / (r2 - r1); p1 = 1.0 - p2
                Er2 = p1 * r1 * r1 + p2 * r2 * r2
                Eh_r2 = p1 * h2(r1 * r1) + p2 * h2(r2 * r2)
                p_g1_0 = g + w * Er2
                HG0_1 = h2(g)
                HG1_1 = h2(p_g1_0)
                HX_1 = h2(q)
                HG0_g1 = p_g1_0 * h2(g / p_g1_0)
                v_dir = (c0 * HG0_1 + c1 * HG1_1 - HX_1) / HX_1
                v_lb2 = (HG0_1 - c1 * HG0_g1 + c1 * w * Eh_r2 - HX_1) / HX_1
                if v_dir < min_dirG0[0]: min_dirG0 = (v_dir, (round(r1, 4), round(r2, 4)))
                if v_lb2 < min_lb2[0]: min_lb2 = (v_lb2, (round(r1, 4), round(r2, 4)))
        print(f"  p0={p0:.4f} | ADV-POSTERIOR lb_dir_G0={min_dirG0[0]:+.6f} at {min_dirG0[1]} | lb_2={min_lb2[0]:+.6f} at {min_lb2[1]}")

if __name__ == "__main__":
    test_bit1_future_reveal()
    test_block_tag_asymptotic()
