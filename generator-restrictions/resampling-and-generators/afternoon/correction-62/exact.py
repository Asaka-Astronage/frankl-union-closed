"""Verify both chain-rule sums using integer prefix counts and rational log bounds."""
from fractions import Fraction as Q
from collections import Counter
from functools import lru_cache

k = 13
top = 1 << k
D = [0] + list(range(top, 2*top))
U = [x for x in range(top) if x.bit_count() <= 3] + list(range(top, 2*top))
# Each nonzero member of D sets the top bit; every such union belongs to both
# families. The zero member leaves its partner unchanged.
assert D[0] == 0 and D[1:] == U[-top:] == list(range(top, 2*top))
assert len(D) == 8193 and len(U) == 8570

def chain(rows):
    """Entropy increments in natural units as linear forms in log(count)."""
    order = [k] + list(range(k))
    forms, fractions = [], []
    mask = 0
    old = Counter({0:len(rows)})
    for bit in order:
        mask |= 1 << bit
        new = Counter(x & mask for x in rows)
        coeff = Counter()
        for counts, sign in [(old, 1), (new, -1)]:
            for count in counts.values():
                coeff[count] += Q(sign*count, len(rows))
        forms.append(coeff)
        fractions.append(Q(sum((x >> bit) & 1 for x in rows), len(rows)))
        old = new
    return fractions, forms

@lru_cache(None)
def atanh_log(x):
    t = (x-1)/(x+1)
    lo = 2*sum(t**j/j for j in range(1,35,2))
    return lo, lo+2*t**35/(35*(1-t*t))

@lru_cache(None)
def log_bounds(m):
    e = m.bit_length()-1
    a,b = atanh_log(Q(m,2**e))
    c,d = atanh_log(Q(2))
    return a+e*c, b+e*d

d, hd = chain(D)
u, hu = chain(U)
assert u[0] > u[1] and len(set(u[1:])) == len(set(d[1:])) == 1
coeffs = Counter()
for i in range(k+1):
    for count, weight in hu[i].items(): coeffs[count] += d[i]*weight
    for count, weight in hd[i].items(): coeffs[count] -= (1-u[i])*weight
lo = hi = Q(0)
for count, w in coeffs.items():
    a,b = log_bounds(count)
    lo += min(w*a,w*b)
    hi += max(w*a,w*b)
assert hi < 0
ln2_lo,ln2_hi = log_bounds(2)
assert Q(-400,100000) < lo/ln2_lo <= hi/ln2_hi < Q(-398,100000)
print('8193 and 8570 rows; exact prefix counts; gap strictly between -0.00400 and -0.00398 bits.')
