"""Independently audit all rank-maximum tuples and eligible maximum ranks."""
import itertools
import math
import sys

def fixed_tuples(p):
    visited = set()
    coefficients = [1] + [0] * 7
    for i in range(7):
        if i in visited:
            continue
        j = i
        length = 0
        while j not in visited:
            visited.add(j)
            length += 1
            j = p[j]
        for k in range(7, length-1, -1):
            coefficients[k] += coefficients[k-length]
    return math.prod(coefficients[1:7])

def main():
    fixed = sum(fixed_tuples(p) for p in itertools.permutations(range(7)))
    expected, rem = divmod(fixed, math.factorial(7))
    if rem:
        raise ArithmeticError("Burnside sum")
    seen = set()
    for row in sys.stdin:
        h, l, a, *r = map(int, row.split())
        if (h,l) != ((1 << 64)-1,(1 << 64)-2) or len(r)!=6:
            raise ValueError("root domain")
        if any(not 0 < s < 128 or s.bit_count()!=j for j,s in enumerate(r,1)) or a not in r[2:]:
            raise ValueError("invalid maximum")
        columns = sorted(sum(((s >> i) & 1) << j for j,s in enumerate(r)) for i in range(7))
        key = (a.bit_count(), *columns)
        if key in seen:
            raise ValueError("duplicate orbit")
        seen.add(key)
    if len(seen)!=4*expected:
        raise ValueError("incomplete orbit cover")
    print('Burnside sum', fixed, 'tuples', expected, 'roots', len(seen))

if __name__=='__main__':
    main()
