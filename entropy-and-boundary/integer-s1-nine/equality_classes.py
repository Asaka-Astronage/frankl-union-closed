"""Count first-band equality orbits in the known dense-core/twins classification."""
import itertools as it
import json
from collections import Counter
from functools import cache

@cache
def downsets(t,size=-1):
    # A downset is specified by nested lower/upper sections along the last bit.
    if t==0:result=(0,1)
    else:
        small=downsets(t-1)
        result=tuple(a|(b<<(1<<(t-1))) for a in small for b in small if not b&~a)
    return tuple(x for x in result if size<0 or x.bit_count()==size)

@cache
def perm_images(t):
    return tuple(tuple(sum(1<<p[i] for i in range(t) if x>>i&1) for x in range(1<<t)) for p in it.permutations(range(t)))

@cache
def relabel(mask,img):
    return sum(1<<j for i,j in enumerate(img) if mask>>i&1)

def orbit(ds,t):
    return min(tuple(sorted(relabel(x,p) for x in ds)) for p in perm_images(t))

def count(n,only=None):
    d=n-4
    result=Counter()
    if only is None or (1<<(n-3))==only:result[1<<(n-3), 'three_free_pairs']=1
    for s in range(1,d+1):
        t=d-s
        pool=tuple(x for x in downsets(t) if x)
        seen=set()
        for ds in it.combinations_with_replacement(pool,s):
            m=(1<<d)-sum(x.bit_count() for x in ds)
            if not (1<<(d-1))<m<(1<<d) or (only is not None and 4*m!=only):continue
            key=orbit(ds,t)
            if key not in seen:
                seen.add(key);result[4*m,'two_free_pairs']+=1
    seen=set()
    for down in downsets(d):
        if down in (0,(1<<(1<<d))-1):continue
        N=2*((2<<d)-down.bit_count())
        if only is not None and N!=only:continue
        key=orbit((down,),d)
        if key not in seen:
            seen.add(key);result[N,'one_free_one_dependent']+=1
    return result
if __name__=='__main__':
    out={}
    for n in [6,7,8,9]:
        rows=count(n,84 if n==9 else None)
        out[n]={'total':sum(rows.values()),'by_size_and_type':[[m,t,c] for (m,t),c in sorted(rows.items())]}
    print(json.dumps(out,indent=1))
