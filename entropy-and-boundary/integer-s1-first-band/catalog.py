"""Rebuild every saved family as a Python integer, including both bottom choices."""
from collections import Counter
from pathlib import Path
import sys

def audit(n,folder):
    V=1<<n
    one=[((1<<V)-1)//((1<<(1<<i))+1)<<(1<<i) for i in range(n)]
    counts=Counter()
    rows=set()
    for suffix in ('txt','sample'):
        for line in (folder/f'{n}.{suffix}').read_text().splitlines():
            mode,N,e,gap,other,*G=map(int,line.split())
            assert G==sorted(set(G)) and all(0<x<V for x in G)
            f=1
            for x in G:
                assert not ((f>>x)&1)
                t=f
                for i in range(n):
                    if x>>i&1:t=(t&one[i])|((t&~one[i])<<(1<<i))
                f|=t
            assert f.bit_count()==N and f&1
            def cost(F):
                return sum((F&m).bit_count()+(((F&m)>>(1<<i))&F).bit_count() for i,m in enumerate(one))
            assert e==n*N-cost(f) and gap==V//4+N-e>=0
            assert other==cost(f^1)-(n-1)*(N-1)+V//4>=0
            if suffix=='sample' and mode==0:assert N==84<<(n-9) and not gap
            if suffix=='sample' and mode in (3,4,5):
                if mode==5 and n>=13:assert len(G)==13 and all(a.bit_count()==4 for a in G)
                assert all((a&b).bit_count()<=1 for a in G for b in G if a!=b)
            if suffix=='txt':
                assert tuple(G) not in rows and gap<=4
                rows.add(tuple(G))
                cols=[tuple(j for j,g in enumerate(G) if (g>>i)&1) for i in range(n)]
                loss=n-len(set(cols)-{()})
                counts[gap,loss]+=1
                if not gap:assert loss in (2,3)
                if loss>=2:
                    # Two size-preserving projections. Track actual costs and the residual head deficit.
                    removed=set()
                    for i,c in enumerate(cols):
                        if not c or c in cols[:i]:removed.add(i)
                        if len(removed)==2:break
                    D=f
                    for i in removed:D=(D&~one[i])|((D&one[i])>>(1<<i))
                    assert D.bit_count()==N
                    # A doubled column loses precisely its nondeletable incidences
                    # after contraction. Measure each step separately.
                    D=f;drop=0
                    for i in sorted(removed):
                        D=(D&~one[i])|((D&one[i])>>(1<<i))
                        v=cost(f)-cost(D)
                        assert v>=drop
                        drop=v
                    assert gap==drop+(V//4-N-((n-2)*N-cost(D)))
                    if not gap:assert not drop and N>=V//8
    stats=list(map(int,(folder/f'{n}.log').read_text().split()))
    assert stats[0]==n and sum(v for (g,l),v in counts.items() if g==0)==stats[4]
    assert len(rows)==stats[4]+stats[5]
    return counts

if __name__=='__main__':
    z=Counter()
    for n in range(10,21):z.update(audit(n,Path(sys.argv[1])))
    absent=Counter(int(line.split()[4]) for p in Path(sys.argv[1]).glob('*.txt') for line in p.read_text().splitlines())
    assert [absent[i] for i in range(5)]==[0,23,401,748,508]
    print('Catalog by (gap, lost columns)',sorted(z.items()))
