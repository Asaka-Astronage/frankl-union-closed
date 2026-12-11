"""Probe products of triangles and an edge-generated block with one genuine triple."""
from itertools import combinations
import json
from audit_graph import B,cost,close
from tactics import split
def search(k):
    pairs=[3,5,6,9,10,12]
    n=3*k+4
    triangle_edges=[a<<(3*j) for j in range(k) for a in (3,5,6)]
    tested=0
    for h in range(64):
        gs=[a for j,a in enumerate(pairs) if h>>j&1]
        for t in (7,11,13,14):
            if t in close(gs):continue
            spec=triangle_edges+[a<<(3*k) for a in gs+[t]]
            f=close(spec)
            if not (1<<(n-3))<=len(f)<(1<<(n-2)) or max(f)!=(1<<n)-1:continue
            tested+=1
            one=split(f,n,1,True)
            two=split(f,n,2,True)
            if max(one,two)<0:
                return dict(tested=tested,obstruction=spec,N=len(f),one=one,two=two)
    return dict(tested=tested,obstruction=None)
if __name__=='__main__':
    print(json.dumps({k:search(k) for k in (2,3)}))
