"""Note 57. Exact finite checks using integer products, including degenerate factors."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import combinations
from math import prod, comb

def families():
    for mask in range(1,256):
        rows=tuple(i for i in range(8) if (mask>>i)&1)
        if all(mask>>(i|j)&1 for i,j in combinations(rows,2)):
            yield rows

@lru_cache(None)
def excess(rows,d,block=False):
    # Return 2**(N^2 * E_2) = exp(N^2 * E) as an exact rational.
    n=len(rows)
    a=[sum((x>>i)&1 for x in rows) for i in range(d)]
    order=sorted(range(d),key=lambda i: (i//3 if block else 0,-a[i]))
    bits=0
    before=n**n
    product=Fraction(1)
    for i in order:
        bits|=1<<i
        groups=Counter(x&bits for x in rows)
        after=prod(t**t for t in groups.values())
        product*=Fraction(before,after)**(2*a[i]-n)
        before=after
    assert before==1
    return product

def main():
    if not __debug__:
        raise RuntimeError("assertions required")
    fs=list(families())
    left=[f for f in fs if 7 in f]
    right=[f for f in fs if 0 in f]
    pairs=proper=improved=boundary=0
    for A in left:
        for B in right:
            C=tuple(sorted(set(A)|{7|(x<<3) for x in B}))
            assert len(C)==len(A)+len(B)-1
            assert all(i|j in C for i,j in combinations(C,2))
            known=excess(A,3)*excess(B,3)
            fixed=excess(C,6,True)
            optimum=excess(C,6)
            assert optimum>=fixed
            pairs+=1
            improved+=int(optimum>fixed)
            h=(len(A)-1)*(len(B)-1)
            if h:
                proper+=1
                # The analytic constant is 2K-1=(6/5)ln(8/3)-1.
                # A stronger, rational-product test replaces 1=ln e by ln(27/10)<1.
                # Also check the simpler lower bound (ln 2)/8 without this replacement.
                assert (fixed/known)**8 > 2**h
                assert (fixed/known)**5 * Fraction(27,10)**(5*h) >= Fraction(8,3)**(6*h)
            else:
                boundary+=1
                assert known==fixed==optimum
    bell=[1]
    for n in range(7):
        bell.append(sum(comb(n,k)*bell[k] for k in range(n+1)))
    cubes=(bell[7]-1,sum(comb(6,j)*(bell[j+1]-1) for j in range(6)))
    assert cubes==(876,2323)
    print("Note 56. Cube counts, ground set [6], with and without empty row:",*cubes)
    print("Note 57. Factors on [3], top full on left, bottom empty on right:",len(left),len(right))
    print("Pairs:",pairs,"nondegenerate:",proper,"degenerate:",boundary,"strict gains by sorting:",improved)
    print("PASS. Integer products and rational comparisons only.")
if __name__=="__main__":
    main()
