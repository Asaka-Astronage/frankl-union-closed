"""Enumerate every maximal representative choice and every legal exhaustion on three bits."""
from collections import Counter
from itertools import product
from finite_exact import sig,measure,F
from functools import lru_cache
total=Counter()
for mask in range(1,256):
    fam=tuple(i for i in range(8) if mask>>i&1)
    if any(x|y not in fam for x in fam for y in fam):continue
    U=0
    for x in fam:U|=x
    if len(fam)<2:continue
    sites=[i for i in range(3) if U>>i&1]
    incid={i:frozenset(x for x in fam if x>>i&1) for i in sites}
    maxs={v for v in incid.values() if not any(v<w for w in incid.values())}
    def stage(path,cur,P,feature):
        readings={i:measure(sig(fam,cur^(1<<i),1<<i))[-1] for i in sites if cur>>i&1}
        candidates=[i for i,v in readings.items() if (v==2 if feature else v<=1)]
        if cur&~P and not feature:candidates=[i for i in candidates if not P>>i&1]
        if candidates:
            for i in candidates:stage(path+((i,cur^(1<<i)),),cur^(1<<i),P,feature)
        elif cur&~P:return
        elif not feature:
            total['completed first pass incl. optional stop']+=1
            stage(path,cur,P,True)
        else:
            rev=cur
            for i,original_complement in reversed(path):
                assert rev==original_complement
                rev|=1<<i
            assert rev==U
            total['completed both passes']+=1
            total['dominated reads']+=(U^P).bit_count()
            total['two or more exterior reads']+=len(path)>=2
            total['remaining nonempty']+=bool(cur)
    for selected in product(*[[i for i in sites if incid[i]==v] for v in maxs]):
        P=sum(1<<i for i in selected);total['representative choices']+=1
        stage((),U,P,False)
print(dict(total))
