from fractions import Fraction

uc_fibers = []
for m in range(1 << 15):
    full = m | (1 << 15)
    elems = [s for s in range(15) if (m >> s) & 1]
    ok = True
    for i in range(len(elems)):
        ai = elems[i]
        for j in range(i + 1, len(elems)):
            if not ((full >> (ai | elems[j])) & 1):
                ok = False
                break
        if not ok:
            break
    if ok:
        uc_fibers.append(full)

assert len(uc_fibers) == 4542

tight = []
max_r_sl = Fraction(0)
min_bit_sl = Fraction(100)
for f in uc_fibers:
    elems = [s for s in range(16) if (f >> s) & 1]
    r = len(elems)
    I = sum(bin(s).count("1") for s in elems)
    sl = 5 * I - 8 * r
    assert sl >= 0
    if sl == 0:
        assert r == 5 and I == 8
        tight.append(f)
    else:
        max_r_sl = max(max_r_sl, Fraction(r, sl))
        for b in range(4):
            Ib = sum(1 for s in elems if (s >> b) & 1)
            min_bit_sl = min(min_bit_sl, Fraction(5 * Ib - 2 * r, sl))

assert len(tight) == 6
assert max_r_sl == Fraction(3, 1)
assert min_bit_sl == Fraction(-13, 8)

for i in range(6):
    for j in range(i + 1, 6):
        e1 = [s for s in range(16) if (tight[i] >> s) & 1]
        e2 = [s for s in range(16) if (tight[j] >> s) & 1]
        jm = 0
        for a in e1:
            for b in e2:
                jm |= 1 << (a | b)
        for f in uc_fibers:
            if (f & jm) == jm:
                elems = [s for s in range(16) if (f >> s) & 1]
                r = len(elems)
                I = sum(bin(s).count("1") for s in elems)
                assert 5 * I - 8 * r >= 8

print("ALL 5 EXACT FIBER LEMMAS VERIFIED OVER 4542 FIBERS!")
print(f"  max(r/slack) = {max_r_sl}, min((5*I_b - 2*r)/slack) = {min_bit_sl}, min join slack = 8")
assert max_r_sl == 3 and min_bit_sl == Fraction(-13, 8)
