"""Build the family in the rank reduction independently from its counting bound."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from random import Random

def closure(rows):
    out=set()
    for x in rows:
        if x not in out:
            out.update({x}|{x|y for y in out})
    return out

def all_full(n):
    for mask in range(1<<(1<<n)):
        rows={i for i in range(1<<n) if (mask>>i)&1}
        if (1<<n)-1 in rows and closure(rows)==rows:
            yield rows

def phases(f,n,k,t):
    high=sorted(range(n),key=lambda i:-sum(x>>i&1 for x in f))[:k-1]
    low=[i for i in range(n) if i not in high]
    tr=lambda x,cols:sum(((x>>v)&1)<<a for a,v in enumerate(cols))
    total=t+t*len(low)+t*t*len(high)
    out=[]
    for a in range(t):
        free=[j for j in range(t) if j!=a]
        frame=(1<<a)|(((1<<len(low))-1)<<(t+len(low)*a))
        phase=set()
        for w in product(f,repeat=t-1):
            row=frame
            for i,x in zip(free,w):
                row|=tr(x,low)<<(t+i*len(low))
                row|=tr(x,high)<<(t+t*len(low)+(a*t+i)*len(high))
            phase.add(row)
        out.append(phase)
    return out,total,len({tr(x,high) for x in f}),len({tr(x,low) for x in f}),low

def check(f,n,k,t):
    a,bits,K,N,low=phases(f,n,k,t)
    M=len(f)
    sizes=Counter()
    for r in range(1,t+1):
        for modes in combinations(range(t),r):
            rows={0}
            for j in modes:
                rows={x|y for x in rows for y in a[j]}
            assert len(rows)<=N**(t-r)*K**(r*(t-1))
            if r==1:assert len(rows)==M**(t-1)
            sizes[r]+=len(rows)
    base=set.union(*a)
    actual=closure(base)
    assert Counter((x% (1<<t)).bit_count() for x in actual)==sizes
    p=Fraction(max(sum(x>>i&1 for x in f) for i in low),M)
    limit=p+(1-p)/t
    for i in range(bits):
        on=sum(x>>i&1 for x in base)
        assert Fraction(on,len(base))<=limit
    assert sum(1 for x in actual if (x% (1<<t)).bit_count()>1)==len(actual)-len(base)
    return sizes,limit
def power_test(f,n,k,t,d):
    layers,bits,_,_,_=phases(f,n,k,t)
    tagmask=(1<<t)-1
    # Construct the amplified generators first, with one physical marker per phase.
    generators=set()
    for phase in layers:
        for word in product(phase,repeat=d):
            markers=word[0]&tagmask
            generators.add(markers|sum((z>>t)<<(t+i*(bits-t)) for i,z in enumerate(word)))
    counts=Counter(z&tagmask for z in closure(generators))
    one=Counter(z&tagmask for z in closure(set.union(*layers)))
    assert counts=={m:N**d for m,N in one.items()}
    return sum(counts.values())

def run():
    count=0
    for n in (2,3):
        for f in all_full(n):
            for k in range(2,n+1):
                check(f,n,k,2)
                count+=1
    rng=Random(120108)
    for _ in range(32):
        f=closure({7}|{rng.randrange(8) for i in range(3)})
        check(f,3,2,3)
    print('exhaustive (family,rank), t=2:',count,'random t=3:',32)
    # Non-asymptotic case where the mixed phase really is exponentially smaller.
    # Two phases, one high point, so the mixed layer is explicitly enumerable.
    f={0}|{1|(x<<1) for x in range(16)}
    sizes,bound=check(f,5,2,2)
    print('17-row input, t=2, phase counts, pure maximum bound:',dict(sizes),bound)
    for d in (1,2,4,8):
        # Each word has the same pair of phase indicators, each block is independent.
        num=sizes[2]**d
        den=num+2*(sizes[1]//2)**d
        print('copies,exact mixed fraction:',d,Fraction(num,den))
    for s in range(1,9):
        for j in range(1,20):
            M=2**(2*s*j)+1
            t=j+1
            for r in range(2,t+1):
                assert 2**(s*r*(t-1))<M**(r-1)
    print('strict mixed-size threshold checked at the first integer above each power')
    direct=[power_test(f,2,2,2,2) for f in all_full(2)]
    direct.append(power_test({0,1,3},2,2,3,2))
    print('synchronized square from actual generators, cases and largest closure:',len(direct),max(direct))
    c=Fraction(38494648,10**8); u=Fraction(384,1000)
    assert 649<=(1-c)/(c-u)<650 and 559**2<5*250**2
    print('rank corollary: at 48/125, twice the first strict exponent =',2*650)
if __name__=='__main__':
    run()
