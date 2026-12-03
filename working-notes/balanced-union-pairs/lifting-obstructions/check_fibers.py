"""Exhaust physical tag pairs and forgotten-coordinate sets in the small census."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

sys.dont_write_bytecode=True
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'../fiber-entropy/finite-probes'))
from check_f1 import census, rows


def examine(f,i,j,weighted,counts):
    n=max(f).bit_length()
    cells=[[] for _ in range(4)]
    bits=[k for k in range(n) if k not in (i,j)]
    full=(1<<len(bits))-1
    for x in f:
        c=(x>>i&1)+2*(x>>j&1)
        cells[c].append(sum(((x>>k)&1)<<a for a,k in enumerate(bits)))
    D,A,B,H=cells
    a=len(A);h=len(H)
    assert len(D)==h and len(B)==a
    if not a:return
    for keep in range(1<<len(bits)):
        # All hidden coordinates must be fair for the small-h corollary.
        fair=all(2*sum((x>>k)&1 for c in cells for x in c)==2*(a+h)
                 for k in range(len(bits)) if not (keep>>k&1))
        hidden=full^keep
        ma=Counter(x&keep for x in A); mb=Counter(x&keep for x in B)
        outputs={u|v for u in ma for v in mb}
        assert len(outputs)<=h
        periods={z for z in range(1<<len(bits)) if not z&hidden and
                 all(z|u in ma for u in ma) and all(z|v in mb for v in mb)}
        dl=Counter(x&keep for x in D)
        assert set(dl)<=periods
        cover=min((sum(not(x>>k&1) for x in A+B) for k in range(len(bits))
                   if hidden>>k&1),default=2*a)
        MA=max(ma.values()); MB=max(mb.values())
        # Integer power form; also checks the weighted image-fiber inequality.
        for z,L in dl.items():
            rhs=1
            for x in A:rhs*=ma[(x&keep)|z]
            for y in B:rhs*=mb[(y&keep)|z]
            assert L**cover<=rhs<=(MA*MB)**a
            counts['00 fibers']+=weighted
        counts['projection settings']+=weighted
        if cover and max(dl.values())>1:counts['nontrivial covered settings']+=weighted
        if fair and h<a:
            assert cover>=a-h
            assert h**(a-h)<=len(periods)**(a-h)*(MA*MB)**a
            counts['hidden fair and sublinear side h<a (finite inequality)']+=weighted


if __name__=='__main__':
    for n in range(2,6):
        counts=Counter()
        for mask,w,_ in census(n):
            f=rows(mask)
            if max(f)!=(1<<n)-1:continue
            fair=[i for i in range(n) if 2*sum((x>>i)&1 for x in f)==len(f)]
            for i,j in combinations(fair,2):
                examine(f,i,j,w,counts)
        print('ground',n,dict(counts),flush=True)
