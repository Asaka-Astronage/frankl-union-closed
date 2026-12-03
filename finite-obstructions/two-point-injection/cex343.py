"""Check Hall deficiencies for all 11 singleton tags and all 55 unordered pairs."""
from pathlib import Path
from inj2 import closure
q = 11; qr = sorted(set(x * x % q for x in range(1, q)))
def orbit(base): return set(sum(1 << ((a * x + b) % q) for x in base) for a in qr for b in range(q))
base = [1, 3, 4, 5, 7, 9]
gens = orbit(base)
F = closure(gens) | {0}
print("base set", base, "orbit size", len(gens), "members", len(F))
# invariance check
for a in qr:
    for b in range(q):
        assert all(sum(1 << ((a * x + b) % q) for x in range(q) if A >> x & 1) in F for A in F)
assert all((A | B) in F for A in F for B in F)
d = [sum(A >> i & 1 for A in F) for i in range(q)]
print("degrees", d, "of", len(F))
def transform(mask, multiplier, shift):
    return sum(1 << ((multiplier * i + shift) % q) for i in range(q) if mask >> i & 1)

assert len(F) == 343 and d == [236] * 11
certificates = [
    (0, 0, (22, 21), [574, 634, 638, 698, 702, 762, 766, 826, 830, 890, 1594, 1598, 1658, 1662, 1722, 1726, 1786, 1790, 1850, 1854, 2042, 2046]),
    (3, 4, (11, 10), [996, 997, 998, 999, 1956, 1957, 1958, 1959, 2020, 2021, 2022]),
]
for x, y, sizes, witness in certificates:
    mask = (1 << x) | (1 << y)
    seen = set()
    for multiplier in qr:
        for shift in range(q):
            tag = transform(mask, multiplier, shift)
            if tag in seen:
                continue
            rows = {transform(row, multiplier, shift) for row in witness}
            assert all(row in F and not row & tag for row in rows)
            targets = {b for b in F if b & tag == tag and any(row | b == b for row in rows)}
            assert (len(rows), len(targets)) == sizes
            seen.add(tag)
    assert len(seen) == (11 if x == y else 55)
    print("tags checked", len(seen), "Hall witness and neighbours", *sizes)
assert sorted(F) == list(map(int, Path(__file__).with_name("cex343_members.txt").read_text().split()))
