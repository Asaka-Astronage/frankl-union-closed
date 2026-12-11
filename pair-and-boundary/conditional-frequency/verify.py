"""Exact witnesses, rational comparisons, and an independent small all-partitions check."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from pathlib import Path
import gzip
import json
import math

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[3]

def lower_log2(x, denominator=10000):
    # Find a rational lower bound and certify it using positive integers.
    i=math.floor(math.log2(x)*denominator)
    while x.numerator**denominator < (x.denominator**denominator << i):
        i-=1
    return Q(i,denominator)

def threshold(p, exponent):
    b=Q(3,4)-p
    z=2*p-Q(3,4)
    q=1-2*p
    phi_lo=Q(1618033988,10**9)
    assert (2*phi_lo-1)**2<5
    loss_hi=1-phi_lo*(1-p)
    L=lower_log2(1/p)
    M=lower_log2(q/z)
    assert loss_hi*(exponent-L)<2*b*b*M
    est=float(-math.log2(p)+2*b*b*math.log2(q/z)/(1-(1+math.sqrt(5))/2*(1-p)))
    return dict(p=str(p),excluded_logN_through=exponent,threshold_estimate=est,
                entropy_lower=str(L),transfer_log_lower=str(M),loss_upper=str(loss_hi))

def projection_check(rows,n):
    checked=positive=0
    for V in range(1<<n):
        counts=Counter(a&V for a in rows)
        M0=0
        for a in rows:
            if not a&V: M0|=a
        for a in rows:
            assert counts[0]<=counts[a&V]*(1<<(a&M0).bit_count())
        checked+=1
        positive+=any(counts[0]>v for v in counts.values())
    return dict(rows=len(rows),partitions=checked,positive=positive)

def star_rows(t):
    triples=list(combinations(range(t),3))
    stars=[sum(1<<k for k,T in enumerate(triples) if i in T) for i in range(t)]
    l=len(triples)
    D=(1<<l)-1
    E=D<<l
    x=1<<(2*l)
    y=x<<1
    count00=(2*t)//3
    rows={0,D|E|x|y}
    rows.update(x|D|(s<<l) for s in stars)
    rows.update(y|E|s for s in stars)
    rows.update(s|(s<<l) for s in stars[:count00-1])
    return rows,2*l+2

def archive_check():
    file=HERE.parent/'yang-zhang/cap-equal-s005.json.gz'
    with gzip.open(file,'rt') as inp: data=json.load(inp)
    p,r,a=map(Q,(data['p'],data['middle_live'],data['ambiguous']))
    s=1-p
    # Tuple positions are history flags followed by the sampled bit.
    middle={(0,0):s,(0,1):s*(1-r)/r,(1,1):1-s/r}
    f=p-a/2
    low={(0,0,0):s-a/2,(1,0,0):a/2,(1,0,1):a/2,(0,1,1):f/2,(1,1,1):f/2}
    pair={(0,0):Q(1,4),(1,0):Q(3,4)-p,(0,1):Q(3,4)-p,(1,1):2*p-Q(3,4)}
    for law in (middle, low, pair):
        assert sum(law.values())==1 and min(law.values())>0
        assert all(tuple(i|j for i,j in zip(A,B)) in law for A,B in product(law,repeat=2))
        assert max(sum(w*A[i] for A,w in law.items()) for i in range(len(next(iter(law)))))<=p
    def post(law):
        groups=Counter()
        for h in {row[:-1] for row in law}:
            total=sum(v for row,v in law.items() if row[:-1]==h)
            groups[law.get((*h,0),0)/total]+=total
        return groups
    assert post(middle)=={0:1-s/r,r:s/r}
    assert post(low)=={0:f,Q(1,2):a,1:s-a/2}
    wmin=min(middle.values())*min(low.values())*min(pair.values())
    k=32
    intersection=math.comb(k-2,2)
    assert wmin*(1<<intersection)>=(16<<k)
    guard_cap=Q(15,16)*Q(4,k)+Q(1,16)
    assert guard_cap<p
    return dict(archive_p=str(p),r=str(r),ambiguous=str(a),minimum_visible_atom=str(wmin),
                guard_index_count=k,common_guard_bits=intersection,guard_cap=str(guard_cap))

def check_core_recovery(rows,x,y):
    X=[A for A in rows if A>>x&1 and not A>>y&1]
    both=[A for A in rows if A>>x&1 and A>>y&1]
    if not both: return
    core=both[0]
    for C in both: core &= C
    profiles={}
    for A in X:
        up=frozenset(C for C in both if not A&~C)
        assert profiles.setdefault(up,A&~core)==A&~core
        for C in both:
            assert (A|C) in up

def test_profiles():
    from search import closure
    from itertools import combinations
    checked=0
    # Each closed family with n=3 is obtained among these generator lists.
    families={frozenset(closure([a for a in range(1,8) if mask>>(a-1)&1],e))
              for mask in range(128) for e in (0,1)}
    for rows in families:
        for x,y in combinations(range(3),2):
            check_core_recovery(rows,x,y)
            checked+=1
    return checked

def main():
    # h(31/256) > (3/2)h(1/16), exponentiated after clearing denominators.
    assert 256**512 * 15**720 > (31**31*225**225)**2 * 16**768
    tests=[threshold(Q(v),e) for v,e in [('0.3851',185),('0.3852',179),('0.39',58)]]
    p=Q(3852,10000)
    edge=lower_log2(1/p)-4*(Q(1,4)+2*p-Q(3,4))
    assert 385+edge>2*500*p
    assert 3**200<2**317
    nondyadic_bound=2*(310+Q(5,3))-(310+Q(317,200))+edge
    assert nondyadic_bound>2*405*p>312
    # Simple twin-free sparse L4 counterexample.
    chain=[0,1,3,7,15]
    E=sum(((a^(1<<i)) in chain) for a in chain for i in range(4) if a>>i&1)
    assert E==4 and sum(a.bit_count() for a in chain)==10 and 5**5<2**12
    t=300
    N=2*t+1+(2*t)//3
    pmax=Q(t+7,N)
    assert pmax<Q(3851,10000) and 4*((2*t)//3)<=N and 2*(t-2)>(N-1).bit_length()
    assert (N-1)*2*math.comb(t-1,2) > (N.bit_length()+1)*N
    small,n=star_rows(4)
    # Per-partition row tests include arbitrary splits of the two blocks.
    all_v=projection_check(small,n)
    # Materialize the incidence design at a second size, independently count columns and edges.
    m=12
    rows,rank=star_rows(m)
    deg=[sum((a>>h)&1 for a in rows) for h in range(rank)]
    cols=[tuple(a for a in rows if (a>>h)&1) for h in range(rank)]
    assert len(set(cols))==rank and max(deg)==m+7
    assert all(a^(1<<h) not in rows for a in rows for h in range(rank))
    cross_x=[A for A in rows if A>>(rank-2)&1]
    cross_y=[A for A in rows if A>>(rank-1)&1]
    assert {A|B for A in cross_x for B in cross_y}=={(1<<rank)-1}
    assert min((A&B).bit_count() for A in rows for B in rows if A and B)>=2*(m-2)
    from search import two_blocks
    for k in (5,6):
        family=two_blocks(k)
        assert all((A|B) in family for A in family for B in family)
    q=[Q(1,4),Q(3649,10000),Q(3649,10000),Q(202,10000)]
    r=[sum(a*b for i,a in enumerate(q) for j,b in enumerate(q) if i|j==k) for k in range(4)]
    loss=math.log2(Q(3851,202))
    out=dict(thresholds=tests,exact_boundary_union=list(map(str,r)),equal_pair_input_loss_bits=loss,
             sparse_edge_deficit_lower=str(edge),nondyadic_twice_mean_lower=str(nondyadic_bound),chain=dict(masks=chain,E=E,C=14,B=12),
             uniform_relaxation=dict(t=t,N=N,ground=2*math.comb(t,3)+2,
                                     pmax=str(pmax),pair_p=str(Q(t+1,N)),both=str(Q(1,N)),
                                     overlap_lower=2*(t-2),min_conditional_entropy=math.log2(t+1)),
             small_projection_check=all_v,core_profile_checks=test_profiles(),archive=archive_check())
    (HERE/'checks.json').write_text(json.dumps(out,indent=2)+'\n')

if __name__=='__main__':
    main()
