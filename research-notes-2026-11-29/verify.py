"""Direct checker: ordinary Python frozensets and all unordered pairs of rows."""
import argparse
import itertools
import json
from pathlib import Path

def materialize(blocks, types):
    out=set()
    limits=list(itertools.accumulate([0,*blocks]))
    for row in types:
        choices=[itertools.combinations(range(limits[j]+1,limits[j+1]+1),v) for j,v in enumerate(row)]
        out.update(frozenset(itertools.chain.from_iterable(p)) for p in itertools.product(*choices))
    return out

def inspect(f):
    u=sorted(set.union(set(),*f))
    stages=[]
    while f:
        count=[sum(x in a for a in f) for x in u]
        stages.append((len(f),count))
        d={a|b for a,b in itertools.combinations(f,2)}
        assert d<=f
        assert d=={b for b in f if any(a<b for a in f)}
        f=d
    return stages

def dump(f):
    labels=sorted(frozenset.union(*f))
    stats=inspect(f)
    for i,(n,c) in enumerate(stats):
        print(i,n,c)
    popular=[{x for x,v in zip(labels,c) if 2*v>=n} for n,c in stats]
    if len(stats)>1:
        c=stats[1][1]; leaders={x for x,v in zip(labels,c) if v==max(c)}
        print('P1',sorted(popular[0]&popular[1]),'P2',sorted(popular[0]&leaders),'P3',sorted(set.intersection(*popular)))
    return stats

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('file'); args=ap.parse_args()
    obj=json.loads(Path(args.file).read_text())
    if 'types' in obj: f=materialize(obj['blocks'],obj['types'])
    else: f={frozenset(row) for row in obj['members']}
    dump(f)
