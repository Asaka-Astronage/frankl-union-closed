"""Local zero and one fibres, including all closure tables on up to four private bits."""
from collections import Counter
from functools import cache


@cache
def families(k):
    n=1<<k
    return tuple(frozenset(r for r in range(n) if mask>>r&1)
                 for mask in range(1,1<<n)
                 if closed(mask,n))


def closed(mask,n):
    rows=[r for r in range(n) if mask>>r&1]
    return all(mask>>(x|y)&1 for x in rows for y in rows)


def run(k):
    top=(1<<k)-1
    coatoms={top}|{top^(1<<i) for i in range(k)}
    Hs=[h for h in families(k) if coatoms<=h]
    counts=Counter()
    surviving=[]
    by_small={}
    for d in families(k):
        rs=tuple(r for r in d if 1<=r.bit_count()<=2)
        if not all((x|r) in d and (x&~r) in d for x in d for r in rs):continue
        if rs not in by_small:
            by_small[rs]=[h for h in Hs if all((x&~r) in h and (x|r) in h for x in h for r in rs)]
        for h in by_small[rs]:
            if len(d)<len(h) or any(x|y not in h for x in d for y in h):continue
            counts['survive deletion and size']+=1
            if len(d)==len(h)==1<<k:continue
            surviving.append((d,h,rs))
    if k<=3:assert not surviving
    # For each remaining bottom on four bits test a common point weight of one
    # on each bit. Use all nonempty invariant union-closed cells, even without
    # restriction by the top; this only enlarges the set of allowed cells.
    mins={}
    unresolved=0
    for d,h,rs in surviving:
        if d not in mins:
            vals=[sum(2*x.bit_count()-k for x in c) for c in families(k)
                  if all(x|y in c for x in c for y in d)
                  and all(x&~r in c for x in c for r in rs)]
            mins[d]=min(vals)
        strict=max(sum(2*x.bit_count()-k for x in v) for v in (d,h))>0
        if mins[d]<0 or not strict:unresolved+=1
    print('private bits',k,dict(counts),'noncubes',len(surviving),
          'distinct remaining bottoms',len(mins),'unresolved after uniform charge',unresolved,flush=True)
    if k==4:
        for d in sorted(mins,key=lambda x:(len(x),sorted(x))):
            print('bottom',sorted(d),'least signed total',mins[d])


if __name__=='__main__':
    for k in (1,2,3,4):run(k)
