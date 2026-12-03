"""Finite checks for (20)--(22) and the balance-preserving lift."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
from verify_leakage import log_bounds, linlower


def clone(x,n):
    return sum(3<<(2*i) for i in range(n) if x>>i&1)


def masks(n):
    return [sum(k<<(2*i) for i,k in enumerate(v)) for v in product((0,1,2),repeat=n)]


def overlay():
    n=3
    sets=[{0,1,2,3},{1,3,5,7},{0,3,4,7},{0,1,3,7},{2,3,6,7}]
    count=0
    for A,B in combinations(sets,2):
        C={a|b for a in A for b in B}
        d,p0=F(2,3),F(2,5)
        w=[]
        for i in range(n):
            v=F(sum(x>>i&1 for x in A),2*len(A))+F(sum(x>>i&1 for x in B),2*len(B))
            v*=1-d
            w.append((p0-v)/(1-v))
        M=masks(n)
        probs={}
        for mask in M:
            prob=F(1)
            for i,v in enumerate(w):
                prob*=v if mask>>(2*i)&3 else 1-2*v
            probs[mask]=prob
        assert sum(probs.values())==1
        law={}
        for data,p in [(A,(1-d)/2),(B,(1-d)/2),({0},d)]:
            for x,mask in product(data,M):
                code=clone(x,n)|mask
                assert sum(1<<i for i in range(n) if code>>(2*i)&3==3)==x
                law[code]=law.get(code,F(0))+p*probs[mask]/len(data)
        assert all(sum(p for x,p in law.items() if x>>i&1)==p0 for i in range(2*n))
        for k,l in product(M,repeat=2):
            image={(clone(a,n)|k)|(clone(b,n)|l) for a in A for b in B}
            assert image=={clone(c,n)|k|l for c in C} and len(image)<=len(C)
            count+=1
    print('masked-copy exact mixed supports',count,'rational pooled marginals in all 10 pairs')


def weighted_kernel():
    n=8
    full=(1<<n)-1
    A=set(range(16))|{full^(1<<i) for i in range(n)}|{full}
    swap=lambda x: (x%16)*16+x//16
    B={swap(x) for x in A}
    C={a|b for a in A for b in B}
    assert all((x|y) in A for x in A for y in A)
    nu={x:F(38+x.bit_count(),1046) for x in A}
    delta=F(1,20000)
    mu=nu.copy()
    mu[full]-=n*delta
    for i in range(n): mu[full^(1<<i)]+=delta
    for law,p in ((nu,F(1,2)),(mu,F(1,2)-delta)):
        assert sum(law.values())==1
        assert all(law[x]<law[y] for x in A for y in A if x!=y and x&y==x)
        for i in range(4):
            assert sum(w*((x>>i&1)+(x>>(i+4)&1)) for x,w in law.items())==2*p
    # Strict entropy increase follows directly from the sign of every transfer.
    # A count-based product of masses would have enormous denominators.
    assert min(nu[full],mu[full])>max(mu[full^(1<<i)] for i in range(n))
    print('example symmetric law d,|P|,|C|,paired mean before and after',n,len(A),len(C),F(1,2),F(1,2)-delta)
    # Check strict monotonicity and exact law on an actual weighted stripe union.
    for r in (2,3):
        sites=r*r
        full=(1<<sites)-1
        weights={}
        for row in range(r):
            for z in range(1<<sites):
                stripe=((1<<r)-1)<<(r*row)
                if z&stripe==stripe:
                    free=z & ~stripe
                    weights[z]=weights.get(z,F(0))+F(2**free.bit_count(),r*3**(sites-r))
        assert sum(weights.values())==1
        assert all(weights[x]<weights[y] for x in weights for y in weights if x!=y and x&y==x)
        assert all(sum(w for x,w in weights.items() if x>>i&1)==F(1,r)+(1-F(1,r))*F(2,3)
                   for i in range(sites))
        assert all(full^(1<<i) in weights for i in range(sites))
        print('weighted stripe support/strict order',r,len(weights))


def hypergeom(r,k,p):
    return F(comb(k,p),comb(r,p)) if p<=k else F(0)


def thinning():
    ncases=0
    for r in (9,13,17,21,25):
        for empty in range(1,r//3+1):
            for small in range(1,(r-empty)//2+1):
                a,b=max(small,r-empty-small),min(small,r-empty-small)
                x,y,d=(F(v,r) for v in (a,b,empty))
                h=x+y
                for K in (F(1,3),F(2,5),F(2,3),F(4,5)):
                    if not (2*K*x*y>d*h and K*(x*y+d*h)>d*d):
                        continue
                    A=[hypergeom(r,a+empty,p) for p in range(r+1)]
                    B=[hypergeom(r,b+empty,p) for p in range(r+1)]
                    D=[hypergeom(r,empty,p) for p in range(r+1)]
                    def f(p,q):
                        return 1-K+K*(A[p]*B[q]+B[p]*A[q])-(1+K)*D[p]*D[q]
                    assert f(1,0)==h and f(2,0)<h
                    assert all(f(p,0)<=f(2,0) for p in range(2,r+1))
                    assert all(f(p,q)<=f(1,1) for p,q in product(range(1,r+1),repeat=2))
                    assert f(1,1)==1-d*d-K*h*h+2*K*x*y
                    ncases+=1
    print('exact without-replacement dilution profiles',ncases)


def two_samples_barrier():
    # At each slot average probabilities of A,B,empty,top have a+b+2t<=1.
    cases=0
    K=F(1,3)
    for r in (7,12,19):
        for a,b,t in product(range(r+1),repeat=3):
            if a+b+2*t>r: continue
            aa,bb,tt=(F(v,r) for v in (a,b,t))
            h=aa+bb
            exp=h*(2-2*tt-h)-2*K*aa*bb
            assert exp>=h-K*h*h/2>=h*(1-K/2)
            cases+=1
    print('four-letter second-moment obstruction',cases)
    # Failure of a prospective independent conditional-bit proof of K<=1/3.
    # dyadic log bounds at 12 bits give certified strict signs.
    def hb(x):
        if x in (0,1): return F(0),F(0)
        terms=[(F(1),log_bounds(x.denominator)),(-x,log_bounds(x.numerator)),
               (x-1,log_bounds(x.denominator-x.numerator))]
        return linlower(terms), -linlower([(-w,b) for w,b in terms])
    def mix(terms): return (sum(w*hb(x)[0] for w,x in terms),sum(w*hb(x)[1] for w,x in terms))
    z=F(5,8)
    w=F(4,5)
    q=F(9,10)
    Hin=mix([(5*w,z),(F(3),q)])
    Hown=mix([(5*w*w,z*z),(F(3),q*q)])
    Hcross=mix([(5*w*w,z*z),(6*(1-q),q)])
    assert Hown[1]<Hin[0] and 3*Hcross[1]<2*Hin[0]
    print('independent conditional-bit relaxation (input, own, mixed intervals)',Hin,Hown,Hcross)


if __name__=='__main__':
    overlay()
    weighted_kernel()
    thinning()
    two_samples_barrier()
