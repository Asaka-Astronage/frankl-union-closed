"""Ordered stages in existing labelled catalogues and in the reduced pair table."""
from collections import Counter
from functools import cache
from itertools import combinations, permutations, product
from pathlib import Path
import sys
from check_levels import verify, gap
from check_sorting import sorting_graph, hall

WORK=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(WORK / 'rank-barrier'))
from check_channels import small_pairs
sys.path.insert(0,str(WORK / 'atom-representatives'))
from check_fibres import census, six, closed_families, cells, rows


@cache
def check(a,b,points):
    counts=Counter()
    counts['arm pairs']=1
    mask=sum(points)
    for i,k in permutations(points,2):
        if any((x&k) and not (x&i) for x in a) or any((y&i) and not (y&k) for y in b):
            continue
        tails=[t for t in points if t!=i and t!=k]
        left=tuple(((x&(i|k)).bit_count(),)+tuple(int(bool(x&t)) for t in tails) for x in a)
        right=tuple((2-(y&(i|k)).bit_count(),)+tuple(int(not (y&t)) for t in tails) for y in b)
        if len({x[0] for x in left})<3 or len({x[0] for x in right})<3:
            continue
        _,_,delta,j=verify(left,right)
        assert j==len({(x|y)&mask for x,y in product(a,b)})
        g=sorting_graph(left,right)
        counts['full three-stage orders']+=1
        counts['with illegal swaps']+=sum(map(len,g.values()))<len(a)*len(b)
        counts['without perfect legal matching']+=not hall(g)
        counts['with CDF mismatch']+=delta>1e-9
    return counts


def physical(n):
    full=(1<<n)-1
    if n==6:
        fam=((tuple(rows(f)),w) for f,w,_ in six() if all(2*sum(x>>i&1 for x in rows(f))==f.bit_count() for i in range(n)))
    elif n==5:
        fam=((tuple(rows(f)),w) for f,w,_ in census(n) if f>>full)
    else:
        fam=((f,1) for f in closed_families(n) if full in f)
    counts=Counter()
    for f,w in fam:
        counts['families']+=w
        fair=[1<<i for i in range(n) if 2*sum(x>>i&1 for x in f)==len(f)]
        for i,k in combinations(fair,2):
            _,a,b,h=cells(f,i,k)
            if not a:
                continue
            assert len(a)==len(b)
            points=tuple(1<<t for t in range(n) if 1<<t not in (i,k))
            c=check(a,b,points)
            for name,value in c.items():
                counts[name]+=w*value
            counts['negative fair tag pair']+=w*(len(h)<len(a))
    print('physical',n,dict(counts),flush=True)


def local_grids():
    for q,r in [(3,3),(4,2),(8,1)]:
        points=(q-1)*r
        words=list(product(range(q),repeat=r))
        from check_completion import prefix
        masks=[(prefix(1,q,x),prefix(1,q,tuple(q-1-i for i in x),True)) for x in words]
        counts=Counter()
        for p in range(1<<points):
            free=[k for k in range(r) if p & (((1<<(q-1))-1)<<(k*(q-1)))==0]
            if not free:
                continue
            # Every pair of original rows in this full-grid control has all free directions.
            for i,x in enumerate(words):
                for j,y in enumerate(words):
                    mx,my=masks[i][0],masks[j][1]
                    counts['root pairs with untouched block']+=1
                    holes=(~(mx|my))&((1<<points)-1)
                    for k in free:
                        run=(holes>>(k*(q-1)))&((1<<(q-1))-1)
                        assert run==(max(0,(1<<y[k])-(1<<x[k])))
                    if all(y[k]==x[k]+1 and x[k]>0 and y[k]<q-1 for k in free):
                        counts['one interior missing point on every free chain']+=1
            outputs=set()
            for z in product(range(q),repeat=len(free)):
                x=tuple(z[free.index(k)] if k in free else 0 for k in range(r))
                for u in product(range(q),repeat=len(free)):
                    y=tuple(u[free.index(k)] if k in free else 0 for k in range(r))
                    outputs.add(gap(x,y))
            assert len(outputs)==(1+q*(q-1)//2)**len(free)
        print('projected grids',q,r,dict(counts))


if __name__=='__main__':
    local_grids()
    for n in range(2,7):
        physical(n)
    counts=Counter()
    for m in range(2,9):
        for a,b,n in small_pairs(m):
            counts.update(check(a,b,tuple(1<<i for i in range(n))))
    print('reduced <=7 points, 2..8 rows per arm',dict(counts))
