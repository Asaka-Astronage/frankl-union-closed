"""Exact conditional certificate. Run in this directory with Python 3.9 or newer."""
from collections import Counter
from fractions import Fraction
from functools import cache
from check_coefficient_range import log_bounds as bounds
last_n = 87
max_ratio = 63
stats = Counter()


def positive(terms):
    return sum(c * bounds(k)[c < 0] for c, k in terms) > 0


def inspect(n, m):
    r, t = m - 2*n, 2*(m-n)
    @cache
    def proves(s, a, dim, depth, root=False):
        # s rows with bottom, maximum degree a, at most dim support points.
        if s < 2 or a == 0:
            raise AssertionError("degenerate conditional family")
        if s > 2**dim or (dim <= 14 and 2*a < s):
            stats["dimension"] += 1
            return True
        if t*a <= r*s:
            stats["frequency"] += 1
            return True
        den = t*a
        blank = den-r*s
        def one(b):
            if not 0 < 2*b < s:
                return False
            y = r*b*(den-r*b)
            return positive(((y-blank*den, s-b),(-y,b)))
        if one(a):
            stats["one"] += 1
            return True
        if depth == 0:
            return False
        s0 = s-a
        assert s0 > 1
        need = r*s0//t+1
        if dim-1 <= 14:
            need = max(need, (s0+1)//2)
        for b in ((a,a-1) if root else range(a,need-1,-1)):
            if b < need:
                continue
            if one(b):
                stats["other one"] += 1
                continue
            low = max(1, a+b-s+1)
            last = min(a-1, b-1, b-need)
            for d in range(last, low-1, -1):
                k0, k1, k2, k3 = s-a-b+d, b-d, a-d, d
                v = den-r*(a+b-d)
                h = v*(den-v)
                x = r*a*(den-r*a)
                y = r*b*(den-r*b)
                score = min(k1,k2) >= k3 and positive((
                    (h-blank*den,k0), (x-h,k1), (y-h,k2), (h-x-y,k3)))
                if score:
                    stats["four"] += 1
                    if (s*d <= a*b and v <= r*b <= r*a
                            and 2*r*a <= den and s >= a+b):
                        stats["monotone interior"] += d-low
                        break
                else:
                    stats["branch"] += 1
                    if not proves(s0,b-d,dim-1,depth-1):
                        return False
        return True

    return proves(m-n+4,m//2-n+4,(n+3)//2,2,True)


def verify():
    first_large = last_n+1
    x = Fraction(8*(first_large-4),81)
    term = total = Fraction(1)
    for j in range(1,31):
        term *= x/j
        total += term
    assert total > Fraction(max_ratio*first_large,2)
    assert Fraction(1,first_large) < Fraction(8,81)
    for n in range(27,first_large):
        for m in range(10*n+2,max_ratio*n+1,2):
            assert inspect(n,m), (n,m)
            stats["normal parameters"] += 1
    print("all exact for every real 10 < C <= 63", dict(stats))


if __name__ == "__main__":
    verify()
