"""Integer cutoffs for d^(2ab) < (ab)^(3ab-2P). Stream the table to stdout."""
from fractions import Fraction
import argparse


def last_true(low, high, predicate):
    while high-low > 1:
        mid = (low+high)//2
        if predicate(mid):
            low = mid
        else:
            high = mid
    return low


def rows(mode, m):
    for a in range(2, m+1):
        for b in range(2, a+1):
            ab = a*b
            if mode == "low":
                for p in range(ab):
                    e = Fraction(3, 2) - Fraction(p, ab)
                    right = ab**e.numerator
                    limit = last_true(0, ab+1, lambda d: d**e.denominator < right)
                    yield a,b,p,limit
            else:
                for d in range(1, m+1):
                    left = d**(2*ab)
                    limit = last_true(-1, (3*ab+1)//2, lambda p: left < ab**(3*ab-2*p))
                    yield a,b,d,limit


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=["low", "high"])
    parser.add_argument("max_size", type=int)
    args = parser.parse_args()
    for row in rows(args.mode, args.max_size):
        print(*row)
