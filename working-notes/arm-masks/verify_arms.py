"""Check negative certificates, the thinning argument and small physical examples."""
from itertools import combinations
from math import comb
from random import Random
from fractions import Fraction

def cover(x,f,n):
    w=((1<<n)-1)^x
    for i in range(n):
        z=w&~(1<<i)
        if all(not(y&~x) or y&z for y in f): w=z
    assert not x&w and all(y&~x==0 or y&w for y in f)
    assert 2**w.bit_count()<=len(f)
    return w

def run(f,a,b,n,all_masks=False):
    cert={x:cover(x,f,n) for x in a}
    choice={x:min(b,key=lambda y:(x&y).bit_count()) for x in a}
    union={x|y for x in a for y in b}
    d=max(w.bit_count() for w in cert.values())
    for r in range(n+1):
        l=sum((x&choice[x]).bit_count()<=r for x in a)
        assert l*(d**d)*(r**r)<=len(union)*(d+r)**(d+r)
    if all_masks:
        for w in range(1<<n):
            good=[x for x in a if not(cert[x]&~w) and not(x&choice[x]&w)]
            traces={x&w for x in good}
            assert len(good)==len(traces)<=len({z&w for z in union})
    return d

if __name__=='__main__':
    rng=Random(101010)
    for n in (1,2,3):
        rows=range(1<<n);total=0
        for m in range(1,1<<(1<<n)):
            f=[x for x in rows if m>>x&1]
            if any((x|y) not in f for x in f for y in f): continue
            for bm in range(1,1<<(1<<n)):
                b=[y for y in rows if bm>>y&1]
                run(f,f,b,n,True);total+=1
        print('all nonempty closed left / arbitrary nonempty right, all erasures',n,total)
    for _ in range(350):
        n=rng.randrange(4,10);f={0}
        for j in range(rng.randrange(1,13)):
            x=rng.randrange(1<<n);f|={y|x for y in f}
        f=sorted(f);a=rng.sample(f,rng.randint(1,len(f)))
        b=rng.sample(range(1<<n),rng.randint(1,min(16,1<<n)))
        run(f,a,b,n)
    print('random subfamilies in closed ambient families',350)
    # Signs / the width bound: test the constructive separation step, choosing a
    # threshold where it has content on a finite example.
    base=[7,11,13,14,15,112,176,208,224,240,255]
    base=sorted({x|y for x in base for y in base})
    for n in (8,16):
        f=[sum(((x>>i)&1)*((1<<(n//8))-1)<<(i*(n//8)) for i in range(8)) for x in base]
        assert all((x|y) in f for x in f for y in f)
        # Reuse of partners is intentional. Verify each separated rectangle.
        b={x:next((y for y in f if not x&y),None) for x in f}
        a=[x for x in f if b[x] is not None]; tested=0; best=0
        for signs in range(1<<n) if n==8 else (rng.randrange(1<<n) for _ in range(400)):
            selected=[x for x in a if n-2*(signs^x).bit_count()>0 and (n-2*(signs^x).bit_count())**2*2>=n]
            p=[x for x in selected if all((x^b[z]).bit_count()>=2 for z in selected)]
            if not p: continue
            j={x|b[z] for x in p for z in p}
            assert len(j)>=len(p)
            assert all(2*y.bit_count()>=2*min(x.bit_count() for x in f)+2 for y in j)
            best=max(best,len(p));tested+=1
        print('signature test n,F,eligible,distinct partners,rectangles,max left',n,len(f),len(a),len({b[x] for x in a}),tested,best)
    assert 65**65 < 256*64**64
    print('integer certificate for radius log2(b)/64 passed')
