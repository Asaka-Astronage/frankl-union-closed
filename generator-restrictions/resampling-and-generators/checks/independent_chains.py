"""Direct checks of note 15 on generated physical rows, with no imports from note 14."""
from random import Random
from itertools import product
from math import prod

def check(ok):
    if not ok:raise ArithmeticError()

def test(ds,e,n):
    rng=Random(71+3*e);N=prod(ds);sharp=0
    for _ in range(n):
        # First e axes unrestricted. For each we count only witnesses avoiding
        # *other* unrestricted axes. Remaining axes have at most one non-private step.
        mask=set()
        for i,d in enumerate(ds):
            hole=rng.randrange(1,d)
            for r in range(1,d):
                if i>=e and r!=hole:
                    mask.add(tuple(r if t==i else b for t,b in enumerate(ds)))
                else:
                    x=list(ds)
                    x[i]=r
                    for t,b in enumerate(ds):
                        if t!=i and (i>=e or t>=e) and rng.randrange(2):
                            x[t]=rng.randrange(1,b)
                    mask.add(tuple(x))
        for _ in range(6):
            mask.add(tuple(rng.randrange(1,d+1) for d in ds))
        mask=sorted(mask)
        rows=[[sum(1<<k for k,x in enumerate(mask) if s>=x[i])
               for s in range(d)] for i,d in enumerate(ds)]
        allowed=[sum(1<<k for k,x in enumerate(mask)
                  if i>=e or all(t==i or x[t]==ds[t] for t in range(e)))
                  for i in range(len(ds))]
        vals={}
        for y in product(*map(range,ds)):
            v=0
            for s,R in zip(y,rows):v|=R[s]
            vals[y]=v
        m=len(set(vals.values()))
        l=m**N;r=N**N
        for i,d in enumerate(ds):
            other=0
            for t,R in enumerate(rows):
                if t!=i:other|=R[-1]
            h=max([0]+[s for s in range(1,d) if not ((rows[i][s]^rows[i][s-1])&~other)])
            check(i<e or sum(not ((rows[i][s]^rows[i][s-1])&~other) for s in range(1,d))<=1)
            counts=[0]*d
            for y,v in vals.items():
                s=y[i]
                if s and not (allowed[i]&(v^vals[y[:i]+(s-1,)+y[i+1:]])):
                    counts[s]+=1
            for s in range(1,d):
                l*=(s+1)**((h+1)*counts[s]);r*=s**((h+1)*counts[s])
        check(l>=r)
        sharp+=l==r
    print('chains',ds,'unrestricted',e,'tested',n,'equal',sharp,flush=True)

if __name__=='__main__':
    for ds,e,n in [((3,3,2,2),2,1200),((5,4,3,2),2,800),((4,4,4,3,2),3,500),
                   ((5,4,4,3,3),3,250),((4,3,4,3),4,350)]:
        test(ds,e,n)
    print('PASS')
