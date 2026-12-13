"""Note 58. Exhaustive exact checks using glue.py in this directory."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from glue import families,excess
from fractions import Fraction
from collections import Counter
from math import comb

def filters(A):
    # Increasing integer order is a linear extension of inclusion.
    if not A:
        yield ()
        return
    t=A[-1]
    for F in filters(A[:-1]):
        if all(x&t!=x for x in F):
            yield F
        yield F+(t,)

def main():
    if not __debug__:
        raise RuntimeError("assertions required")
    fs=list(families())
    right=[B for B in fs if 0 in B]
    count=Counter()
    sample=None
    for A in fs:
        if 7 not in A:continue
        a=len(A)
        if any(sum(x>>i&1 for x in A)*2<a for i in range(3)):continue
        count['A']+=1
        for F in filters(A):
            f=len(F)
            if f==0 or f==a:continue
            missing=sum(3-x.bit_count() for x in F)
            if 2**(2*missing)>f**f:continue
            assert all(x|y in F for x in F for y in A)
            count['AF']+=1
            if a==8:count['cube']+=1
            if any(x|1<<i not in F for x in F for i in range(3)):
                count['relative_only']+=1
                if sample is None:sample=(A,F)
            for B in right:
                b=len(B)
                n=a+f*(b-1)
                C=tuple(sorted(set(A)|{x|(y<<3) for x in F for y in B}))
                assert len(C)==n
                assert all(x|y in C for x in C for y in C)
                bound=Fraction(n,f)**(f*(b-1)*n)/b**(f*b*(n-f))
                if b>1:assert bound>1
                known=excess(B,3)**(f*f)
                fixed=excess(C,6,True)
                best=excess(C,6)
                assert best>=fixed>=known*bound
                count['pairs']+=1
                count['nondegenerate']+=int(b>1)
                count['strict_sort']+=int(best>fixed)
                count['sharp']+=int(b>1 and fixed==known*bound)
                count['sharp_best']+=int(b>1 and best==known*bound)
    print("3+3 labelled coordinates. A has top 7. Proper nonempty F, B contains 0.")
    for name in ('A','AF','cube','relative_only','pairs','nondegenerate','strict_sort','sharp','sharp_best'):
        print(name,count[name])
    print('Example A, F (if any) where F is only relatively upward closed:',sample)
    print('PASS. Exact rational comparisons, including the logarithmic correction.')
if __name__=='__main__':main()
