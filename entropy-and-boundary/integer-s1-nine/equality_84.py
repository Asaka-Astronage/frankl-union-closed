"""Size-refined Burnside count on the seven-point dense core underlying N=84."""
from collections import Counter
from functools import cache
from itertools import permutations
from math import factorial
import json


def cycles(p):
    unseen = set(range(len(p)))
    lengths = []
    while unseen:
        x = min(unseen)
        length = 0
        while x in unseen:
            unseen.remove(x)
            length += 1
            x = p[x]
        lengths.append(length)
    return tuple(sorted(lengths))


@cache
def types(n):
    return Counter(cycles(p) for p in permutations(range(n)))


def permutation(shape):
    p = []
    for length in shape:
        start = len(p)
        p.extend(list(range(start + 1, start + length)) + [start])
    return p


@cache
def fixed_downsets(shape):
    """Size polynomial of nonempty downsets fixed by one permutation."""
    p = permutation(shape)
    images = [sum(1 << p[i] for i in range(len(p)) if x >> i & 1)
              for x in range(1 << len(p))]
    unseen = set(range(len(images)))
    orbits = []
    while unseen:
        x = min(unseen)
        orbit = []
        while x in unseen:
            unseen.remove(x)
            orbit.append(x)
            x = images[x]
        orbits.append(orbit)
    down = [sum(1 << j for j, b in enumerate(orbits) if any(y & a[0] == y for y in b))
            for a in orbits]
    up = [sum(1 << j for j, b in enumerate(orbits) if any(y & a[0] == a[0] for y in b))
          for a in orbits]

    @cache
    def polynomial(mask):
        if not mask:
            return (1,)
        ids = [i for i in range(len(orbits)) if mask >> i & 1]
        i = max(ids, key=lambda j: (mask & down[j]).bit_count() * (mask & up[j]).bit_count())
        omit = polynomial(mask & ~up[i])
        include = polynomial(mask & ~down[i])
        shift = sum(len(orbits[j]) for j in ids if down[i] >> j & 1)
        result = [0] * max(len(omit), shift + len(include))
        result[:len(omit)] = omit
        for k, value in enumerate(include):
            result[k + shift] += value
        return tuple(result)

    result = polynomial((1 << len(orbits)) - 1)
    polynomial.cache_clear()
    return (0,) + result[1:]


@cache
def multiset_count(s, v, deficit):
    total = 0
    for shape, multiplicity in types(v).items():
        p = permutation(shape)
        power = list(range(v))
        counts = {}
        for k in range(1, s + 1):
            power = [p[i] for i in power]
            counts[k] = fixed_downsets(cycles(power))
        for lengths, mult in types(s).items():
            poly = [1] + [0] * deficit
            for k in lengths:
                poly = [sum(counts[k][i] * poly[j - k * i]
                            for i in range(1, min(len(counts[k]), j // k + 1)))
                        for j in range(deficit + 1)]
            total += multiplicity * mult * poly[deficit]
    divisor = factorial(v) * factorial(s)
    assert total % divisor == 0
    return total // divisor


def main():
    totals = Counter()
    for s in range(1, 8):
        if s * (1 << (7 - s)) < 44:
            continue
        for f in range(3):
            v = 7 - s - f
            if v < 0:
                continue
            deficit = 44 >> f
            count = multiset_count(s, v, deficit)
            if v and deficit % 2 == 0:
                count -= multiset_count(s, v - 1, deficit // 2)
            for p in range(f + 1):
                for h in range(1 + int(s == 1)):
                    if 7 + p + h <= 9:
                        totals[7 + p + h] += count
    assert totals[9] == 17
    print(json.dumps(dict(exact_support=dict(sorted(totals.items())), ambient_nine=sum(totals.values())), indent=1))


if __name__ == '__main__':
    main()
