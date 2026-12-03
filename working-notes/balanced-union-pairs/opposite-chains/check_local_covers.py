"""Check Boolean semilattices meeting a flat grid, including cubes extending outside it."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import sys
from check_completion import prefix
WORK=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(WORK / 'semilattice-covers'))
from check_covers import cubes


def subsets(xs):
    for k in range(len(xs)+1):
        yield from combinations(xs,k)


def investigate(q,d):
    block=(1<<(q-1))-1
    full=(1<<((q-1)*d))-1
    left=tuple(prefix(1,q,x) for x in product(range(q),repeat=d))
    mixed=tuple(sorted({x|(full^y) for x,y in product(left, repeat=2)}))
    counts=Counter()
    for fam,rate in [(left,2),(mixed,4)]:
        masks=tuple(cubes(fam))
        for axes in subsets(range(d)):
            mask=sum(block<<(j*(q-1)) for j in axes)
            for fixed in {x&~mask for x in fam}:
                plane=sum(1<<j for j,x in enumerate(fam) if x&~mask==fixed)
                for m in masks:
                    assert (m&plane).bit_count()<=rate**len(axes)
                    counts['cube/flat intersections']+=1
                    counts['cube crosses flat']+=bool(m&plane) and bool(m&~plane)
    if q>=6:
        z=prefix(1,q,(1,)*d) | (full^prefix(1,q,(q-2,)*d))
        above=tuple(w for w in mixed if w&z==z)
        assert len(above)==(1+(q-2)*(q-3)//2)**d
        counts['rows above interior root']=len(above)
        # Directly check that two points per remaining hole are shattered.
        points=sum(6<<(j*(q-1)) for j in range(d))
        assert len({w&points for w in above})==4**d
        counts['maximum cube above root']=max(m.bit_count() for m in cubes(above))
    print('cover control',q,d,dict(counts))


if __name__=='__main__':
    for q,d in [(3,2),(4,1),(6,1),(7,1),(8,1)]:
        investigate(q,d)
