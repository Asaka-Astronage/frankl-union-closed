"""Select hard extra supports before exact LP replay. The sample has a fixed seed."""
import json
import random
from fractions import Fraction as F
from flow_study import Geometry,closure,tau
from fixed_point import iterate

def sample(n,rng,i):
    top=(1<<n)-1
    if i%3==0:
        # Build two arms with top-heavy joins.
        mid=n//2
        u=(1<<mid)-1; v=top^u
        left=[u | (rng.randrange(top)&v) for _ in range(rng.randrange(2,12))]
        right=[v | (rng.randrange(top)&u) for _ in range(rng.randrange(2,12))]
        return closure(left+right)
    rows=closure(rng.sample(range(1,top),rng.randrange(3,min(18,top))))
    if i%3==1 and len(rows)>3: rows.remove(0)
    return rows
def main():
    rng=random.Random(7030)
    selected={}
    for n in (5,6,7,8):
        seen=set()
        for i in range(350):
            rows=tuple(sorted(sample(n,rng,i)))
            if rows[-1]!=(1<<n)-1 or rows in seen or len(rows)>60:continue
            seen.add(rows)
            g=Geometry(rows,n); c,d,edges,U,steps=iterate(g)
            # Exact rank splitting feasibility at half for the optimal coordinate law.
            val=g.solve('routed')[0] if len(rows)<=30 and n<=6 else None
            for key,v in [('prefix',c),('routed',val)]:
                if v is None: continue
                tag=f'{key}_{n}'
                if tag not in selected or (v,len(rows),rows)<selected[tag]:
                    selected[tag]=(v,len(rows),rows)
        print('n, distinct inspected',n,len(seen),flush=True)
    with open('adversarial_selected.json','w') as f:json.dump({t:list(z[2]) for t,z in selected.items()},f,indent=2)
    for t,(v,m,rows) in selected.items():
        print(t,v,m,'tau',tau(rows,int(t[-1])),rows)
if __name__=='__main__':main()
