"""Independent small universes, gluing, shifted coefficients and price audits."""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import combinations,product
from math import comb
import random,json
from pathlib import Path
from functools import reduce
from operator import or_,and_
rng=random.Random(153031)
pc=int.bit_count
def bits(x):
    while x:
        yield x&-x
        x&=x-1
def subsets(x):
    y=x
    while True:
        yield y
        if not y:break
        y=(y-1)&x
def close(g):
    F={0}
    for a in g:F.update([x|a for x in F])
    return F
def core(g,x):return reduce(or_,(a for a in g if a&x==a),0)
def price(F,n):
    N=len(F)
    W=sum(map(pc,F))
    E=sum((x^i) in F for x in F for i in bits(x))
    e=n*N-W-E
    return N,e
def check(F,n):
    V=1<<n
    H=Counter(pc(x^core(F,x)) for x in range(V))
    assert (H[0],H[1])==price(F,n)
    for L in (F,F-{0}):
        N,e=price(L,n)
        C={(V-1)^x for x in L}
        missing=Counter(x^i for x in C for i in bits(x) if x^i not in C)
        assert max(missing.values(),default=0)<=1 and len(missing)==e
        assert sum(sum(x^i not in C for i in bits(x))-1 for x in C)==e-N
        assert all((2<<(j))*(e-j*N)<=V for j in range(n+1)) and e+N<=V
        if 0 not in L:assert 4*(e-N)<V
    for g in F-{0}:
        if core(F-{g},g)==g:continue
        rest=F-{g}
        assert close(rest)==rest
        deg=sum((g^i) in F for i in bits(V-1))
        assert price(F,n)[1]-price(rest,n)[1]==n-pc(g)-deg
    # Test the pointwise pair alternatives and column disjointness.
    pairs=defaultdict(int)
    for x in F:
        for a,b in combinations([i for i in bits((V-1)^x) if x|i not in F],2):
            y=x|a|b
            if y in F:
                assert not (pairs[y]&(a|b));pairs[y]|=a|b
                assert all(pc(z&(a|b))!=1 for z in F if z&~y==0)
            else:assert core(F,y)==x
    # Least rows and projection estimates at every ambient size.
    for i in bits(V-1):
        L={x for x in F if not x&i}
        H={x^i for x in F if x&i}
        U=L|H;I=L&H
        e=price(F,n)[1]
        assert e==price(L,n-1)[1]+price(H,n-1)[1]+len(L)-len(I)
        u=price(U,n-1)[1]
        assert e-len(F)<=u+sum(sum(x|j not in H for j in bits((V-1)^(i|x)))-2 for x in I)
        if H and (D:=reduce(and_,H)) in H and D:
            assert len(L)<=2**(pc(D)-1)*(len(H)+len(I))
            assert e==price(L,n-1)[1]+price({x^D for x in H},n-1-pc(D))[1]+len(L)-len(I)
def graph(G,n):
    F=close(G);U=(1<<n)-1
    rest=U;p=0
    while rest:
        q=rest&-rest
        while (b:=reduce(or_,(x for x in G if x&q),q))!=q:q=b
        rest^=q
        if pc(q)<=2 and not any(i in G for i in bits(q)):p+=1
    roots=[pc(x^core(G,x)) for x in range(U+1)]
    coeff=[sum(comb(t,j)*(-1)**(t-j) for t in roots if t>=j) for j in range(n+1)]
    assert min(coeff)>=0 and next(i for i,v in enumerate(coeff) if v)==p
    for L in (F,F-{0}):
        N,e=price(L,n)
        assert 4*(e-N)<=U+1
        assert (4*(e-N)==U+1)==(0 in L and p in (2,3) and max(roots)==3 or
                                0 in L and p==2 and max(roots)==2)
def small():
    counts=[];graphs=0
    for n in range(5):
        tot=0
        for b in range(1<<(2**n-1)):
            F={x+1 for x in range(2**n-1) if b>>x&1}|{0}
            if all(x|y in F for x in F for y in F):
                check(F,n);tot+=1
        counts.append(tot)
    for n in range(6):
        M=[x for x in range(1,1<<n) if pc(x)<=2]
        for a in range(1<<len(M)):
            graph([x for i,x in enumerate(M) if a>>i&1],n);graphs+=1
    print('All normalized UC through 4',counts,'marked graph lists through 5',graphs)

def admissible(V,m,b):
    assert b>=0 and m>=0 and m+b<=V
    if not m:assert not b
    else:
        # Last checked line and m >= 1 deal with every larger slope.
        assert all((2<<j)*(b-j*m)<=V for j in range(V.bit_length()+1))

def signed(G,k,n):
    # Direct alternating sums, independently of any edge-removal identity.
    T=(1<<k)-1;F=close(G);P=defaultdict(Counter)
    for x in range(1<<n):
        r=x^core(G,x);o=r&~T
        for i in subsets(o):P[i][pc(r&T)]+=(-1)**pc(o^i)
    h=Counter()
    for i,c in P.items():
        assert min(c.values())>=0
        admissible(sum(c.values()),c[0],c[1])
        for r,z in c.items():
            for t in range(pc(i)+1):h[r+t]+=comb(pc(i),t)*z
    N,e=price(F,n)
    assert (sum(h.values()),h[0],h[1])==(1<<n,N,e)
    for L in (F,F-{0}):
        m,b=price(L,n);admissible(1<<n,m,b)
    return len(P)

def glue(G,k,n):
    # Split into two grounds. The conditional calculation uses actual roots
    # on side B, then enumerates every threshold interval on side A.
    A=(1<<k)-1;B=((1<<n)-1)^A
    g=[x for x in G if not x&B]
    h=[x for x in G if not x&A]
    cross=[x for x in G if x&A and x&B]
    assert all(pc(x)==2 for x in cross)
    U=reduce(or_,cross,0)&A
    D=A^U;M=1<<pc(B); V=1<<pc(D)
    G0=close(G)
    T=Z=0;cells=0
    for S in subsets(U):
        nb=reduce(or_,(x for x in cross if x&S),0)&B
        fired=[(y,pc(y&~(core(h,y)|nb)),reduce(or_,(x for x in cross if x&y),0)&S)
               for y in subsets(B)]
        free=[x&D for x in g if not x&~(S|D)]
        H=close(free)
        masses={};points={0,M}
        for a in H:
            W=S&~core(g,S|a)
            R=Counter(t+pc(W&~u) for y,t,u in fired)
            m,b=R[0],R[1]
            admissible(M,m,b)
            l=0
            while (m<<(l+1))<=M:l+=1
            prob=(m<<(l+1))-M
            points.add(prob)
            masses[a]=(l,prob,m,b)
            assert (prob*l*2+(M-prob)*(l+1)) >= (b<<(l+1))
        cells+=len(points)-1
        Z1=T1=0
        for x in subsets(D):
            a=core(free,x)
            l,p,m,b=masses[a]
            Z1+=m*(x==a)
            T1+=(m if pc(x^a)==1 else b if x==a else 0)
        # Integrate vertex-by-vertex over a common cut. Construct the
        # auxiliary UC by literal subsets of initial segments.
        Z2=T2=0
        for low,hi in zip(sorted(points),sorted(points)[1:]):
            L={a:l+(low>=p) for a,(l,p,m,b) in masses.items()}
            c=min(L.values());w=max(L.values())-c
            assert w<=pc(S)
            assert all(L[a]>=L[a|z] for a in H for z in H)
            family={a|(i<<k) for a in H for i in range(1<<(w+c-L[a]))}
            m,b=price(family,pc(D)+w)
            admissible(V<<w,m,b)
            Z2+=Q((hi-low)*m,1<<(w+c))
            T2+=Q((hi-low)*(b+c*m),1<<(w+c))
        assert Z2==Z1 and T2>=T1
        admissible(M*V,Z1,T1)
        Z+=Z1;T+=T1
    assert price(G0,n)==(Z,T)
    admissible(1<<n,*price(G0-{0},n))
    return cells

def coefficients():
    tests=cells=coefs=0
    # Truncated line-1 interpolation on all grid pairs, including synthetic
    # data satisfying only the first three lines. Test common thresholds.
    for M in (8,16,32,64):
        for x in range(1,M+1):
            y=min(M-x,M//2,x+M//4)
            u=max(x,M//4)
            v=M//2 if x<M//4 else y
            assert v-u>=y-x and v>=y
            def quantile(w,z):
                w=max(w,M//4)
                k=0
                while (w<<(k+1))<=M:k+=1
                return k+(z>=(w<<(k+1))-M)
            seq=[quantile(x,z) for z in range(M)]
            assert max(seq)<=2
            assert sum(Q(1,1<<i) for i in seq)==u
            assert sum(Q(i,1<<i) for i in seq)>=v
            for d in range(3):
                for z,l in enumerate(seq):
                    assert 0<=l-quantile(min(M,x<<d),z)<=d
    # All marked graphs on four points with an optional triple.
    L=[x for x in range(1,16) if pc(x)<=2 or x==7]
    for mask in range(1<<len(L)):
        G=[x for j,x in enumerate(L) if mask>>j&1]
        cells+=glue(G,3,4);coefs+=signed(G,3,4);tests+=1
    for k in (3,4,5,7,8,9):
        for z in range(35):
            n=k+rng.randint(1,4)
            G=[x for x in range(1,1<<n) if pc(x)<=2 and rng.randrange(5)==0]
            G+=[rng.randrange(1,1<<k) for _ in range(6)]
            if z%2:G+=[(1<<k)|1,(1<<k)|2]
            coefs+=signed(G,k,n)
            if z%3:G+=[rng.randrange(1,1<<(n-k))<<k for _ in range(4)]
            cells+=glue(G,k,n);tests+=1
    # Several larger-generator components on both sides, linked by a graph.
    for _ in range(30):
        n=12
        G=[7,56,7<<6,56<<6]+[x for x in range(1,1<<n) if pc(x)<=2 and rng.randrange(6)==0]
        cells+=glue(G,6,n)
    print('Signed tests',tests,'coefficient vectors',coefs,'gluing threshold cells',cells)

def degree():
    x=Q(1,2);p=Q(27,64)
    assert (1-p*(1-((1+x)/2)**6))**5<Q(1,8)
    ct=0
    for n in range(3,9):
        for j in range(55):
            L=[g for g in range(1<<n) if pc(g)>=3];rng.shuffle(L)
            G=[];d=Counter()
            for g in L:
                if all(d[i]<3 for i in bits(g)):
                    G.append(g);d.update(bits(g))
            F=close(G)
            poly=sum(1<<(n-pc(a^core(G,a))) for a in range(1<<n))
            assert Q(poly,4**n)**6<=(1-p*(1-((1+x)/2)**6))**n
            for H in (F,F-{0}):assert 4*(price(H,n)[1]-len(H))<=1<<n
            ct+=1
    print('Bounded-degree checks',ct)

def dual():
    P=json.loads(Path('prices.json').read_text())
    # Rebuild the price inequality as a sparse linear form instead of a
    # coefficient function. Pair and root-deletion terms have known signs.
    c=Counter()
    for r in range(11):
        c[r,1]+=P['scale'];c[r,0]-=P['scale']
    for h,k,p in P['pairs']:
        c[h,1]-=2*k*p;c[h,0]+=k*(k+1)*p;c[h,2]+=2*p
        c[h+2,0]+=(h+2)*p;c[h+1,0]-=(9-h)*p;c[h+1,1]+=p
    for h,k,p in P['down']:
        c[h,k]-=k*p;c[h,k-1]+=(11-h-k)*p
    index=0
    for s in range(3,11):
        for t in range(s+1):
            c[s-t,t]-=t*P['link'][s-3]
            if s<=6 and s-t>=3:
                c[s-t,t]-=comb(10-s,6-s)*P['sub'][index];index+=1
    rmax=[max(c[i,s-i] for i in [0,*range(3,s+1)]) for s in range(11)]
    assert rmax==[-100000,100000,0,0,2,21001,-10736,21798,86554,140346,49154]
    assert sum(v*comb(10,i) for i,v in enumerate(rmax))+7*210+1349642*10==25399306
    # All pure triples on five, then arbitrary labelled systems on ten.
    cases=0
    for n in (5,10):
        T=[x for x in range(1<<n) if pc(x)==3]
        for b in range(1024 if n==5 else 150):
            G=[x for i,x in enumerate(T) if b>>i&1] if n==5 else rng.sample(T,rng.randint(0,120))
            F=close(G)
            h=Counter((pc(a),pc(x^a)) for x in range(1024) for a in [core(G,x)])
            for r in range(9):
                for k in range(1,10-r):
                    assert 2*k*h[r,1]-k*(k+1)*h[r,0]<=2*h[r,2]+(r+2)*h[r+2,0]-(9-r)*h[r+1,0]+h[r+1,1]
            for L in (F,F-{0}):
                m,e=price(L,10)
                assert e-m<=253-9*(0 not in L)
            cases+=1
    print('Independent residual and ten-point sample checks',cases)

if __name__=='__main__':
    small();degree();dual();coefficients()
