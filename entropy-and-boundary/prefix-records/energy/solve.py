import itertools
from collections import Counter,defaultdict
from fractions import Fraction as Q
def families(n,limit):
    def walk(f,i):
        yield f
        if len(f)>=limit:return
        for j in range(i-1,-1,-1):
            if all((x|j) in f for x in f):
                yield from walk(f+(j,),j)
    yield from walk(((1<<n)-1,),(1<<n)-1)
def rec(f,n):
    q=[[] for _ in f]
    for i in range(n):
        p=Counter(x>>i for x in f)
        # coordinate order is high to low
        for a,x in zip(q,f):
            t=x>>(i+1)
            a.append(Q(p[t*2],p[t*2]+p[t*2+1]))
    return tuple(sorted(tuple(reversed(a)) for a in q))
def score(f,n,show=False):
    s=Q(1)
    c=[0]*len(f)**2
    for i in reversed(range(n)):
        d=defaultdict(lambda:[0,0])
        for k,(x,y) in enumerate(itertools.product(f,repeat=2)):
            b=((x>>i)&1)+((y>>i)&1)
            d[c[k]][int(b>0)]+=1
            c[k]=3*c[k]+b
        if show:print(i,sorted(d.items()))
        for a,b in d.values():
            s*=Q((a+b)**(a+b),a**a*b**b)
    return s
def canon(f,n):
    return min(tuple(sorted(sum(((x>>i)&1)<<j for i,j in enumerate(p)) for x in f)) for p in itertools.permutations(range(n)))
def energy(f,n):
    tern={x:sum(((x>>i)&1)*3**i for i in range(n)) for x in f}
    return sum(k*k for k in Counter(tern[x]+tern[y] for x in f for y in f).values())
def run(n,limit=32):
    groups=defaultdict(list)
    for f in families(n,limit):groups[rec(f,n)].append(f)
    counts=[0]*4
    best=[None,None]
    for fs in groups.values():
        if len(fs)<2:continue
        for (f,s,a),(g,u,b) in itertools.combinations([(f,score(f,n),energy(f,n)) for f in fs],2):
            for j in range(1+(a==b)):
                counts[2*j]+=1
                counts[2*j+1]+=s!=u
                if s!=u and (not best[j] or len(f)<len(best[j][0])) and canon(f,n)!=canon(g,n):
                    best[j]=(f,g,s/u,a,b)
    for result in best:
        if result:
            f,g,ratio,a,b=result
            for h in (f,g):
                assert (1<<n)-1 in h and all((x|y) in h for x in h for y in h)
            assert rec(f,n)==rec(g,n) and ratio!=1
    print(n,sum(map(len,groups.values())),len(groups),counts,best)
if __name__=='__main__':
    for n in range(1,5):run(n)
    run(5,7)
