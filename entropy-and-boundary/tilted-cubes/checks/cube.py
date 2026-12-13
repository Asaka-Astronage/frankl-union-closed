"""Independent algebra checks and a four-coordinate test of the tilted cube draft."""

from fractions import Fraction as Q
from itertools import combinations_with_replacement, permutations, product
from math import log2


def bellman_identity(p, logs):
    # Compare the recursion with the nine-atom formula, treating the seven
    # logarithms as independent formal variables.
    L, gu, gv, gu0, gu1, gv0, gv1 = logs
    a, b, c, d, e, f, g, h, i = p
    u0 = g + h + i
    u1 = u0 + d + e + f
    v0 = c + f + i
    v1 = v0 + b + e + h
    u, v = (u0 + u1) / 2, (v0 + v1) / 2
    c11 = e + f + h + i

    def phi(x, y, z, gx, gy):
        return 2*z*(1-x-y+z)*(2+L) + (x-z)*(L-gx) + (y-z)*(L-gy)

    gap = (u1-u0)*(2+gv1) + (v1-v0)*(2+gu1)
    gap += phi(u0, v0, i, gu0, gv0) + phi(u1, v1, c11, gu1, gv1)
    gap += phi(u0, v1, h+i, gu0, gv1) + phi(u1, v0, f+i, gu1, gv0)
    gap -= 4 * phi(u, v, (i+c11)/2, gu, gv)
    constant = 2*(b+h+d+f-2*b*h-2*d*f+2*e*(c+g))
    slope = 2*(e*(c+g)-b*h-d*f)
    log_u = (2*g+h)*(2*gu-gu0-gu1) + (b+h)*gu1 - 2*d*(gu1-gu)
    log_v = (2*c+f)*(2*gv-gv0-gv1) + (d+f)*gv1 - 2*b*(gv1-gv)
    assert gap == constant + slope*L + log_u + log_v


def algebra():
    # Degree at most two in the masses: simplex vertices and edge midpoints
    # suffice. For each, compare the constant and each linear log coefficient.
    for pair in combinations_with_replacement(range(9), 2):
        p = [Q(pair.count(i), 2) for i in range(9)]
        for probe in range(-1, 7):
            bellman_identity(p, [int(i == probe) for i in range(7)])
    for j in range(4):
        y = Q(j, 6)
        h = 2*y - Q(1, 3)
        cubic = 7*(6*y-4)*(2-y) + 20*y*(1-y)*(2-y) + 20*(1-2*y+2*y*y)*(3-4*y)
        assert cubic == 4 - 48*y + 178*y*y - 140*y**3
        assert 2*cubic == Q(16, 27) - h/3 + 54*h*h - 35*h**3
    print("Exact identities: 45 simplex nodes x 8 log probes, 4 cubic nodes")


def stats(upset, order, t):
    n = len(order)
    size = 2**n
    mu = len(upset)/size
    total = size + (t-1)*len(upset)
    weights = [t if row in upset else 1 for row in range(size)]
    lhs = core = reduced = prefix = 0
    influences, scores = [], []
    for j, bit in enumerate(order):
        mask = 1 << bit
        ones = sum(bool(row & mask) for row in upset)
        influence = (2*ones-len(upset))*2/size
        influences.append(influence)
        groups = {}
        for row, weight in enumerate(weights):
            branch = int(bool(row & mask))
            group = groups.setdefault(row & prefix, [0, 0, 0, 0])
            group[branch] += weight
            group[branch+2] += int(row in upset)
        entropy = cross = log_term = 0
        for w0, w1, n0, n1 in groups.values():
            for w, count in [(w0, n0), (w1, n1)]:
                cost = log2((w0+w1)/w)
                entropy += w/total * cost
                if count:
                    cross += count/len(upset) * cost
            rho = n1 / 2**(n-j-1)
            log_term += log2(1+(t-1)*rho) / 2**j
        scores.append(2+log_term)
        if 0 < mu < 1:
            prob = (size/2+(t-1)*ones)/total
            lhs += prob*cross - (1-ones/len(upset))*entropy
            reduced += influence*((t-1)*mu*cross + total/size*entropy)/4
            core += influence*(1+log_term/2)/4
        prefix |= mask
    if 0 < mu < 1:
        target = mu*(1-mu)*(1+log2(t)/2)
        gap = lhs - (size-len(upset))/total
        assert abs(gap - (reduced-target)/(mu*total/size)) < 1e-11
        assert min(gap, reduced-core, core-target) >= -1e-11
        if len(upset) == size/2 and max(influences) == 1:
            assert abs(lhs - t*log2(1+1/t)/(1+t)) < 1e-11
    return influences, scores


def finite_cube():
    upsets = []
    for code in range(1 << 16):
        rows = {x for x in range(16) if code & (1 << x)}
        if all((x | (1 << j)) in rows for x in rows for j in range(4)):
            upsets.append(rows)
    assert len(upsets) == 168
    for t in [1, 1.5, 2, 4, 25, 50]:
        for order in permutations(range(4)):
            table = [stats(U, order, t) for U in upsets]
            if order != (0, 1, 2, 3):
                # Simultaneously relabelling both inputs covers all orders.
                continue
            for i, j in product(range(len(upsets)), repeat=2):
                U, V = upsets[i], upsets[j]
                iu, au = table[i]
                iv, av = table[j]
                u, v, c = len(U)/16, len(V)/16, len(U & V)/16
                actual = sum(x*b+y*a for x,y,a,b in zip(iu,iv,au,av))/4
                lower = 2*c*(1-u-v+c)*(2+log2(t))
                lower += sum((z-c)*log2(t/(1+(t-1)*z)) for z in (u,v))
                assert actual >= lower - 1e-11
        print(f"t={t}: 166 proper upsets x 24 orders, 28224 ordered pairs")


if __name__ == "__main__":
    algebra()
    finite_cube()
