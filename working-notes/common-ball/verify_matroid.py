from fractions import Fraction as F
from itertools import combinations
from random import Random

def ln_bounds(u):
    z=(u-1)/(u+1)
    total=2*sum(z**(2*j+1)/(2*j+1) for j in range(64))
    err=2*abs(z)**129/(129*(1-z*z))
    return total-err,total+err

def analytic():
    t=F(13,3)
    a,b=ln_bounds(t+1)
    c,d=ln_bounds(t)
    e,f=ln_bounds(t-1)
    lower=7*a-5*(t*d-(t-1)*e)
    v,w=ln_bounds(t/(t-1))
    lo,hi=7/(t+1)-5*w,7/(t+1)-5*v
    assert lower>F(1,100) and 0<lo<hi<F(1,1000)
    print('f(13/3) >',int(lower*10**6),'/1000000; derivative between',int(lo*10**6),int(hi*10**6)+1,'/1000000')

def submasks(s):
    x=s
    while x:
        yield x
        x=(x-1)&s
    yield 0

def is_matroid(ind):
    if 0 not in ind: return False
    if any(any((x^(1<<i)) not in ind for i in range(x.bit_length()) if (x>>i)&1) for x in ind): return False
    return all(any((a|bit) in ind for bit in (1<<i for i in range(b.bit_length()) if ((b&~a)>>i)&1)) for a in ind for b in ind if a.bit_count()<b.bit_count())

def check(n,ind):
    mask=(1<<n)-1
    rank=[max(x.bit_count() for x in submasks(s) if x in ind) for s in range(mask+1)]
    used=sum(1<<i for i in range(n) if rank[1<<i]==0)
    bound=F(1)
    # Check the product of the entropy maxima via rational powers; each
    # n_j H_2(r_j/n_j) has integer exponents after exponentiation.
    entropy_count=F(1)
    sequence=[]
    while used!=mask:
        rem=mask^used
        candidates=[(F(rank[used|s]-rank[used],s.bit_count()),-s.bit_count(),s) for s in submasks(rem) if s]
        p,_,s=min(candidates)
        k=s.bit_count()
        r=rank[s|used]-rank[used]
        minor=[x for x in submasks(s) if rank[used|x]==rank[used]+x.bit_count()]
        assert (1+1/p)**r<=len(minor)
        bound*=(1+1/p)**r
        entropy_count*=2**k if p>=F(1,2) else F(k**k,r**r*(k-r)**(k-r))
        sequence.append(p)
        used|=s
    assert sequence==sorted(sequence) and bound<=len(ind)
    assert entropy_count**5<=len(ind)**7
    return tuple(sequence)

def linear(n,columns):
    ind=set()
    for x in range(1<<n):
        span={0}
        for i,c in enumerate(columns):
            if x>>i&1: span|={v^c for v in span}
        if len(span)==1<<x.bit_count(): ind.add(x)
    return ind

def check_cells():
    # All full-support fair families on four points and all admissible
    # independent-set envelopes on the two remaining labelled coordinates.
    envelopes=[{x for x in range(4) if k>>x&1} for k in range(16)]
    envelopes=[I for I in envelopes if is_matroid(I)]
    cases=0
    for mask in range(1,1<<16):
        rows=[x for x in range(16) if mask>>x&1]
        if any(2*sum(x>>i&1 for x in rows)!=len(rows) for i in range(4)): continue
        if any(not(mask>>(x|y)&1) for x in rows for y in rows): continue
        for i,j in combinations(range(4),2):
            rest=[z for z in range(4) if z not in (i,j)]
            holes={sum((1-(x>>z&1))<<k for k,z in enumerate(rest)) for x in rows if (x>>i)&(x>>j)&1}
            h=len(holes)
            b=len(rows)//2-h
            if b==0: continue
            for ind in envelopes:
                if holes<=ind:
                    assert b**(10*b)<=len(ind)**(7*(2*b+h))
                    cases+=1
    print('four-point fair cell / covering matroid cases',cases)

def balanced_arms():
    n=3
    top=(1<<n)-1
    mats=[]
    arms={}
    for bits in range(1,1<<(top+1)):
        rows=tuple(i for i in range(top+1) if bits>>i&1)
        if is_matroid(set(rows)): mats.append(set(rows))
        if not all(x|y in rows for x in rows for y in rows): continue
        deg=tuple(sum(x>>i&1 for x in rows) for i in range(n))
        arms.setdefault((len(rows),deg),[]).append(rows)
    pairs=checks=0
    for (a,deg),As in arms.items():
        Bs=arms.get((a,tuple(a-v for v in deg)),[])
        for A in As:
            for B in Bs:
                pairs+=1
                # Sequential threshold coupling: enumerate histories with
                # rational weights; min(u,v) is the common-hole probability.
                state={(0,0):F(1)}
                for i in range(n):
                    step={}
                    mask=(1<<i)-1
                    for (s,t),weight in state.items():
                        l=[top^x for x in A if (top^x)&mask==s]
                        r=[top^x for x in B if (top^x)&mask==t]
                        u=F(sum(x>>i&1 for x in l),len(l))
                        v=F(sum(y>>i&1 for y in r),len(r))
                        for h,k,prob in ((0,0,1-max(u,v)),(1,0,max(0,u-v)),
                                         (0,1,max(0,v-u)),(1,1,min(u,v))):
                            if prob: step[s|h<<i,t|k<<i]=weight*prob
                    state=step
                assert all(sum(w for (s,t),w in state.items() if s==top^x)==F(1,a) for x in A)
                assert all(sum(w for (s,t),w in state.items() if t==top^y)==F(1,a) for y in B)
                holes={top^(x|y) for x in A for y in B}
                for I in mats:
                    if holes<=I:
                        assert a**5<=len(I)**7
                        checks+=1
    print('three-point balanced ordered pairs, admissible matroid covers',pairs,checks)

def highest_pairs():
    n=4
    mats=[{x for x in range(4) if k>>x&1} for k in range(1,16)]
    mats=[I for I in mats if is_matroid(I)]
    checks=unequal=0
    for bits in range(1<<15,1<<16):
        f=[x for x in range(16) if bits>>x&1]
        if any((x|y) not in f for x in f for y in f): continue
        deg=[sum(x>>i&1 for x in f) for i in range(4)]
        for i,j in combinations(range(4),2):
            rest=[v for v in range(4) if v not in (i,j)]
            if min(deg[i],deg[j])<max(deg[v] for v in rest): continue
            co=[x for x in f if (x>>i)&(x>>j)&1]
            h=len(co)
            a,b=deg[i]-h,deg[j]-h
            u=min(a,b)
            if not u: continue
            holes={sum((1-(x>>v&1))<<k for k,v in enumerate(rest)) for x in co}
            for I in mats:
                if holes<=I:
                    assert (a*b)**(5*u)<=len(I)**(7*(2*u+h))
                    checks+=1
                    unequal+=int(a!=b)
    print('four-point unrestricted highest-pair covers, including unequal sizes',checks,unequal)

if __name__=='__main__':
    analytic()
    counts=[]
    for n in range(1,5):
        count=0
        for bits in range(1,1<<(1<<n),2):
            ind={i for i in range(1<<n) if bits>>i&1}
            if is_matroid(ind):
                check(n,ind)
                count+=1
        counts.append(count)
    rng=Random(92026)
    for _ in range(128):
        n=rng.randrange(5,9)
        check(n,linear(n,[rng.randrange(16) for i in range(n)]))
    print('all labelled matroids n=1..4',counts,'random binary matroids',128)
    check_cells()

    balanced_arms()

    highest_pairs()
