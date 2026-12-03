"""Exact checks for the 8-point and 11-point witnesses in REPORT.md."""
from fractions import Fraction as Q


def eleven_points():
    a, b, c = 1, 2, 4
    common = sum(1 << i for i in range(3, 7))
    private_b = (1 << 7) | (1 << 8)
    private_c = (1 << 9) | (1 << 10)
    generators = [a] + [a | (1 << i) for i in range(3, 11)]
    packing = {a: Q(1), b | common: Q(1, 3), c | common: Q(1, 3),
               b | private_b: Q(2, 3), c | private_c: Q(2, 3)}
    generators += [edge for edge in packing if edge != a]
    family = {0}
    for g in generators:
        family |= {s | g for s in family}
    degrees, ex = verify(family, packing, 11)
    assert (len(family), degrees[:3], ex) == (451, [439, 115, 115], Q(223, 451))
    print(f"n=11 M={len(family)} tau=3 degrees={degrees} ex={ex} gap={ex-Q(1, 2)}")


def verify(family, packing, n):
    points = [1 << i for i in range(n)]
    markers = 1 | 2 | 4
    assert 0 in family and (1 << n)-1 in family
    assert all(s | t in family for s in family for t in family)
    minima = {s for s in family if s and not any(t and t != s and s & t == t for t in family)}
    assert minima == packing.keys()
    assert all(s & markers for s in family if s)
    loads = [sum(q for edge, q in packing.items() if edge & x) for x in points]
    assert sum(packing.values()) == 3 and loads[:3] == [1]*3 and max(loads[3:]) < 1
    # Strict dual slack forces all auxiliary weights to vanish. Each marker
    # occurs alone among the three in a positive (hence tight) packing row.
    assert all(any(e & markers == x for e in packing) for x in points[:3])
    degrees = [sum(bool(s & x) for s in family) for x in points]
    return degrees, Q(sum(degrees[:3]), 3*len(family))


def eight_points():
    a, b, c, p = 1, 2, 4, 8
    u, v = 16 | 32, 64 | 128
    family = {0}
    for s in range(1, 256):
        if not s & (a | b | c):
            continue
        if s & b and not (s & p or s & (u | v) == (u | v)):
            continue
        if s & c and not (s & u == u or s & v == v):
            continue
        family.add(s)
    packing = {a: Q(1), b | p: Q(2, 3), b | u | v: Q(1, 3),
               c | u: Q(1, 2), c | v: Q(1, 2)}
    degrees, ex = verify(family, packing, 8)
    assert (len(family), degrees[:3], ex) == (111, [71, 50, 44], Q(55, 111))
    print(f"n=8 M={len(family)} tau=3 degrees={degrees} ex={ex} gap={ex-Q(1, 2)}")


if __name__ == "__main__":
    eight_points()
    eleven_points()
