"""Enumerate size-layer certificates up to five coordinates, including both empty-set conventions."""
from collections import Counter
from enum_small import iso_classes

def passes(F,n):
    ok=[False]*3
    for x in range(n):
        left=[a for a in F if not a>>x&1]
        right=[b for b in F if b>>x&1]
        if not left: return [True]*3
        if len(right)<len(left): continue
        cs=[Counter() for _ in ok]
        for a in left:
            for b in right:
                z=a|b
                cs[0][z]+=1
                cs[1 if (a^b).bit_count()>=4 else 2][z]+=1
        for i,c in enumerate(cs):
            M=[0]*(n+1); E=[0]*(n+1)
            for z,r in c.items():
                j=z.bit_count(); M[j]+=r; E[j]+=r*r
            ok[i] |= sum(-(-m*m//e) for m,e in zip(M,E) if e)>=len(left)
        if all(ok): break
    return ok

for n,expected in [(3,(36,9,36)),(4,None),(5,(29326,17321,29319))]:
    counts=[0]*3; tested=0
    for fam in iso_classes(n):
        if len(fam)==1: continue
        for F in (fam,fam-{0}):
            tested+=1
            counts=[a+b for a,b in zip(counts,passes(F,n))]
    assert counts[0]==tested and (expected is None or tuple(counts)==expected)
    print(n,tested,*counts,flush=True)
