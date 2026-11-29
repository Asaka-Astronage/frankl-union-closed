# Independent re-check of the two-point trace criterion (written from PROOF.md, not from the author's script).
import numpy as np, sys, math
from fractions import Fraction as Fr

def lhs(n, M, b_is_a, d, u):  # all numpy float64 arrays (or scalars)
    s = M - n + 4.0; a = M/2.0 - n + 4.0
    b = a - (0.0 if b_is_a else 1.0)
    k0 = s - a - b + d; k1 = b - d; k2 = a - d; k3 = d
    p = a/s; z = u/p; th = 1 - z
    ux = z*a/s; uy = z*b/s; B = th + z*k0/s
    X = ux*(1-ux); Y = uy*(1-uy); H = B*(1-B)
    val = (H-th)*np.log(k0) + (X-H)*np.log(k1) + (Y-H)*np.log(k2) + (H-X-Y)*np.log(k3)
    return val, (k0,k1,k2,k3)

def run(nlo, nhi, Mlo, Mhi, ufun, half_ns=()):
    total = 0; worst = (9e9,None); bad = 0; badorder = 0
    for n in range(nlo, nhi+1):
        for M in range(Mlo(n), Mhi(n)+1):
            if M % 2: continue
            s = M-n+4; a = M//2-n+4
            num, den = ufun(n, M)          # threshold u = num/den for the certificate
            cn, cd = (1,2) if n in half_ns else (num,den)  # conditional-frequency threshold
            for bi, b in ((True,a),(False,a-1)):
                d = np.arange(1, b, dtype=np.int64)
                k0 = s-a-b+d
                strict = cd*(b-d) >= cn*(s-a) if n in half_ns else cd*(b-d) > cn*(s-a)
                ok = (k0 > 0) & strict
                d = d[ok]
                if d.size == 0: continue
                v, ks = lhs(float(n), float(M), bi, d.astype(float), num/den)
                total += d.size
                badorder += int(((ks[1] < ks[3]) | (ks[2] < ks[3])).sum())
                bad += int((v <= 0).sum())
                i = int(v.argmin())
                if v[i] < worst[0]:
                    worst = (float(v[i]), (n, M, tuple(int(x[i]) for x in ks)))
    return total, bad, badorder, worst

mode = sys.argv[1]
if mode == "11":
    t = run(26, 61, lambda n: 10*n-12, lambda n: 11*n, lambda n,M: (9,20))
    print("coef 11:", t, "min in log2 units:", t[3][0]/math.log(2), "claimed", 57184087/23987814400)
else:
    t = run(27, 81, lambda n: 10*n+2, lambda n: 47*n, lambda n,M: (M-2*n, 2*(M-n)), half_ns=(27,28))
    print("range:", t, "claimed min", 30841425976843389/4748165735621486182400)
