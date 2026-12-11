"""Search for a genuine inversion of the degree order on five or six points."""
from adversarial import sample
from flow_study import Geometry
from geometry import ordered
from fractions import Fraction as F
import random,json
rng=random.Random(235)
witness={}
for n,separate in ((5,False),(6,False),(5,True),(6,True)):
    seen=set()
    for i in range(1300):
        rows=tuple(sorted(sample(n,rng,i)))
        if rows in seen or max(rows)!=(1<<n)-1 or len(rows)>40: continue
        seen.add(rows)
        g=Geometry(rows,n)
        if separate and len(set(map(tuple,g.bits.T)))!=n:continue
        c=g.solve('full')[0]
        s=ordered(g,False)
        if s<c:
            witness[f'inversion_{n}'+('_separating' if separate else '')]=rows
            print(n,c,s,'scanned',len(seen),rows,flush=True)
            break
    else:print(n,'no inversion in',len(seen))
with open('order_witnesses.json','w') as f:json.dump(witness,f)
