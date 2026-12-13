"""Finite three-mode posterior resampling by weight classes, in bits."""

from collections import defaultdict
from decimal import Decimal, localcontext
from itertools import product
from math import comb


def collision(m, tagged):
    zero, one = Decimal(0), Decimal(1)
    weights = (Decimal("0.4"), Decimal("0.4"), Decimal("0.2"))
    rates = (zero, Decimal("0.5"), Decimal("0.75"))
    masks = (False, False, tagged)
    log_two = Decimal(2).ln()

    def binomial(k, p):
        if p == zero or p == one:
            yield (k if p == one else 0), one
            return
        for j in range(k+1):
            yield j, comb(k, j)*p**j*(one-p)**(k-j)

    def entropy(hist):
        assert abs(sum(hist.values())-1) < Decimal("1e-40")
        # Every k-subset with the indicated tag has equal probability.
        return sum(p*(Decimal(comb(m, k))/p).ln() for (k, _), p in hist.items())/log_two

    original = defaultdict(Decimal)
    union = defaultdict(Decimal)
    posterior = defaultdict(lambda: defaultdict(Decimal))
    for i, p in enumerate(rates):
        for k, mass in binomial(m, p):
            original[k, masks[i]] += weights[i]*mass
        for j, q in enumerate(rates):
            rate = p+q-p*q
            # Given both modes and the actual union, the first word has
            # independent bits on its k ones and zeros everywhere else.
            conditional = p/rate if rate else zero
            for k, mass in binomial(m, rate):
                label = k, masks[i] or masks[j]
                joint = weights[i]*weights[j]*mass
                union[label] += joint
                posterior[label][conditional, masks[i]] += joint

    resampled = defaultdict(Decimal)
    for label, components in posterior.items():
        for ((p, a), r), ((q, b), s) in product(components.items(), repeat=2):
            for k, prob in binomial(label[0], p+q-p*q):
                resampled[k, a or b] += r*s*prob/union[label]
    h, g0, g1 = map(entropy, [original, union, resampled])
    return h, g0, g1, Decimal("0.3524")*g0 + Decimal("0.6476")*g1 - h


def check(m):
    a = collision(m, False)
    b = collision(m, True)
    print("m =", m, "  H(input) H(G0) H(G1) L")
    for row in (a, b):
        print(" ".join(f"{v:.10f}" for v in row))
    print(f"Change in L: {b[3]-a[3]:+.10f}")
    assert b[3] < a[3] and b[3] > 0


if __name__ == "__main__":
    for precision in [55, 90]:
        with localcontext() as ctx:
            ctx.prec = precision
            check(64)
