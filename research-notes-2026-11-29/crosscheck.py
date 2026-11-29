"""Independent counting formula; also expand a small instance into actual sets."""
from itertools import combinations,product
from large_example import definition
from verify import inspect
from verify_boxes import verify

def counts_by_hand(r,s,q,t):
    d=q*t; small=1<<(d-t); full=1<<d; core=(s+2)**3
    high=q*small+full+(q+1)*(r+1)
    f=r*(s+1)+core+high
    peel=(r+core-1)+high-q
    all_high_w=(q+1)*r
    # One designated coatom misses a given w; every other coatom and W contain it.
    w=(r-1)*(s+1)+core+all_high_w
    wp=(r-1)+(core-1)+all_high_w
    counts={'R':(w,wp),'C':(w+((q-1)*small+full)//2,wp+((q-1)*small+full)//2)}
    a=(r//3)*s+s*(s+2)**2+high
    ap=r//3+s*(s+2)**2+high-q
    z=high-(small+r+1)
    counts.update(A=(a,ap),Z=(z,z-(q-1)))
    return f,peel,counts

def explicit(r,s,q,t):
    w=frozenset(range(1,r+1))
    aa=[frozenset(range(r+j*s+1,r+(j+1)*s+1)) for j in range(3)]
    a=frozenset.union(*aa)
    z=frozenset(range(r+3*s+1,r+3*s+q+1))
    c=frozenset(range(1,q*t+1))
    core=[[frozenset(),g,*(g-{x} for x in g)] for g in aa]
    family={w|u|v|y for u,v,y in product(*core)}
    for i in w:
        for b in core[(i-1)//(r//3)][1:]: family.add((w-{i})|b)
    for j in [None,*range(q)]:
        zi=z if j is None else z-{r+3*s+j+1}
        ci=c if j is None else c-set(range(j*t+1,(j+1)*t+1))
        for h in range(len(ci)+1):
            for b in combinations(ci,h): family.add(a|zi|set(b))
        family.add(a|zi|w)
        for i in w: family.add(a|zi|(w-{i}))
    return family

def check(parameters,literal=False):
    sizes,boxes=definition(*parameters)
    f,d,_,_=verify(sizes,boxes)
    n,m,lookup=counts_by_hand(*parameters)
    assert (n,m)==(f[0],d[0])
    for k,a,b in zip(sizes,f[1:],d[1:]): assert lookup[k[0]]==(a,b)
    if literal:
        rows=explicit(*parameters)
        stats=inspect(rows); assert (n,m)==(stats[0][0],stats[1][0])
        r,s,q,t=parameters
        for i,(a,b) in enumerate(zip(stats[0][1],stats[1][1]),1):
            name='C' if i<=q*t else 'R' if i<=r else 'A' if i<=r+3*s else 'Z'
            assert lookup[name]==(a,b)
    print('agreement',parameters,'sizes',n,m,'literal',literal)
if __name__=='__main__':
    check((15,3,2,1),True)
    check((450_000_000,1_200,12,3))
