import json
import itertools
from pathlib import Path
from functools import cache
from collections import Counter

def bound(m):
    return (m.bit_length()+1)*m-(1<<m.bit_length()) if m else 0

def rows(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask-=bit

def cost(f,n):
    return sum(x.bit_count()+sum((x|1<<i) in f for i in range(n) if not x>>i&1) for x in f)

def project(x,i):
    return (x & ((1<<i)-1)) | ((x>>(i+1))<<i)

def slice_i(f,i):
    return tuple(frozenset(project(x,i) for x in f if x>>i&1==v) for v in (0,1))

@cache
def reduce_eq(f,n):
    if len(f)*2>=1<<n: return True
    for i in range(n):
        l,h=slice_i(f,i)
        if l.isdisjoint(h) and cost(l|h,n-1)==bound(len(f)) and reduce_eq(l|h,n-1): return True
    return False

def phi(f):
    if not f or 0 in f: return 0
    return bound(len(f)+1)-bound(len(f))-sum(x.bit_count()==1 for x in f)

def children(f,ids):
    m=len(ids)
    parts=[set() for _ in range(1<<m)]
    for x in f:
        tag=sum(((x>>i)&1)<<j for j,i in enumerate(ids))
        for i in reversed(ids): x=project(x,i)
        parts[tag].add(x)
    return parts

def test():
    result={}
    for n in range(2,7):
        data=json.loads(Path(f'census{n}.json').read_text())
        counts=Counter()
        witness={}
        for mask,slack,order in data['rows']:
            f=frozenset(rows(mask))
            if slack==0:
                counts['equality']+=1
                dense=len(f)*2>=1<<n
                cat='dense' if dense else 'projects_to_dense' if reduce_eq(f,n) else 'irreducible_sparse'
                counts[cat]+=1
                witness.setdefault(cat,sorted(f))
            if n==6: continue
            p=phi(f)
            assert slack>=p
            counts['phi_positive']+=p>0
            if 0 not in f: continue
            for d in [1,2]:
                cert=[]
                for coords in itertools.combinations(range(n),d):
                    parts=children(f,coords)
                    increment=0
                    for tag,g in enumerate(parts):
                        increment+=tag.bit_count()*len(g)
                        for j in range(d):
                            if tag>>j&1: increment+=len(g&parts[tag^(1<<j)])
                    cert.append(increment+sum(bound(len(g))+phi(g) for g in parts)-bound(len(f)))
                k=f'fail_{d}'
                if max(cert)<0:
                    counts[k]+=1
                    if k not in witness or len(f)<len(witness[k][0]):
                        witness[k]=[sorted(f),max(cert)]
                if d==1: both=max(cert)<0
                if d==2 and both and max(cert)<0: counts['fail_both']+=1
        result[n]=dict(counts=counts,witness=witness)
        print(n,counts,flush=True)
    Path('structure.json').write_text(json.dumps(result,indent=2)+'\n')
if __name__=='__main__':test()
