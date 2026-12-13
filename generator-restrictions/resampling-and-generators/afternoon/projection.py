"""Note 58, Propositions 2 and 3. Exact powers on four labelled bits."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from glue import excess
from fractions import Fraction
from collections import Counter,defaultdict
from math import prod
from itertools import combinations

def cases():
    for mask in range(1,1<<16):
        rows=tuple(i for i in range(16) if mask>>i&1)
        if all(mask>>(i|j)&1 for i,j in combinations(rows,2)):
            yield rows

def split(rows,d):
    family=defaultdict(list)
    for x in rows:
        family[x>>d].append(x&((1<<d)-1))
    for F in family.values():
        missing=sum(d-x.bit_count() for x in F)
        if 1<<(2*missing)>len(F)**len(F):return {}
    return family

def main():
    if not __debug__:raise RuntimeError('assertions required')
    sets=equal=distinct=positive=one=unequal=0
    for rows in cases():
        sets+=1
        n=len(rows)
        U=split(rows,2)
        if len(U)>=2 and len(set(map(len,U.values())))==1:
            equal+=1
            B=tuple(sorted(U))
            f=n//len(B)
            marginal=Counter(x&3 for x in rows)
            q=max(sum(x>>i&1 for x in rows) for i in (2,3))
            info=Fraction(len(B)**n,prod(x**x for x in marginal.values()))
            assert info>=1
            distinct+=int(info>1)
            positive+=int(info>1 and q<n)
            assert excess(rows,4)>=excess(B,2)**(f*f)*info**(2*(n-q))
        U=split(rows,3)
        if len(U)==2:
            one+=1
            a,b=map(len,(U[0],U[1]))
            bound=Fraction(n**n,a**a*b**b)**n / 2**(4*a*b)
            unequal+=int(a!=b)
            assert excess(rows,4)>=bound>=1
            assert (bound>1)==(a!=b)
    print('Nonempty union-closed families on [4]:',sets)
    print('2+2 (at least two right rows):',equal,'dependent:',distinct,'positive correction:',positive)
    print('3+1 (both right rows):',one,'unequal sizes:',unequal)
    print('PASS. Exact integer powers of rational numbers.')
if __name__=='__main__':main()
