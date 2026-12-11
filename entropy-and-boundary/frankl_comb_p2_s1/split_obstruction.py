"""Look near the triangle power for a connected rank-three failure of both split bounds."""
import json,itertools
from audit_graph import B,close,cost
from tactics import split
base=[3,5,6,24,40,48,192,320,384]
def connected(g):
    mask=1
    for _ in range(9):
        for a in g:
            if a&mask:mask|=a
    return mask==511
def run():
    examined=0
    for misses in (1,2,3):
        for drop in itertools.combinations(base,misses):
            gs=set(base)-set(drop)
            for ids in itertools.combinations(range(9),3):
                t=sum(1<<i for i in ids)
                if t in close(gs) or not connected(gs|{t}):continue
                f=close(gs|{t})
                if not 64<=len(f)<128:continue
                examined+=1
                one=split(f,9,1,True)
                if one>=0:continue
                two=split(f,9,2,True)
                if two<0:
                    return dict(checked=examined,gens=sorted(gs|{t}),N=len(f),C=cost(f,9),B=B(len(f)),one=one,two=two)
    return dict(checked=examined)
print(json.dumps(run()))
