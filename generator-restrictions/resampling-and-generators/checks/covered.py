"""Exact rational comparisons for Note 22, including the boundary with a triple.
No numerical optimization is needed. All logarithms are compared by powers.
"""
from fractions import Fraction as Q

def check(ok,*why):
    if not ok:
        raise ArithmeticError(why)

def lg_gt(x,y):
    x=Q(x); y=Q(y)
    return x**y.denominator>Q(2)**y.numerator

def pair():
    # Two exterior coordinates: (1+2s)^2 <= (1+s)^3 for integer s>=2.
    # With one coordinate: 6(1+12k) <= (k+2)^4, k>=1, tangent at 1.
    check(1+4<=2**3 and 2**2-2-1>=0)
    check(6<=2**4 and 6*13<=3**4 and 6*12<=4*3**3)
    check(13<=2**4 and 12<=4*2**3)
    # The average log-weight for one exterior coordinate, divided by 4,
    # is at least (log2(12)/2 + log2(6)/4)/4.
    check(12**2*6>3**6)
    check(lg_gt(3,Q(198,125)))
    check(3**3<2**5 and 3**9<2**16)
    check(3*Q(139,200)**3>1 and 3**3*Q(67,100)**8>1)
    print('pair constants verified')

def step(m,k,n):
    check(n>=k and m**4<=n**3*(n-k),'recurrence',m,k,n)

def prefixes():
    # Direct comparison for the first two singletons, cut 159/500.
    c=Q(159,500)
    check(c*Q(67,50)**4>=1 and (1-c)**3*Q(67,50)**4>=1)
    # First three entries counted with multiplicities.
    step(Q(67,50),1,Q(42,25))
    step(1,Q(139,100),Q(42,25))
    # For m=1,2,3 and m+b>=4 the smallest possible last block.
    for size,m in enumerate([Q(1),Q(139,100),Q(42,25)],1):
        b=4-size
        k=[None,Q(1),Q(139,100),Q(3,2)][b]
        step(m,k,Q(2))
    # For b>=3, the right hand side at n=(size+b)/2 is n^3 size/2.
    for size,m in enumerate([Q(1),Q(139,100),Q(42,25)],1):
        step(m,Q(3,2),Q(size+3,2))
    step(Q(42,25),Q(139,100),Q(5,2))
    # Remaining sizes, b=1,2. Suffices to check size=4 by monotonicity.
    for b,k in [(1,Q(1)),(2,Q(139,100))]:
        step(2,k,Q(4+b,2))
    print('prefix bounds through size 4 verified, including induction bases')

def boundary():
    t=Q(441,125)
    # ln 2 < 7/10 by a lower Taylor sum for exp(7/10).
    x=Q(7,10)
    check(1+x+x*x/2+x**3/6>2 and 4/x>Q(57,10))
    check((t-2)/3>4-t)
    r=Q(57,10)*(t-2)/t
    check(r>Q(617,250))
    check(lg_gt(Q(181,1000),-Q(617,250)))
    check(Q(1181,2000)**441<Q(79,200)**250)
    check(lg_gt(Q(800,679),(4-t)/2))
    print('3 and 4 boundary: threshold',4-t,'last exponent',r)

def independent():
    # Upper bound for the recursive constant by composition, separate
    # from the induction. Covers all linear extensions after their
    # trace sizes have been fixed. A leading pair followed by size 1
    # has the improved constant in this choice of order.
    def grow(m,k):
        lo=0;hi=100000
        while lo+1<hi:
            mid=(lo+hi)//2
            if mid**3*(mid-k)>=m**4:hi=mid
            else:lo=mid
        return hi
    U=10000
    def visit(rest,seq=()):
        if not rest:
            yield seq
        for r in range(1,rest+1):
            yield from visit(rest-r,seq+(r,))
    for n in range(4,13):
        top=0
        for seq in visit(n):
            if seq[:2]==(1,1):
                m=13400;seq=seq[2:]
            elif seq[:2]==(2,1):
                m=13400;seq=seq[1:]
            else:m=0
            for b in seq:
                m=grow(m, U if b==1 else 13900 if b==2 else b*U//2)
            check(2*m<=U*n,n,m,seq)
            top=max(top,m)
        print('compositions',n,2**(n-1),'maximum rounded bound',Q(top,U))

if __name__=='__main__':
    pair()
    prefixes()
    boundary()
    independent()
    print('PASS')
