"""Perturb sparse product cores and walk among full-support, distinct-column families."""
import hashlib
import json
import math
import random
from collections import Counter
from pathlib import Path
from sparse import bound, closure, lower, score

def run():
    rng=random.Random(553109)
    out={}
    for n in range(7,21):
        full=(1<<n)-1
        for j in [1,2,3]:
            d=n-j-2
            lo=1<<d
            key=f'{n}/{j}'
            stat=Counter()
            best=None
            best_edge=None
            seen=set()
            for rep in range(4):
                if n>(1<<d)-1:
                    # Each coatom distinguishes its own coordinate.
                    g={full^(1<<i) for i in range(n)}
                else:
                    signatures=list(range(1,1<<d))
                    singles=[1<<i for i in range(d)]
                    extra=rng.sample([u for u in signatures if u not in singles],n-d)
                    cols=singles+extra
                    g={sum(1<<i for i,x in enumerate(cols) if x>>t&1) for t in range(d)}
                # Introduce near-twin bases and discordant coatoms to make both
                # twin directions visible on cube edges.
                if n-d<=d and rep%2:
                    g={((1<<i)|(1<<(d+i))) if i<n-d else 1<<i for i in range(d)}
                    for i in range(n-d):g.update([full^(1<<i),full^(1<<(d+i))])
                def assess(h):
                    if not h:return None
                    cols=[tuple(x for x in sorted(h) if x>>i&1) for i in range(n)]
                    if () in cols or len(set(cols))!=n:return None
                    f=closure(n,h)
                    N=f.bit_count()
                    if not lo<=N<2*lo:return None
                    N,C=score(n,f)
                    ed=all(((f&m)<<(1<<i))&f for i,m in enumerate(lower(n)))
                    return f,N,C,ed
                q=assess(g)
                if not q:continue
                cur=q[2]-bound(q[1])
                for t in range(260 if n<=14 else 90):
                    if t==0:h=set(g)
                    else:
                        h=set(g)
                        x=rng.choice(sorted(h))
                        op=rng.randrange(5)
                        if op<3:h.remove(x)
                        if op in [1,2]:h.add(x^(1<<rng.randrange(n)))
                        elif op>=3:
                            y=rng.choice([full^(1<<rng.randrange(n)),rng.randrange(1,full+1),1<<rng.randrange(n)])
                            h.add(y)
                    h.discard(0)
                    item=assess(h)
                    if not item:continue
                    f,N,C,ed=item
                    gap=C-bound(N)
                    stat['proposals']+=1
                    stat['interior']+=bool(N&(N-1))
                    stat['all_directions']+=ed
                    stat['bad']+=gap<0
                    stat['plain_bad']+=gap<0 and (1<<C)<N**N
                    token=f.to_bytes((f.bit_length()+7)//8,'little')
                    seen.add(hashlib.sha256(token).digest())
                    w=[gap,N,C,sorted(h)]
                    if best is None or gap<best[0]:best=w
                    if ed and (best_edge is None or gap<best_edge[0]):best_edge=w
                    temp=max(.5,(1-t/(260 if n<=14 else 90))*lo*.08)
                    if gap<=cur or rng.random()<math.exp((cur-gap)/temp):g,cur=h,gap
            stat['distinct']=len(seen)
            out[key]=dict(stats=stat,best=best,best_all_directions=best_edge)
        print('finished',n,flush=True)
        Path('perturb.json').write_text(json.dumps(out,indent=1)+'\n')
if __name__=='__main__':run()
