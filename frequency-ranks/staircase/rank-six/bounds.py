"""Exact necessary degree ranges after normalizing the head and applying Reimer."""
from functools import lru_cache

HEAD = 32


def degree_cutoff(b):
    n = HEAD + b + 1
    rhs = (HEAD*b)**n << (2*b*b)
    lo, hi = 0, 1
    while (n*hi)**n < rhs:
        hi *= 2
    while hi-lo > 1:
        mid = (lo+hi)//2
        if (n*mid)**n < rhs:
            lo = mid
        else:
            hi = mid
    return lo


@lru_cache(None)
def reimer(n, layers):
    """Ceiling of n*log2(n/layers)/2, for n >= layers."""
    assert n >= layers > 0
    a, b = n**n, layers**n
    # bit lengths locate the threshold to within one binary power.
    j = max(0, (a.bit_length()-b.bit_length())//2)
    return j if a <= b << (2*j) else j+1


def degrees(b, s):
    pmin = (1 << s)+b-s
    delta = s*(s-1)-(s-2)*(1 << (s-1))-1
    ans = []
    for d in range(b, degree_cutoff(b)+1):
        m = (HEAD+b+1)*d//b+1
        if m > HEAD+b+s*(d-b)+delta:
            continue
        # Check all possible top-layer sizes. Above m-31, the other
        # layers cost >=0 and the top cost increases.
        for p in range(pmin, min(1 << b, max(pmin, m-31))+1):
            if reimer(p, 1)+reimer(max(31, m-p),31) <= b*d:
                ans.append(d)
                break
    return ans
