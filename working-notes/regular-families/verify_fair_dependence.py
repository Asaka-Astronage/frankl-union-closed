"""Check the two-point and increasing-event certificates with integer powers."""
from itertools import product
from collections import Counter
from functools import lru_cache
from random import Random
from os import getloadavg
from time import sleep
from play_downsets import ideals,rows


def power(t,k):
    return t**k


@lru_cache(65536)
def exact(m,b,d,r,t):
    a=m-b
    # All terms below represent logs after multiplication by 2m^2.
    lhs=(a**a*b**b)**d*b**(a*b)
    rhs=a**(a*b)
    if r*b>t*a:
        assert t>0 and (t<b or r==a)
        p=r**r*(a-r)**(a-r)*b**a
        q=t**r*(b-t)**(a-r)*a**a
        lhs*=q**(2*b)
        rhs*=p**(2*b)
    assert lhs>=rhs,(m,b,d,r,t)
    return lhs==rhs


def closed_family(seed):
    f=set(seed)
    for x in seed:f.update(x|y for y in list(f))
    return sorted(f)


def audit(f,d,allevents):
    n=len(f)
    deg=[sum(x>>j&1 for x in f) for j in range(d)]
    tot=eq=neg=0
    for i in range(d):
        b=deg[i];a=n-b
        if not a or not b:continue
        gap=max(0,max((2*v-n for j,v in enumerate(deg) if j!=i),default=0))
        for up in allevents:
            r=t=0
            for x in f:
                proj=(x&((1<<i)-1))|((x>>(i+1))<<i)
                if up>>proj&1:
                    if x>>i&1:t+=1
                    else:r+=1
            neg+=r*b>t*a
            eq+=exact(n,b,gap,r,t)
            tot+=1
    return tot,eq,neg


if __name__=='__main__':
    for d in (2,3,4):
        u=(1<<(1<<(d-1)))-1
        events=[u^s for s in ideals(d-1)]
        count=Counter()
        for mask in range(1,1<<(1<<d)):
            if mask%4096==0:
                while getloadavg()[0]>18:sleep(10)
            f=rows(mask)
            if any(x|y not in f for x in f for y in f):continue
            a,b,c=audit(f,d,events)
            count['uc']+=1;count['events']+=a;count['equality']+=b;count['higher_in_absent']+=c
        print(d,dict(count),flush=True)
    rng=Random(301027)
    for d in (5,6,8):
        num=0
        for t in range(120):
            f=closed_family(rng.sample(range(1<<d),rng.randrange(1,12)))
            gens=rng.sample(range(1<<(d-1)),rng.randrange(1,6))
            events=[sum(1<<x for x in range(1<<(d-1)) if any(y&~x==0 for y in s)) for s in (gens,gens[:1],gens[1:])]
            num+=audit(f,d,events)[0]
        print(d,'random monotone event comparisons',num,flush=True)
    values=Counter()
    for m in range(2,61,2):
        for n3 in range(m+1):
            n2=m//2-2*n3;n1=m-n2-n3
            if n2>=0:
                assert 4*(n2+3*n3)-3*m==-2*n2
                values['transversal count triples']+=1
    print(dict(values),flush=True)
