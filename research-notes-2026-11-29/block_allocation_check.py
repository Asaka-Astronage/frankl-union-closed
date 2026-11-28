"""Exact block inequality for every nonempty union-closed letter on up to four points.

Run with Python 3.10+ and no packages. The default compares all labelled second
letters with one representative of each simultaneous relabelling of the first.
"""
from collections import Counter
from itertools import permutations
from math import prod
import sys


def all_families(n):
    q = 1 << n
    out = []

    def visit(rows, cap):
        if rows:
            out.append(sum(1 << x for x in rows))
        for x in range(cap - 1, -1, -1):
            if all((x | y) in rows for y in rows):
                visit(rows | {x}, x)

    visit(set(), q)
    return sorted(out)


def mask_members(mask, cap):
    return [i for i in range(cap) if mask >> i & 1]


def allocation(mask, n, primes, intervals, scale):
    q = 1 << n
    rows = mask_members(mask, q)
    s = len(rows)
    degree = [sum(x >> i & 1 for x in rows) for i in range(n)]
    # Entropy of a projection is ln(s) minus ln(mass_product)/s.
    mass_product = []
    prime_exponents = []
    for bits in range(q):
        counts = Counter(x & bits for x in rows)
        cprod = prod(count ** count for count in counts.values())
        mass_product.append(cprod)
        e = []
        for p in primes:
            v = 0
            while cprod % p == 0:
                v += 1
                cprod //= p
            e.append(v)
        assert cprod == 1
        prime_exponents.append(e)

    w = [[0] * len(primes) for _ in range(n)]
    orders = 0
    for order in permutations(range(n)):
        used = 0
        for j, i in enumerate(order):
            nxt = used | (1 << i)
            if any(degree[k] > degree[i] or
                   (degree[k] == degree[i] and
                    (2 * degree[i] - s) * (mass_product[nxt] -
                                            mass_product[used | (1 << k)]) > 0)
                   for k in order[j+1:]):
                break
            used = nxt
        else:
            used = 0
            for i in order:
                nxt = used | (1 << i)
                for k in range(len(primes)):
                    w[i][k] += prime_exponents[used][k] - prime_exponents[nxt][k]
                used = nxt
            orders += 1
    den = s * orders
    assert den > 0
    # Each component of w/den is a linear form in the logs of the primes.
    # The bounds below are in units of (1/scale) bit.
    upper = []
    for v in w:
        bound = sum(c * (hi if c >= 0 else lo)
                    for c, (lo, hi) in zip(v, intervals))
        upper.append(-(-bound // den))
    return s, tuple(s - d for d in degree), w, den, tuple(upper)


def relabel(mask, images):
    return sum(1 << images[i] for i in mask_members(mask, len(images)))


def run(n):
    assert 1 <= n <= 4
    q = 1 << n
    primes = [p for p in (2, 3, 5, 7, 11, 13) if p <= q]
    scale = 65536
    flo = [0] + [(v ** scale).bit_length() - 1 for v in range(1, q+1)]
    intervals = [(flo[p], flo[p] + (0 if p == 2 else 1)) for p in primes]
    fam = all_families(n)
    values = {F: allocation(F, n, primes, intervals, scale) for F in fam}
    imgs = [[sum(1 << perm[i] for i in range(n) if x >> i & 1)
             for x in range(q)] for perm in permutations(range(n))]
    reps = []
    seen = set()
    for A in fam:
        if A in seen:
            continue
        reps.append(A)
        seen.update(relabel(A, r) for r in imgs)
    assert seen == set(fam)
    num_exact = equal = tested = 0
    for A in reps:
        a, a0, wa, da, ua = values[A]
        ar = mask_members(A, q)
        # For fixed A, the join with B is the union of the images of the rows of B.
        one = [sum(1 << v for v in {x | y for x in ar}) for y in range(q)]
        byte = []
        for j in range((q+7)//8):
            table = [0] * 256
            for k in range(1, 256):
                i = 8*j + (k & -k).bit_length() - 1
                table[k] = table[k & (k-1)] | (one[i] if i < q else 0)
            byte.append(table)
        for B in fam:
            b, b0, wb, db, ub = values[B]
            join = byte[0][B & 255]
            if len(byte) == 2:
                join |= byte[1][(B >> 8) & 255]
            d = join.bit_count()
            tested += 1
            lhs = a * sum(x*y for x, y in zip(ua, b0))
            lhs += b * sum(x*y for x, y in zip(ub, a0))
            if lhs < a*b*flo[d]:
                continue
            # Exact residual even for equality and whenever intervals overlap.
            num_exact += 1
            common = a*b*da*db
            exponents = []
            tmp = d
            for j, p in enumerate(primes):
                v = 0
                while tmp % p == 0:
                    v += 1
                    tmp //= p
                v *= common
                v -= a*db * sum(x[j]*y for x, y in zip(wa, b0))
                v -= b*da * sum(x[j]*y for x, y in zip(wb, a0))
                exponents.append(v)
            assert tmp == 1
            if all(e == 0 for e in exponents):
                equal += 1
                continue
            from math import gcd
            g = gcd(*exponents)
            left = prod(p**(e//g) for e, p in zip(exponents, primes) if e > 0)
            right = prod(p**(-e//g) for e, p in zip(exponents, primes) if e < 0)
            assert left > right, (A, B, d, exponents)
    return {"points": n, "letters": len(fam), "representatives": len(reps),
            "pairs": tested, "exact residuals": num_exact, "equalities": equal}


if __name__ == "__main__":
    print(run(int(sys.argv[1]) if len(sys.argv) > 1 else 4))
