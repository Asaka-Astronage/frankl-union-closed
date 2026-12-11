"""Exact probability enumeration of fixed and cut-first chains (all masks and orders)."""

from shared import LN2, H, add, bit, cells, cond, fsum, h, iid_union, log, push
from collections import Counter, defaultdict
from itertools import permutations, product
from math import comb, factorial
import csv


def families():
    for code in range(1, 256):
        fam = [w for w in range(8) if bit(code, w)]
        if all(x | y in fam for x, y in product(fam, repeat=2)):
            yield code, fam


def channels(fam, n, j):
    v = 2**n - 1
    pairs = {(x, y): 1 / len(fam) ** 2 for x, y in product(fam, repeat=2)}

    def receipt(z):
        x, y = z
        return tuple(bit(x, i) + bit(y, i) for i in range(n)), (x | y) & ~v

    masks = [defaultdict(float) for _ in range(2**n)]

    def project(z):
        return z[0] & v

    for (K, _), pr, cell in cells(pairs, receipt):
        arm = push(cell, project)
        for C, table in enumerate(masks):
            for _, pc, part in cells(arm, lambda x: x & C):
                for w, mass in iid_union(part, j).items():
                    table[K, w] += pr * pc * mass
    return masks


def evaluate(table, order, px, fibres, eta):
    counts = push(table, lambda z: z[0])
    word = push(table, lambda z: z[1])
    he = log(sum(fibres.values())) - H(px)
    fibre = fsum(v * log(fibres[w]) for w, v in word.items()) - he
    tc = -H(table) + H(counts)
    orient = leak = sites = 0.0
    prefix = 0
    leaks = []
    for pos, i in enumerate(order):

        def ui(z):
            return bit(z[1], i)

        def kh(z):
            return tuple(z[0][l] for l in order[:pos])

        def ki(z):
            return z[0][i]

        def up(z):
            return z[1] & prefix

        def joint(z):
            return kh(z), up(z)

        def xbit(x):
            return bit(x, i)

        def xp(x):
            return x & prefix

        e = cond(px, xbit, xp)
        marg = push(px, xp)
        jointx = push(px, lambda x: (xp(x), xbit(x)))
        ce = -fsum(
            v * log(jointx[xp(x), xbit(x)] / marg[xp(x)]) for x, v in word.items()
        )
        debit = eta * (
            2 * (H(push(px, xbit)) - e) - H(push(table, ki)) + cond(table, ki, kh)
        )
        rec = ce - cond(table, ui, joint)
        price = cond(table, ki, lambda z: (kh(z), ui(z))) - cond(
            table, ki, lambda z: (joint(z), ui(z))
        )
        sites += cond(table, ui, kh) + rec + price - e - debit
        hk = cond(table, ui, lambda z: z[0])
        tc += hk
        loss = cond(table, ui, lambda z: (kh(z), ki(z))) - hk
        leaks.append(loss)
        leak += loss
        orient += debit
        prefix |= 1 << i
    kcost = orient - tc - leak
    return [leak, kcost, fibre + kcost, fibre + kcost + sites], leaks


def run(fam, n, j, theta):
    v = 2**n - 1
    fibres = Counter(x & v for x in fam)
    px = {w: c / len(fam) for w, c in fibres.items()}
    eta = float(h(2**-j)) / LN2
    masks = channels(fam, n, j)
    mult = [
        theta ** C.bit_count() * (1 - theta) ** (n - C.bit_count()) for C in range(2**n)
    ]
    fixed = defaultdict(float)
    for table, pr in zip(masks, mult):
        add(fixed, table, pr)
    scores = {}
    order0 = tuple(range(n))
    scores["fixed"] = evaluate(fixed, order0, px, fibres, eta)[0]
    copied = 0.0
    for mode in ("order", "public"):
        sums = [0.0] * 4
        for order in permutations(range(n)):
            mix = defaultdict(float)
            C = 0
            for k in range(n + 1):
                if k:
                    C |= 1 << order[k - 1]
                pr = comb(n, k) * mult[C]
                if mode == "order":
                    add(mix, masks[C], pr)
                else:
                    row, leaks = evaluate(masks[C], order, px, fibres, eta)
                    copied = max([copied] + [abs(x) for x in leaks[:k]])
                    for l, x in enumerate(row):
                        sums[l] += pr * x / factorial(n)
            if mode == "order":
                row, _ = evaluate(mix, order, px, fibres, eta)
                for l, x in enumerate(row):
                    sums[l] += x / factorial(n)
        scores[mode] = sums
    assert copied < 2e-15
    return scores


def main():
    configs = [(3, 0.53)]
    for j in (3, 4, 6):
        a = 2**-j
        s = 1 / (2 * (1 - a))
        z = s * s + 2 * a * s * (1 - s)
        configs.append((j, (0.5 - z) / (s - z)))
    with open("hybrid_families.csv", "w", newline="") as f:
        out = csv.writer(f)
        out.writerow(
            [
                "family_mask",
                "retained",
                "arity",
                "theta",
                "order",
                "leak",
                "K_U",
                "X_ext_B0",
                "balance_residual",
            ]
        )
        for j, theta in configs:
            summary = defaultdict(list)
            for code, fam in families():
                for n in (1, 2, 3):
                    for mode, row in run(fam, n, j, theta).items():
                        out.writerow([code, n, j, theta, mode, *row])
                        summary[n, mode].append((code, *row))
                        assert abs(row[-1]) < 1e-14
            for (n, mode), rows in sorted(summary.items()):
                assert len(rows) == 121
                print(
                    j,
                    round(theta, 8),
                    n,
                    mode,
                    "res/leak/Kmin/Xmin/negative/positive",
                    max(abs(r[4]) for r in rows),
                    max(r[1] for r in rows),
                    min(r[2] for r in rows),
                    min(r[3] for r in rows),
                    sum(r[3] < -1e-12 for r in rows),
                    sum(r[3] > 1e-12 for r in rows),
                    "leak witness",
                    max(rows, key=lambda r: r[1])[0],
                    flush=True,
                )


if __name__ == "__main__":
    main()
