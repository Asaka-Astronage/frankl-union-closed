"""Search cyclic orbits of increasing activation rules. Only integer counts rank witnesses."""
import json
import random
from fractions import Fraction
from pathlib import Path


def rotations(h, s, lengths):
    perm = list(range(h))
    j = 0
    for length in lengths:
        for i in range(length):
            perm[j+i] = j+(i+1) % length
        j += length
    image = [sum(1 << perm[i] for i in range(h) if x >> i & 1) for x in range(1 << h)]
    rows = []
    for x in range(1 << h):
        orbit = []
        for i in range(s):
            orbit.append(x)
            x = image[x]
        assert x == orbit[0]
        rows.append(orbit)
    return rows


def cycle_types(h, s):
    def parts(left, largest):
        if left == 0:
            yield ()
        for i in range(2, min(left, largest)+1):
            if s % i == 0:
                for rest in parts(left-i, i):
                    yield (i,) + rest
        if left > 0:
            yield (1,)*left
    for p in parts(h, h):
        if len(set(p)) > 0 and max(p) > 1:
            yield p


def search(h, s, lengths, trials, rng):
    C = 1 << h
    cycles = rotations(h, s, lengths)
    add_at = [dict() for _ in range(C)]
    for x, orb in enumerate(cycles):
        for y in orb:
            add_at[x][y] = add_at[x].get(y, 0) + 1
    upper = [[x | 1<<i for i in range(h) if not x >> i & 1] for x in range(C)]
    lower = [[x ^ 1<<i for i in range(h) if x >> i & 1] for x in range(C)]
    best = None
    for rep in range(trials):
        key = rng.randrange(C)
        rule = [int(x & key == key) for x in range(C)]
        u = [sum(rule[y] for y in orbit) for orbit in cycles]
        R = sum((1 << v)-1 for v in u)
        inc = sum(v*(1 << v)//2 for v in u)
        def quality(rows, incidence):
            d = incidence//s
            return (rows-d-1)/max(d-s, 1)
        for step in range(25*C):
            x = rng.randrange(C-1)
            if rule[x] and any(rule[y] for y in lower[x]): continue
            if not rule[x] and any(not rule[y] for y in upper[x]): continue
            change = 1-2*rule[x]
            dr = di = 0
            for y, count in add_at[x].items():
                a = u[y]
                v = a + change*count
                dr += (1<<v)-(1<<a)
                di += v*(1<<v)//2-a*(1<<a)//2
            delta = quality(R+dr, inc+di)-quality(R, inc)
            temp = .04 * (1-step/(25*C)) + .0005
            if delta < 0 and rng.random() > 2**(delta/temp): continue
            R += dr
            inc += di
            rule[x] ^= 1
            for y, count in add_at[x].items(): u[y] += change*count
            assert inc % s == 0
            d = inc//s
            if R-d <= 1: continue
            slope = Fraction(d-s, R-d-1)
            b = max(s, (C+1)*slope.numerator//slope.denominator + 1)
            if best is None or (b,slope) < best[:2]:
                minimal = [a for a in range(C) if rule[a] and all(not rule[v] for v in lower[a])]
                best = b, slope, dict(h=h, s=s, cycles=lengths, generators=minimal, b=b, R=R, D=d)
    return best


def main():
    rng = random.Random(20261203)
    records = []
    for h in range(4,8):
        candidates = [search(h,s,p,18,rng) for s in range(3,h+2) for p in cycle_types(h,s)]
        best = min((v for v in candidates if v), key=lambda v: v[:2])
        records.append(best[2])
        print(best, flush=True)
    Path(__file__).with_name('search_results.json').write_text(json.dumps(records,indent=2)+'\n')


if __name__ == '__main__':
    main()
