"""Anneal point-incidence patterns on generator labels, forbidding identical ground columns."""
import hashlib,json,math,random
from fractions import Fraction
from pathlib import Path
from hunt_pairs import closure,fixture,score
rng=random.Random(440713)

def run(n):
    seen=set();best=None;best_many=None;count=0;ties=0
    base=fixture()
    old=[sum(1<<j for j,g in enumerate(base) if g>>i&1) for i in range(8)]
    for rst in range(12):
        m=(len(base) if rst%3==0 else rng.randrange(7,14))
        if rst%3==0:
            cols=old[:min(n,8)]
        else:cols=[]
        full=(1<<m)-1
        while len(cols)<n:
            a=rng.randint(1,full-1)
            if a not in cols:cols.append(a)
        current=None
        for step in range(180):
            cand=cols.copy()
            if step:
                i=rng.randrange(n)
                if rng.random()<.8:cand[i]^=1<<rng.randrange(m)
                else:cand[i]=rng.randrange(1,full)
            if 0 in cand or full in cand or len(set(cand))!=n:continue
            gens=[sum(1<<i for i,c in enumerate(cand) if c>>j&1) for j in range(m)]
            if 0 in gens:continue
            family=closure(gens,3000)
            if family is None:continue
            S,i,j=score(family,n);M=len(family)
            val=Fraction(S,M);count+=1;ties+=S==0
            raw=b''.join(x.to_bytes(3,'little') for x in sorted(family))
            seen.add(hashlib.sha256(raw).digest())
            data=dict(N=M,S=S,pair=[i,j],generators=gens)
            if best is None or val<best[0]:best=(val,data)
            if M>=35 and (best_many is None or val<best_many[0]):best_many=(val,data)
            if current is None or val<=current or rng.random()<math.exp(-float(val-current)/(.002+.065*(1-step/180))):
                cols=cand;current=val
    return dict(evaluated=count,distinct=len(seen),ties=ties,best=best[1],best_N_ge_35=best_many[1] if best_many else None)
if __name__=='__main__':
    out={}
    for n in range(7,25):
        out[n]=run(n);x=out[n]
        print(n,x['evaluated'],x['distinct'],x['ties'],x['best']['N'],x['best']['S'],flush=True)
        Path('distinct.json').write_text(json.dumps(out,indent=1)+'\n')
