from collections import Counter,defaultdict
from fractions import Fraction
def fam(n):
    def step(f,j):
        yield f
        for x in range(j-1,-1,-1):
            if all(x|y==y or x|y in f for y in f):
                yield from step(f+(x,),x)
    yield from step((2**n-1,),2**n-1)
def test(f,n):
    t={x:[] for x in f}
    v=Fraction(1)
    hist=[]
    for i in reversed(range(n)):
        d=Counter(x>>i for x in f)
        for x in f:
            p=x>>(i+1)
            t[x].append(Fraction(d[2*p],d[2*p]+d[2*p+1]))
        a=defaultdict(Counter)
        for x in f:
            for y in f:
                a[((x&y)>>(i+1),(x|y)>>(i+1))][(x|y)>>i&1]+=1
        hist.append(sum(z[0]*z[1] for z in a.values()))
        for z in a.values():
            b,c=z[0],z[1]
            v*=Fraction(b**b*c**c,(b+c)**(b+c))
    return tuple(sorted(map(tuple,t.values()))),v,sum(hist)
if __name__=='__main__':
    for n in range(1,5):
        seen=defaultdict(list)
        stats=[0]*5
        for f in fam(n):
            t,v,h=test(f,n)
            stats[0]+=1
            for w,k in seen[t]:
                stats[1]+=1
                stats[2]+=v!=w
                stats[3]+=h==k
                stats[4]+=(v!=w and h==k)
            seen[t].append((v,h))
        print(n,stats)
    for tail in [(2,), (2,0)]:
        f=(15,13,11,10,7)+tail
        g=(15,14,11,9,7)+tail
        for s in (f,g):
            assert all((x|y) in s for x in s for y in s)
        t,v,h=test(f,4)
        u,w,k=test(g,4)
        assert t==u and v!=w
        print(f,g,h,k,v/w,Counter(tuple(map(str,s)) for s in t))
