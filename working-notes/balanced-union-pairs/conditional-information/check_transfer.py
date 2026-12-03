"""Check simultaneous trace capacity for five inputs and the finite information inequality."""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from functools import cache
from itertools import product
from math import log, log2
from check_cuts import (EPS, bits, closed_families, entropy, plus_div, predicted,
                        slices, submasks, trace_entropy)


@cache
def five(f,p,t):
    table=slices(f,p,t)
    best={0:1}
    counts=Counter({0:1})
    weights=Counter(x&t for x in f)
    for _ in range(5):
        nxt={}
        multiplicities=Counter()
        for a, size in best.items():
            for b,patterns in table.items():
                z=a|b
                nxt[z]=max(nxt.get(z,0),size*len(patterns))
                multiplicities[z]+=counts[a]*weights[b]
        best,counts=nxt,multiplicities
    assert all(v <= (1<<(4*p.bit_count()))*len(table[z]) for z,v in best.items())
    c = p.bit_count()-trace_entropy(f,p|t)+trace_entropy(f,t)
    val=entropy(counts.values())
    assert val <= log2(len(f))-p.bit_count()+5*c+EPS
    return val


for n in range(1,4):
    full=(1<<n)-1
    families=list(closed_families(n))
    out=Counter()
    for f in families:
        for p in submasks(full):
            for t in submasks(full^p):
                five(f,p,t)
                out['five-input cuts']+=1
    for a,b in product(families,repeat=2):
        if len(a)!=len(b) or len(a)<2:
            continue
        size=len(a)
        counts_a={i:sum(bool(x&i) for x in a) for i in bits(full)}
        counts_b={i:sum(bool(x&i) for x in b) for i in bits(full)}
        if max(72*(counts_a[i]+counts_b[i]-size) for i in bits(full))>size:
            continue
        out['equal-sized admissible pairs']+=1
        target={x|y for x,y in product(a,b)}
        for p in submasks(full):
            k=p.bit_count()
            ell=log2(size)
            g=log2(len(target))-k
            for t in submasks(full^p):
                raw=[k-trace_entropy(f,p) for f in (a,b)]
                cond=[k+trace_entropy(f,t)-trace_entropy(f,p|t) for f in (a,b)]
                residual=[trace_entropy(f,p|t)-trace_entropy(f,p) for f in (a,b)]
                for arm, deg, c, d, r in zip((a,b),(counts_a,counts_b),cond,raw,residual):
                    low=sum(i for i in bits(t) if 8*deg[i]<=size)
                    assert five(arm,p,low)+EPS>=1.8*trace_entropy(arm,low)
                    assert r<=9*(g+sum(cond))+5*(ell-k+5*c)/9-c+d+EPS
                    out['per-arm transfer checks']+=1
                if t==(full^p):
                    assert 4*(ell-k)<=81*g+89*sum(cond)+EPS
                    out['all complementary cuts']+=1
                epsilon=max(0.,max((counts_a[i]+counts_b[i])/size-1 for i in bits(full)))
                delta=2/3-2**(-2/3)-epsilon/2
                budget=g+sum(raw)
                ca={}
                prefix=p
                for i in bits(t):
                    ca[i]=trace_entropy(a,prefix|i)-trace_entropy(a,prefix)
                    prefix|=i
                for order in permutations(bits(t)):
                    hits=0
                    lhs=0.
                    prefix=p
                    for i in order:
                        cb=trace_entropy(b,prefix|i)-trace_entropy(b,prefix)
                        hits+=ca[i]+EPS>=2/3 and cb+EPS>=2/3
                        lhs+=plus_div(predicted(b,prefix,i,0.5),2**(-max(0.,ca[i])))
                        prefix|=i
                    assert lhs/2<=budget+EPS
                    if delta>0:
                        assert hits*delta**2<=2*log(2)*budget+EPS
                    out['ordered overlap checks']+=1
                    out['positive overlap']+=bool(hits)
    print(n,dict(out),flush=True)
assert 6**6 < 16*5**5 and Fraction(1,4)<Fraction(8,27)

# Compare tracewise meet counts with both of the one-mask bounds, with exact rationals.
for n in (1,2,3):
    data=(1<<n)-1
    out=Counter()
    first=None
    for a,b in product(closed_families(n),repeat=2):
        j={x|y for x in a for y in b}
        for p in submasks(data):
            for t in submasks(data^p):
                la,rb,jz=(slices(f,p,t) for f in (a,b,j))
                volume=1<<p.bit_count()
                basic,refined,largest={},{},{}
                for s,ls in la.items():
                    for v,rs in rb.items():
                        z=s|v
                        meet={x&y for x in ls for y in rs}
                        largest[z]=max(largest.get(z,0),len({x|y for x in ls for y in rs}))
                        term=Fraction(len(ls)*len(rs),len(meet))
                        basic[z]=max(basic.get(z,0),len(ls)*len(rs))
                        refined[z]=max(refined.get(z,0),term)
                        assert term<=len(jz[z])
                initial=Fraction(sum(basic.values()),volume)
                baseline=initial
                for left,right in ((a,b),(b,a)):
                    masks={y&p for y in right if y&t==0}
                    if masks:
                        down={w for v in masks for w in submasks(v)}
                        baseline=max(baseline,Fraction(len({x&(p|t) for x in left})*len(masks),len(down)))
                gain=sum(refined.values())>baseline
                out['cuts']+=1
                extra=sum(map(len,jz.values()))-sum(largest.values())
                out['more private words from multiple input pairs']+=extra>0
                fair=(len(a)==len(b) and all(sum(bool(x&i) for x in a+b)==len(a) for i in bits(data)))
                if extra and fair and p and t and 'example' not in out:
                    out['example']=1
                    print('strict multi-pair, exactly balanced arms',n,a,b,p,t,sum(largest.values()),
                          sum(map(len,jz.values())),flush=True)
                out['improve over two fixed-mask directions and product']+=gain
                if gain and first is None and t and p:
                    first=(a,b,p,t,str(baseline),str(sum(refined.values())),sum(map(len,jz.values())))
    print('tracewise meet',n,dict(out),'first nonempty cuts',first,flush=True)
