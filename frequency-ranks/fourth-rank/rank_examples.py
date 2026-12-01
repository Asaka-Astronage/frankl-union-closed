from fractions import Fraction as F
from itertools import combinations, permutations
from random import Random

def closed(rows):
    return all(x|y in rows for x,y in combinations(rows,2))
def columns(rows,n):
    return [frozenset(x for x in rows if x>>j&1) for j in range(n)]
def transform(x,perm):
    return sum(1<<v for i,v in enumerate(perm) if x>>i&1)
def equality():
    types=set()
    labelled=0
    for c in combinations(range(1,15),4):
        w={15,*c}
        if not closed(w):continue
        cols=columns(w,4)
        if len(set(cols))!=4 or max(map(len,cols))!=4:continue
        f=set(range(8))|{7|(x<<3) for x in w}
        assert closed(f) and len(f)==13
        assert sorted(map(len,columns(f,7)),reverse=True)[3]==4
        labelled+=1
        types.add(min(tuple(sorted(transform(x,p) for x in w)) for p in permutations(range(4))))
    print('13-row equality families, four labelled low points, isomorphism types:',labelled,len(types))
    print('canonical low rows:',sorted(types))
    assert len(types)==10

def test(f,n,head):
    low=((1<<n)-1)^head
    counts={}
    for x in f:
        a=x&low
        counts[a]=counts.get(a,0)+1
    G={a for a,k in counts.items() if k>=7}
    assert closed(G)
    # Test marked low sets smaller than a head fiber as well as the probability inequality.
    pairs=sum(counts[a]*counts[b] for a in counts for b in counts if a|b in G)
    assert pairs>=sum(counts[a] for a in G)**2
    ds=sorted(map(len,columns(f,n)),reverse=True)
    return len(G),F(ds[3],len(f))
def census():
    full=15
    num=active=0
    for mask in range(1<<full):
        f={full}|{x for x in range(full) if mask>>x&1}
        if not closed(f):continue
        for i in range(4):
            g,_=test(f,4,15^(1<<i))
            num+=1;active+=g>0
    print('all union-closed full-support families on four points, all three-head choices:',num,'active 7-fiber flags:',active)
    rng=Random(15015)
    total=0;separated=0;active=0;minimum=F(1)
    for n in range(7,13):
        for k in range(360):
            f={(1<<n)-1}
            if k%2:f.add(0)
            for j in range(rng.randint(3,13)):
                x=rng.randrange(1<<n)
                f|={x}|{y|x for y in f}
            head=sum(1<<j for j in rng.sample(range(n),3))
            if k%4==0:f={x|h for x in f for h in range(head+1) if not h&~head}
            g,r=test(f,n,head)
            active+=g>0;total+=1
            if len(set(columns(f,n)))==n:
                separated+=1;minimum=min(minimum,r);assert r>=F(4,13)
    print('random n=7..12: tested, active, separating, smallest fourth frequency:',total,active,separated,minimum)
if __name__=='__main__':
    equality()
    census()
