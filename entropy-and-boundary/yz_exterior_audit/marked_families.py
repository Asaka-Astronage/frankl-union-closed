"""Seven-bit uniform union-closures exercising active low-mean mark tiers on legal deletion paths."""
from finite_exact import *
from family_extensions import independent_gate
from scalar_checks import I
pool=sorted(range(32),key=lambda x:(x.bit_count(),x));target=64
for d in (4,10,11,12):
    fam=sorted(set(pool[-(31-d):])|{32+i for i in pool[-(d-1):]}|{95}|{96+i for i in pool[-18:]})
    assert len(fam)==49 and all(x|y in fam for x in fam for y in fam)
    inc=[{x for x in fam if x&(1<<i)} for i in range(7)]
    assert len(set(map(frozenset,inc)))==7 and not any(v<w for v in inc for w in inc)
    cur=127;path=[]
    for tierpass in (1,2):
        while True:
            legal=[]
            for i in range(7):
                bit=1<<i
                if cur&bit:
                    v=measure(sig(fam,cur^bit,bit))[-1]
                    if (v<=1 if tierpass==1 else v==2):legal.append(i)
            if not legal:break
            i=6 if 6 in legal else legal[0]
            path.append(i);cur^=1<<i
    law=sig(fam,63,64);m,e,ch,tier=measure(law)
    assert m==F(30,49) and (d==12 or path[0]==6)
    ids=Counter((x&y&cur,(x|y)&cur,(x|y)&~cur) for x in fam for y in fam)
    print('d',d,'deletions',path,'class',tier,'e',e,'psi',ch/I(m),'tuples',sum(t**3 for t in ids.values()),flush=True)
    if d==12:continue
    assert tier in (1,2)
    families.audit(fam,7,cur,tuple(reversed(path)))
    options=families.mark(families.probs(families.np.array(fam),63,64),float(m))
    print('native mark stocks',options,flush=True)
print('panel statistics',dict(families.tot))
for k,v in families.stats.items():print(k,v[0],v[1])
