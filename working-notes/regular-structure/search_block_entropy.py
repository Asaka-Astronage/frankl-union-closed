"""Exact entropy comparisons on small coordinate blocks under p_A+p_B <= 1."""
from collections import Counter
from itertools import product
from math import prod,log2
import sys

def supports(d):
    out=[]
    for m in range(1,1<<(1<<d)):
        s=[i for i in range(1<<d) if m>>i&1]
        if all(m>>(i|j)&1 for i in s for j in s):
            out.append((tuple(s),tuple(sum(i>>j&1 for i in s) for j in range(d))))
    return out

def solve(d):
    fs=supports(d);count=0;minimum=(2,None);den=300;best=den
    for ai,(a,pa) in enumerate(fs):
        for b,pb in fs[ai:]:
            n=len(a)*len(b)
            if n==1 or any(x*len(b)+y*len(a)>n for x,y in zip(pa,pb)):continue
            count+=1
            out=Counter(x|y for x in a for y in b)
            mult=prod(v**v for v in out.values())
            assert n**(2*n)>mult**3
            h=1-log2(mult)/(n*log2(n))
            if h<minimum[0]:minimum=(h,(a,b))
            # Each step is certified by integer powers; printing a grid is diagnostic.
            while n**(n*(den-best))<mult**den:best-=1
    print('d, nonempty UC supports, eligible unordered nontrivial pairs:',d,len(fs),count,flush=True)
    print('certified entropy >= k/300 times log2(ab):',best,'minimal ratio diagnostic / witness:',minimum,flush=True)
if __name__=='__main__':solve(int(sys.argv[1]))
