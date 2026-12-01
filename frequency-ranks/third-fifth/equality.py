"""Classify the low parts of equality families after the row-count theorem."""
from itertools import combinations, permutations
from math import comb

def classify(b):
    full=2**b-1;perms=list(permutations(range(b)))
    maps=[[sum(1<<p[i] for i in range(b) if x>>i&1) for x in range(full+1)] for p in perms]
    seen=set();labelled=0;types=0
    for c in combinations(range(1,full),b):
        rows=(*c,full)
        if any((x|y) not in rows for x,y in combinations(c,2)):continue
        cols=[tuple(x for x in rows if x&(1<<i)) for i in range(b)]
        if len(set(cols))<b or max(map(len,cols))!=b:continue
        labelled+=1
        if c not in seen:
            types+=1
            seen.update(tuple(sorted(m[x] for x in c)) for m in maps)
    assert labelled==len(seen)
    return comb(full-1,b),labelled,types
if __name__=='__main__':
    for b in range(2,6):print('low points, tested, labelled, orbits:',b,*classify(b))
