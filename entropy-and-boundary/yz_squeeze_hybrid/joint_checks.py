"""Compare independent finite chains to the two read-only baseline harnesses."""

from shared import H, add, bit, cells, cond, fsum, h, iid_union, log, np, push
from collections import defaultdict
from itertools import product
from pathlib import Path
import csv
import sys

base_dir = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(base_dir.parent / "pair-and-boundary" / "yang-zhang"))
sys.path.insert(0, str(base_dir / "yz_ceiling_probe"))
import balance, finite, paired
from finite_hybrid import families, run


def terms(law, n, i, j, t, exposure, known):
    """Stopped and late reference increments and receiving terms at one record."""
    V = tuple(range(n))
    r = 1 - t
    px = push(law, lambda x: x[:n])

    def select(x, seq):
        return tuple(x[k] for k in seq)

    def union(x, y):
        return tuple(a | b for a, b in zip(x, y))

    joint = {(x, y): p * q for x, p in law.items() for y, q in law.items()}

    def rec(z):
        return tuple(z[0][l] + z[1][l] for l in V), union(*z)[n:]

    pools = defaultdict(float)
    for (K, _), p, cell in cells(joint, rec):
        arm = push(cell, lambda z: sum(b << l for l, b in enumerate(z[0][:n])))
        for word, v in iid_union(arm, j).items():
            pools[K, tuple(bit(word, l) for l in V)] += p * v
    G = push(joint, lambda z: (rec(z)[0], union(*z)[:n]))
    cuts = {}
    w_m = {}
    for mask in product((0, 1), repeat=n):
        prob = t ** sum(mask) * r ** (n - sum(mask))
        C = tuple(k for k in V if mask[k])
        arms = paired.joined_pair(px, C)
        w = push(arms, lambda z: union(*z))
        cuts[mask] = prob, C, arms, w
        w_m.update({(word, mask): u * prob for word, u in w.items()})
    posterior = {}
    for depth, k in enumerate(exposure):
        for _, pc, cell in cells(
            w_m, lambda z: (select(z[1], exposure[:depth]), z[0][k])
        ):
            key = next(iter(cell))
            posterior[k, select(key[1], exposure[:depth]), key[0][k]] = sum(
                v for (_, M), v in cell.items() if M[k]
            )
    ref = {}
    for w, p in px.items():
        for mask in cuts:
            mass = p
            for depth, k in enumerate(exposure):
                a = posterior[k, select(mask, exposure[:depth]), w[k]]
                mass *= a if mask[k] else 1 - a
            ref[w, mask] = mass
    assert abs(sum(ref.values()) - 1) < 2e-13
    pos = exposure.index(i)
    J = exposure[:pos]

    def trace(z, k):
        w, M = z
        return tuple((M[l], w[l] if M[l] else -1) for l in exposure[:k])

    tr = push(w_m, lambda z: trace(z, pos + 1))
    trr = push(ref, lambda z: trace(z, pos + 1))
    parents = push(tr, lambda z: z[:-1])
    parents_r = push(trr, lambda z: z[:-1])
    ed = t ** sum(known) * r ** (pos - sum(known))
    stopped = fsum(
        p / ed * log((p / parents[z[:-1]]) / (trr[z] / parents_r[z[:-1]]))
        for z, p in tr.items()
        if tuple(x[0] for x in z[:-1]) == known
    )
    out = np.zeros(6)
    for M, (prob, C, arms, w) in cuts.items():
        if select(M, J) != known:
            continue
        order = tuple(l for l in exposure if M[l]) + tuple(
            l for l in reversed(exposure) if not M[l]
        )
        pre = order[: order.index(i)]
        hist = lambda x: select(x, pre)
        Q = paired.lookup(px, lambda x: x[i], hist)

        def kth(z):
            return hist(z[0])

        def up(z):
            return hist(z[1])

        def ui(z):
            return z[1][i]

        def ki(z):
            return z[0][i]

        R = paired.local_ce(G, ui, up, Q) - cond(G, ui, kth)
        fine = lambda z: (kth(z), up(z))
        div = paired.local_ce(pools, ui, up, Q) - cond(pools, ui, fine)
        info = cond(pools, ki, lambda z: (kth(z), ui(z))) - cond(
            pools, ki, lambda z: (fine(z), ui(z))
        )
        out[:3] += prob / ed * np.array([R, div, info])
        if not M[i]:
            rc = {x: p for (x, mask), p in ref.items() if mask == M}
            rq = paired.lookup(rc, lambda x: x[i], hist)
            D = paired.local_ce(w, lambda x: x[i], hist, rq) - cond(
                w, lambda x: x[i], hist
            )
            joined = fsum(p * h(Q[hist(x)] * Q[hist(y)]) for (x, y), p in arms.items())
            gain = cond(w, lambda x: x[i], hist) - joined
            out[3:5] += prob / (ed * r) * np.array([D, gain])
    out[-1] = stopped
    assert min(out) > -1e-12
    return out


def main():
    maxima = np.zeros(7)
    with open("audit_families.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(
            (
                "family",
                "n",
                "5.1",
                "6.1",
                "6.2",
                "fixed_leak_difference",
                "mixed_fixed",
                "mixed_order",
                "mixed_public",
            )
        )
        for code, fam in families():
            words = [tuple(bit(x, i) for i in range(3)) for x in fam]
            law = {x: 1 / len(words) for x in words}
            for n in (1, 2, 3):
                res = balance.check(law, n)
                _, _, leak = finite.one(fam, n, 2, 3, 2, "copy", {})
                scores = run(fam, n, 3, 0.53)
                v = (1 << n) - 1
                px = push({x: 1 / len(fam) for x in fam}, lambda x: x & v)
                _, _, G = finite.channels(fam, n, 2)
                traces = [
                    (pr, finite.trace_law(px, colors, 2))
                    for colors, pr in finite.masked(n, (0.53, 0.47))
                ]
                W = defaultdict(float)
                for pr, word in traces:
                    add(W, word, pr)
                HE = log(len(fam)) - H(px)

                def fibre(out):
                    return fsum(
                        mass * log(sum(x & v == w for x in fam))
                        for w, mass in out.items()
                    )

                bsite = 0.0
                for i in range(n):
                    pre = (1 << i) - 1
                    marg = push(px, lambda x: x & pre)
                    joint = push(px, lambda x: (x & pre, bit(x, i)))
                    ce = -fsum(
                        prob * log(joint[w & pre, bit(w, i)] / marg[w & pre])
                        for w, prob in G.items()
                    )
                    bsite += ce - cond(px, lambda x: bit(x, i), lambda x: x & pre)
                within = fsum(pr * H(word) for pr, word in traces)
                sw = finite.ce(W, px) - H(W) + (H(W) - within) + (within - H(px))
                common_base = 2.37 * (fibre(G) - HE + bsite) + 1.14 * (
                    fibre(W) - HE + sw
                )
                row = [
                    *res,
                    leak - scores["fixed"][0],
                    *[
                        common_base + scores[mode][-1]
                        for mode in ("fixed", "order", "public")
                    ],
                ]
                maxima = np.maximum(maxima, np.abs(row))
                w.writerow([code, n, *row])
    print("363 cases audit residuals and independent leakage differences", maxima)
    assert max(maxima) < 1e-14
    for rates in ((0.02, 0.6845), (0.02, 0.85), (0.05, 0.47, 0.81, 0.9)):
        d = (len(rates) - 1).bit_length()
        n = d + 1
        # The exterior one-hot reveals the unordered input labels.
        raw = np.array(rates)
        from scipy.optimize import brentq

        def tilt(t):
            w = np.exp(t * raw)
            return w / w.sum()

        weights = tilt(brentq(lambda t: tilt(t) @ raw - 0.61087, -50, 50))
        law = {}
        for k, (p, q) in enumerate(zip(weights, raw)):
            prefix = tuple(bit(k, l) for l in range(d))
            tags = tuple(int(k == v) for v in range(len(rates)))
            for b, pr in enumerate((q, 1 - q)):
                law[prefix + (b,) + tags] = p * pr
        records = []
        cfg = (0.61087, 4.1, 0.54, {3: 1.0})
        res = paired.check(law, n, cfg, records)
        assert max(map(abs, res)) < 1e-14
        for ex, known in [(tuple(range(n)), (1,) * d), ((d,) + tuple(range(d)), ())]:
            term = terms(law, n, d, 3, 0.54, ex, known)
            net = next(
                v for k, order, bits, v in records if (k, order, bits) == (d, ex, known)
            )
            print(
                "rates, mask prefix, R/KLpool/MIpool/Dsigma/gW/dtr, net, full residuals",
                rates,
                known,
                term,
                net,
                res,
            )


if __name__ == "__main__":
    main()
