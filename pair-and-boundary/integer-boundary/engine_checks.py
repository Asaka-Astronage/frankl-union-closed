"""Check the algebra behind pruning and layer identities on all small orbits."""
from collections import Counter
import itertools
import json
from pathlib import Path
from structural import rows,children,cost,bound,phi,slice_i
from layers import histogram

def run():
    out=Counter()
    for n in range(2,6):
        for mask,gap,_ in json.loads(Path(f'census{n}.json').read_text())['rows']:
            f=frozenset(rows(mask))
            assert cost(f,n)-bound(len(f))==gap
            W=histogram(n,f) if 0 in f else None
            pairs=0
            def updegree(a,g,m):
                return sum((a|1<<i) not in g for i in range(m) if not a>>i&1)
            for a in f:
                bad=[1<<i for i in range(n) if not a>>i&1 and (a|1<<i) not in f]
                pairs+=sum((a|i|j) not in f for i,j in itertools.combinations(bad,2))
            if W:
                assert W[2]==pairs
                out['layer2_checked']+=1
            for i in range(n):
                l,h=slice_i(f,i)
                u=l|h;common=l&h
                at_risk=sum(updegree(a,h,n-1) for a in common)
                e=n*len(f)-cost(f,n)
                eu=(n-1)*len(u)-cost(u,n-1)
                assert e-len(f)-eu<=at_risk-2*len(common)
                # First rising step, before iterating through the remaining coordinates.
                cross=sum((b^1<<j) in l-h for b in h-l for j in range(n-1) if b>>j&1)
                assert cost(u,n-1)+cost(common,n-1)+len(h)+len(common)-cross==cost(f,n)
                out['pivot_and_merge_checked']+=1
            out['families_checked']+=1
    Path('engine_checks.json').write_text(json.dumps(out,indent=1)+'\n')
if __name__=='__main__':run()
