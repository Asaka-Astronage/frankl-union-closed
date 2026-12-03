"""Verify the actual branches of the biased-cube proof on all 1+2 direction diagrams."""
from collections import Counter
from itertools import product
from math import log2
from check_covers import h2


def masks(d, external):
    """Bits on own private witnesses, followed by ORs on the other witnesses."""
    top = 1 << d
    return [u | sum(1 << (d+k) for k, rule in enumerate(external)
                    if rule == top or u & rule) for u in range(top)]


def trace(a,b,left,right,d,e,prev,counts):
    # State holds complete subcubes a,b and positive-mass assigned words
    # left,right. All laws here are uniform on their assigned words.
    total=len(a[0]).bit_length()-1 + len(b[0]).bit_length()-1
    output={u|v for u in a[1] for v in b[1]}
    potential=0
    candidates=[]
    for side,(selected,opp,other,dirs) in enumerate((
            (left,b,right,prev[0]),
            (right,a,left,prev[1]))):
        for i in dirs:
            witness=1<<(i if side==0 else d+i)
            miss=sum(not v&witness for v in other[1])/len(other[1])
            potential+=miss
            q=sum(bool(u&(1<<i)) for u in selected[0])/len(selected[0])
            flags={bool(v&witness) for v in opp[1]}
            mode = 'masked' if flags=={True} else 'visible' if flags=={False} else (
                'biased' if abs(q-.5) > .125 else 'unread')
            candidates.append((('masked','visible','biased','unread').index(mode),
                               side,i,q,miss))
    counts['nodes']+=1
    if not candidates or min(candidates)[0]==3:
        assert log2(len(output)) + 1e-10 >= max(map(len,prev))
        assert potential <= (.5+.125)*total+1e-10
        return potential,0.
    mode,side,i,q,contribution=min(candidates)
    counts[('masked','visible','biased')[mode]]+=1
    laws=[left,right]
    axes=[a,b]
    dirs=[*prev]
    dirs[side]=tuple(k for k in dirs[side] if k!=i)
    expected=paid=0.
    children=[]
    for val,prob in enumerate((1-q,q)):
        if not prob:
            continue
        def take(pair):
            chosen=[(u,row) for u,row in zip(*pair) if ((u>>i)&1)==val]
            return tuple(zip(*chosen))
        branch_laws=laws.copy()
        branch_axes=axes.copy()
        branch_laws[side]=take(laws[side])
        branch_axes[side]=take(axes[side])
        branch={u|v for u in branch_axes[0][1] for v in branch_axes[1][1]}
        assert branch <= output
        children.append(branch)
        value,cost=trace(*branch_axes,*branch_laws,d,e,dirs,counts)
        expected+=prob*value
        paid+=prob*cost
    if mode==1 and len(children)==2:
        assert children[0].isdisjoint(children[1])
    assert abs(potential-contribution-expected)<1e-10
    paid+=1-h2(q)
    assert paid <= total-log2(len(left[0])*len(right[0]))+1e-10
    return potential,paid


def main(d,e):
    counts=Counter()
    for ma,mb in product(product(range(1+(1<<d)),repeat=e),
                         product(range(1+(1<<e)),repeat=d)):
        aw=masks(d,ma)
        bw0=masks(e,mb)
        bw=[((w % (1<<e))<<d) | (w>>e) for w in bw0]
        a=(tuple(range(1<<d)),aw)
        b=(tuple(range(1<<e)),bw)
        def laws(axis):
            for subset in range(1,1<<len(axis[0])):
                yield tuple(zip(*[(i,row) for i,row in zip(*axis) if subset>>i&1]))
        for left,right in product(laws(a),laws(b)):
            counts['input pairs']+=1
            trace(a,b,left,right,d,e,(tuple(range(d)),tuple(range(e))),counts)
    print('directions',d,e,'all masking diagrams and nonempty assigned subsets',dict(counts))


if __name__=='__main__':
    main(1,2)
