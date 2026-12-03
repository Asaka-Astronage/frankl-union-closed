"""Seven physical points. Exhaust possible single extra columns over its fixed public counts."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product


def example():
    tags=3
    W=12
    ids=112
    D={ids|w for w in (0,4,8,12)}
    A=D|{ids^16}
    B={ids|12,ids|8,ids|4,(ids^32)|8,(ids^64)|4}
    shells=(D,A,B,D)
    f={r|tag for tag,c in enumerate(shells) for r in c}
    assert all(x|y in f for x,y in combinations_with_replacement(f,2))
    degrees=[sum(v>>i & 1 for v in f) for i in range(7)]
    pairs=[sum((v>>i)&(v>>j)&1 for v in f) for i,j in combinations(range(7),2)]
    M={x|y|tags for x in A for y in B}
    assert len(M)==3 and min(pairs)==4 and degrees==[9]*4+[17]*3
    print('seven points masks',sorted(f),'degrees',degrees,'minimum overlap',min(pairs),
          'h,a,j,physical mixed',4,5,1,len(M))
    return Counter(v&(tags|W) for v in f)


def one_column(weights):
    public=sorted(weights)
    repeats=[key for key in public if weights[key]>1]
    totals=Counter()
    degrees=Counter()
    for ones in product(*(range(weights[key]+1) for key in public)):
        totals['assignments']+=1
        yes={x for x,c in zip(public,ones) if c>0}
        no={x for x,c in zip(public,ones) if c<weights[x]}
        # The original spectral profile is fixed; for one added point, these
        # two supports describe all projected joins including cross-layer joins.
        if any(x|y not in no for x,y in combinations_with_replacement(no,2)):
            continue
        if any(x|y not in yes for x in yes for y in public):
            # y may be in either layer; the result always has the point.
            continue
        deg=sum(ones)
        totals['closed']+=1
        totals['closed_fair']+=deg*2==sum(weights.values())
        if any(x in yes and x in no for x in repeats):
            degrees[deg]+=1
    assert totals['assignments']==110592
    assert min(degrees)>9 and totals['closed_fair']==4
    print('all single-column count profiles',dict(totals),'splitting profiles by degree',dict(sorted(degrees.items())))


if __name__=='__main__':
    one_column(example())
