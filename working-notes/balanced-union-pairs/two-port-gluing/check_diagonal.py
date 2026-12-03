"""Check the diagonal tests even when only the three designated points are rare."""
from collections import Counter
from itertools import combinations
from check_tables import census


def check(n):
    stats=Counter()
    top=(1<<n)-1
    columns=[sum(1<<x for x in range(1<<n) if x & (1<<i)) for i in range(n)]
    for mask,weight,_ in census(n):
        if not mask>>top:
            continue
        m=mask.bit_count()
        cols=[mask & bits for bits in columns]
        score=[2*c.bit_count()-m for c in cols]
        for i,j in combinations(range(n),2):
            if score[i]>=0 or score[j]>=0 or cols[i]==cols[j]:
                continue
            stats['distinct rare pairs']+=weight
            diag=mask^(cols[i]^cols[j])
            length=diag.bit_count()
            diagscores=[2*(c&diag).bit_count()-length for c in cols]
            assert diagscores[i]==diagscores[j]==(score[i]+score[j])//2<0
            assert max(diagscores)>=0  # direct small-family check, not used as a general fact
            for k in range(n):
                if k in (i,j) or diagscores[k]<0 or score[k]>=0:
                    continue
                third=2*(cols[i]^cols[j]^cols[k]).bit_count()-m
                assert third==2*diagscores[k]-score[k] and third>=-score[k]>0
                stats['rare third-point witnesses']+=weight
                if score[i]!=score[j]:
                    continue
                patterns={sum(((row>>p)&1)<<s for s,p in enumerate((i,j,k)))
                          for row in range(1<<n) if mask>>row&1}
                assert set(range(1,8))<=patterns
                stats['equal-degree rare pair with rare witness']+=weight
                if mask & 1:
                    assert len(patterns)==8
                    stats['with empty set']+=weight
    print('signed diagonal',n,dict(stats),flush=True)


if __name__=='__main__':
    for n in range(2,6):
        check(n)
    # Equal-degree test with three genuinely rare points. The last three columns
    # are padding and make this a UC control with abundant points.
    for extra in (False,True):
        f={0,63}
        for i in range(3):
            singleton=(1<<i)|56
            f.update((singleton,singleton^(1<<(i+3)),(7^(1<<i))|56))
        if extra:
            f.add(56)
        assert all(x|y in f for x in f for y in f)
        m=len(f)
        d=sum(x&1!=0 for x in f)
        parity=sum(1 if (x&7).bit_count()%2 else -1 for x in f)
        assert 2*d<m and parity>=m-2*d and {x&7 for x in f}==set(range(8))
        assert (parity==m-2*d)==extra
        print('six-point control',sorted(f),'degree',d,'size',m,'signed triple sum',parity)
