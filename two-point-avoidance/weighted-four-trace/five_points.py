"""Independent finite check, not used as a Lean theorem."""
from fractions import Fraction
from collections import Counter
def test(ok):
    if not ok:raise ArithmeticError('check failed')
c=Counter(); vals=[]
for mask in range(1<<15):
    h=[z for z in range(15) if mask>>z&1]+[15]
    hs=set(h)
    if any(a|b not in hs for a in h for b in h):continue
    c['closed_H']+=1
    cols=[frozenset(z for z in h if z>>i&1) for i in range(4)]
    if len(set(cols))<4 or any(len(y)==len(h) for y in cols):continue
    for bottom in [0,1]:
        family=[15]+[16+z for z in h]+[0]*bottom
        N=len(family);b=len(h)
        if any(len(y)+1>b for y in cols): continue
        test(all((x|y) in family for x in family for y in family))
        c['eligible']+=1
        m=3+max(map(len,cols))
        s=2*N-b-m
        D=min(Fraction(2*sum(not(z&16 or z>>i&1) for z in family)+b-1-len(cols[i]),2*N) for i in range(4))
        test(D==Fraction(s,2*N))
        test(24*N+12<20*m+16*b)
        vals.append(D)
        if 3*s>=2*N:
            c['bad']+=1
            test(3*b+12+5*(N%3)<=2*N)
test((c['closed_H'], c['eligible'], c['bad'], max(vals)) == (4542, 7692, 0, Fraction(1, 4)))
print(dict(c),'max D',max(vals),'bad',c['bad'])
print('Note: this check concerns the 5-point model only.')
