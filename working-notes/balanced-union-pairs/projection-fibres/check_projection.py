"""Exhaustive checks of trace counts, entropy bounds and local equality fibres."""
from collections import Counter
from itertools import combinations, product
from math import log2
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / '../fiber-entropy/finite-probes'))
from check_f1 import rows, six


def closed_families(n):
    def visit(x, chosen):
        if x < 0:
            if chosen:
                yield tuple(sorted(chosen))
            return
        yield from visit(x-1, chosen)
        if all(x | y in chosen for y in chosen):
            chosen.add(x)
            yield from visit(x-1, chosen)
            chosen.remove(x)
    yield from visit((1 << n)-1, set())


def entropy(counts):
    total = sum(counts)
    return sum(k * log2(total/k) for k in counts if k) / total


def dminus(r):
    return (1-2*r)*log2((1-r)/r) if r < 0.5 else 0.0


def monotone(c):
    return all(v <= d for s,v in c.items() for t,d in c.items() if s & ~t == 0)


def labels(n, family, weight, pair_census, projections):
    total = sum(weight.values())
    fair = [i for i in range(n) if 2*sum(weight[s] for s in family if s >> i & 1)==total]
    all_fair = len(fair) == n
    for i,k in combinations(fair,2):
        x,y=1<<i,1<<k
        pair_census['pairs']+=1
        h=sum(weight[s] for s in family if s & x and s & y)
        m=total//2
        if h==m:
            continue
        pair_census['distinct columns']+=1
        if h*2<m:
            pair_census['negative']+=1
        outside=((1<<n)-1)^x^y
        for w in range(1<<n):
            if w & ~outside:
                continue
            cnt=Counter()
            for s in family:
                cnt[s & ~w]+=weight[s]
            projections['all']+=1
            erases=all((s & ~w) in weight for s in family)
            asc=monotone(cnt)
            if erases and len(set(weight.values()))==1:
                assert asc
            if not asc:
                if 2*h<m:
                    projections['negative, nonmonotone']+=1
                continue
            projections['monotone']+=1
            if not erases:
                projections['monotone, not erasable']+=1
            if len(set(cnt.values()))>1:
                projections['nonconstant monotone']+=1
            for tag in (x,y):
                halves=[[v for t,v in cnt.items() if bool(t&tag)==b] for b in (False,True)]
                e0,e1=map(entropy,halves)
                costs=[sum(v*log2(v) for v in half)/m for half in halves]
                assert abs((e0+e1+sum(costs))/2-log2(m))<2e-10
                if all_fair:
                    assert dminus(h/m)+abs(e0-e1)/2 <= (4/11)*(e0+e1)/2+2e-10
                if h*2<m:
                    projections['negative, monotone, oriented']+=1
                    if abs(e0-e1)>1e-8:
                        projections['negative, unequal entropies, oriented']+=1


def rigid(f, n, count=1):
    """The disjoint 11-row test under exact fairness."""
    hits=0
    for i,k in combinations(range(n),2):
        tags=(1<<i)|(1<<k)
        d,a,b,h=([s & ~tags for s in f if (s & tags)==p]
                 for p in (0,1<<i,1<<k,tags))
        if not a:
            continue
        w=0
        for s in d:
            w|=s
        for z in h:
            if not z&w:
                hits+=1
                assert set(h)=={z|s for s in d}
                assert all(len({s&~w for s in side})==1 for side in (a,b))
                assert len(a)<=len(h)
    return count*hits


def uniform_tests():
    for n in range(2,5):
        pairs=Counter()
        proj=Counter()
        num=hits=0
        for f in closed_families(n):
            if (1<<n)-1 not in f:
                continue
            num+=1
            weights={s:1 for s in f}
            labels(n,f,weights,pairs,proj)
            if all(2*sum(s>>i&1 for s in f)==len(f) for i in range(n)):
                hits+=rigid(f,n)
        print('full-support uniform',n,num,dict(pairs),dict(proj),'disjoint hits',hits)
    pairs=Counter()
    proj=Counter()
    num=hits=0
    for mask,multiplicity,deg in six():
        f=rows(mask)
        if not all(2*sum(s>>i&1 for s in f)==len(f) for i in range(6)):
            continue
        pp,qq=Counter(),Counter()
        labels(6,f,{s:1 for s in f},pp,qq)
        num+=multiplicity
        hits+=rigid(f,6,multiplicity)
        pairs.update({k:v*multiplicity for k,v in pp.items()})
        proj.update({k:v*multiplicity for k,v in qq.items()})
    print('six exactly fair',num,dict(pairs),dict(proj),'disjoint hits',hits)


def weighted_tests():
    for n in (2,3):
        pairs,proj=Counter(),Counter()
        num=fair=0
        for f in closed_families(n):
            if (1<<n)-1 not in f:
                continue
            for weights in product((1,2,3),repeat=len(f)):
                weight=dict(zip(f,weights))
                if not monotone(weight):
                    continue
                num+=1
                if all(2*sum(weight[s] for s in f if s>>i&1)==sum(weights) for i in range(n)):
                    fair+=1
                labels(n,f,weight,pairs,proj)
        print('isotone full-support weights 1..3',n,num,'all fair',fair,dict(pairs),dict(proj))


def low_traces(n):
    pair_count=checks=0
    for f in closed_families(n):
        if (1<<n)-1 not in f:
            continue
        for i,k in combinations(range(n),2):
            tags=(1<<i)|(1<<k)
            d,a,b,h=([s&~tags for s in f if (s&tags)==p] for p in (0,1<<i,1<<k,tags))
            if not (len(a)==len(b) and len(h)==len(d) and len(a)>0):
                continue
            pair_count+=1
            w=0
            for s in d: w |=s
            e=((1<<n)-1)^tags
            e &= ~w
            mixed={e&(p|q) for p in a for q in b}
            projected=Counter(s & ~w for s in f)
            top=projected[(1<<n)-1 & ~w]
            for source,other in ((a,b),(b,a)):
                dist=Counter(s&e for s in source)
                # Check each arm even on inputs fair only at the two tags.
                # The exact mask frequencies determine the readable coordinate set.
                for t in (1/8,1/4,1/2):
                    readable=sum(1<<v for v in range(n) if (e >> v & 1)
                                 and sum(not (s >> v & 1) for s in other)>=t*len(other))
                    info=entropy(Counter(s&readable for s in source).values())
                    actual=sum(entropy(Counter(s&readable&~y for s in source).values()) for y in other)/len(other)
                    assert t*info <= actual+1e-12 <= log2(len(mixed))+2e-12
                    checks+=1
                assert len(mixed)*min(projected[z|tags] for z in mixed)<=len(h)
                if len(mixed)==1 and all(2*sum(s>>v&1 for s in f)==len(f) for v in range(n)):
                    # The mixed projection alone is constant. The count argument above
                    # uses the whole 11 cell for its one-trace statement.
                    assert top<=len(h)
                assert abs(entropy(dist.values())-log2(len(source))+
                           sum(c*log2(c) for c in dist.values())/len(source))<1e-11
    print('visible masks',n,pair_count,checks)


def local_equality():
    cnt=Counter()
    tight=Counter()
    for f in closed_families(4):
        for generators,name,weights in [((7,11,13),'three triples',(4,3,3,3)),
                                        ((7,11),'two triples',(1,1,1,1))]:
            if not all((s|g) in f for s in f for g in generators): continue
            v=sum(w*(1 if s>>i&1 else -1) for s in f for i,w in enumerate(weights))
            cnt[name]+=1
            if name=='three triples':
                assert (v==0 and len(f)==16) or v>0
            tight[name,v]+=1
    for name in cnt:
        low=min(v for kind,v in tight if kind==name)
        print('local fibre certificate',name,'stable',cnt[name],'min',low,'zero',tight[name,0])


if __name__=='__main__':
    uniform_tests()
    weighted_tests()
    for n in range(2,5): low_traces(n)
    local_equality()
