"""Deterministic mutation search and explicit cross-union entropies."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import json
import math
import random

HERE = Path(__file__).resolve().parent
SEED = 703003

def closure(gens, empty):
    rows = {0}
    for g in gens:
        rows.update([a|g for a in rows])
    if not empty:
        rows.discard(0)
    return rows

def two_blocks(k):
    block=(1<<k)-1
    D=block<<2
    E=D<<k
    sizes=(2*(1<<k)+1)//3
    return ({i<<2 for i in range((1<<k)-sizes,1<<k)}
            |{1|D|(i<<(2+k)) for i in range(1<<k)}
            |{2|E|(i<<2) for i in range(1<<k)}|{3|D|E})

def pair_profile(rows,i,j):
    N=len(rows)
    X=[a for a in rows if a>>i&1]
    Y=[a for a in rows if a>>j&1]
    hist=Counter(a|b for a in X for b in Y)
    assert all(c in rows for c in hist)
    d=len(X)*len(Y)
    H=-sum((v/d)*math.log2(v/d) for v in hist.values())
    other=[h for h in range(max(rows).bit_length()) if h not in (i,j)]
    def marg(L):
        return [str(Q(sum(a>>h&1 for a in L),len(L))) for h in other]
    return dict(N=N,pair=[i,j],pair_counts=[len(X),len(Y),len(set(X)&set(Y))],
                pmax=str(Q(max(sum(a>>h&1 for a in rows) for h in range(max(rows).bit_length())),N)),
                other=other,x_cond=marg(X),y_cond=marg(Y),union_support=len(hist),
                union_entropy=H,min_input_entropy=math.log2(min(len(X),len(Y))))

def evaluate(rows,n):
    N=len(rows)
    cols=[sum(1<<k for k,a in enumerate(sorted(rows)) if a>>h&1) for h in range(n)]
    d=[v.bit_count() for v in cols]
    maxd=max(d)
    best=None
    for i,j in combinations(range(n),2):
        z=(cols[i]&cols[j]).bit_count()
        q=N-d[i]-d[j]+z
        if min(d[i],d[j])==0 or 4*q+2*abs(d[i]-d[j])>N:
            continue
        # Encourage rare cross unions and simultaneously penalize a high global maximum.
        score=(4*maxd+6*z+abs(d[i]-d[j]))/N
        if best is None or score<best[0]:
            best=(score,i,j,z)
    return best,maxd

def capped_pair_search(k, rng):
    # Keep the designated visible rates under the target at every accepted move.
    rows=two_blocks(k)
    full=max(rows)
    n=full.bit_length()
    gens={A for A in rows if not any(
        (B|C)==A for B in rows if B!=A and not B&~A
                 for C in rows if C!=A and not C&~A)}
    assert closure(gens,False)==rows
    def score(f):
        N=len(f)
        dx=sum(A&1 for A in f)
        dy=sum(bool(A&2) for A in f)
        q=sum((A&3)==0 for A in f)
        if (not min(dx,dy) or 10000*max(dx,dy)>3851*N or
                4*q+2*abs(dx-dy)>N):
            return None
        return Q(max(sum((A>>i)&1 for A in f) for i in range(n)),N)
    base=gens
    best=(score(rows),sorted(gens))
    eligible=proposals=0
    distinct=set()
    for restart in range(5):
        gens=set(base)
        current=score(rows)
        for step in range(160):
            trial=set(gens)
            if rng.random()<.5 and len(trial)>1:
                trial.remove(rng.choice(sorted(trial)))
            else:
                v=rng.choice(sorted(trial))
                trial.add((v^(1<<rng.randrange(n))) or full)
            f=closure(trial,False)
            proposals+=1
            if full not in f: continue
            s=score(f)
            if s is None: continue
            eligible+=1
            distinct.add(frozenset(f))
            if s<best[0]: best=(s,sorted(trial))
            if s<=current or rng.random()<math.exp(float(current-s)/(.02*(1-step/160)+.001)):
                gens,current=trial,s
    s,gens=best
    return dict(proposals=proposals,eligible=eligible,distinct_eligible=len(distinct),
                gens=gens,profile=pair_profile(closure(gens,False),0,1))

def main():
    rng=random.Random(SEED)
    out={}
    for n in (7,9,11,13):
        full=(1<<n)-1
        low=rare=None
        proposals=eligible=0
        for restart in range(10):
            # Ordinary closures and starts with opposite full blocks.
            k=(n-2)//2
            D=((1<<k)-1)<<2
            E=full^(3|D)
            if restart%2:
                gens={1|D,2|E,*[1|D|(1<<i) for i in range(2+k,n)],
                      *[2|E|(1<<i) for i in range(2,2+k)]}
            else:
                gens={full,*[rng.randrange(1,full) for _ in range(n)]}
            empty=bool(restart%3)
            current=float('inf')
            for step in range(75):
                trial=set(gens)
                e=empty
                if step:
                    u=rng.random()
                    if u<.12: e=not e
                    elif u<.50 and len(trial)>1: trial.remove(rng.choice(sorted(trial)))
                    else: trial.add(rng.randrange(1,full+1))
                rows=closure(trial,e)
                if full not in rows or len(rows)>1024: continue
                proposals+=1
                pair,maxd=evaluate(rows,n)
                if pair is None: continue
                eligible+=1
                val,i,j,z=pair
                scores=(Q(maxd,len(rows)),Q(z,len(rows)))
                item=dict(gens=sorted(trial),empty=e,pair=[i,j])
                if low is None or scores<low[0]: low=(scores,item)
                if rare is None or scores[::-1]<rare[0]: rare=(scores[::-1],item)
                if val<=current or rng.random()<math.exp((current-val)/(.11*(1-step/75)+.004)):
                    current,gens,empty=val,trial,e
        entry=dict(proposals=proposals,weighted_eligible=eligible)
        for name,record in [('lowest_global',low),('smallest_overlap',rare)]:
            _,item=record
            item.update(pair_profile(closure(item['gens'],item['empty']),*item['pair']))
            entry[name]=item
        out[n]=entry
    (HERE/'search.json').write_text(json.dumps(dict(seed=SEED,mutation=out,
                         capped_pair={k:capped_pair_search(k,rng) for k in (5,6)},
                         blocks={k:pair_profile(two_blocks(k),0,1) for k in (5,6,8)}),indent=2)+'\n')

if __name__=='__main__':
    main()
