"""Notes 59 and 61. Exact checks for the entropy loss of a ranked union.
No floating-point logarithms. The denominator 32 is a threshold on N.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import prod

s,k0,k1=Q(1,40),Q(191,250),Q(17,20)
c,eps=Q(10042663,25000000),Q(1,10**9)
D=1+k0+s*(1+k1)
A=D-(1+s)/2
rhos=(Q(0),Q(9,40))
params=(Q(1),Q(1,2),Q(31,40),Q(31,80))
weights=(k0,Q(1),s*k1,s)
L=Q(69314718,10**8)
U=Q(69314719,10**8)

def log_interval(v):
    # log(v) for v >= 1, scaled by powers of two
    assert v>=1
    k=v.bit_length()-1
    t=Q(v-2**k,v+2**k)
    z=2*sum(t**j/j for j in range(1,24,2))
    return k*L+z,k*U+z+2*t**25/(25*(1-t*t))

def limit_lower(w):
    # Lower bound on the loss in nats, valid for every N>=32.
    if w==1:
        return L-Q(1,2)-(U-Q(1,2)+(1+5*U)/12)/32**2
    main=sum(w**(2*j)/((2*j-1)*2*j*(2*j+1)) for j in range(1,25))
    return main-w*w/(6*(1-w)*32**2)

def fixed_lower(n,w):
    # Loss in nats for this N; symmetric power series needs no log.
    m=40
    a,b=w.numerator,w.denominator*n
    nums=[(a*(2*i+1-n))**2 for i in range(n)]
    powers=[1]*n
    total=Q()
    for i in range(1,m+1):
        powers=[x*y for x,y in zip(powers,nums)]
        total+=Q(sum(powers),b**(2*i)*n*2*i*(2*i-1))
    return total

def decimal_floor(x,d=9):
    k=int(x*10**d)
    return f'{k//10**d}.{k%10**d:0{d}d}'

def test_ranks():
    families=0
    for mask in range(1,1<<16):
        rows=[j for j in range(16) if mask>>j&1]
        if not all(mask>>(i|j)&1 for i,j in combinations(rows,2)):continue
        b=len(rows)
        count=[sum(1 for i in rows for j in rows if i|j==r) for r in rows]
        assert sum(count)==b*b
        assert all(sum(count[:j])<=j*j for j in range(1,b+1))
        ramp=[2*j+1 for j in range(b)]
        assert prod(k**k for k in count)>=prod(k**k for k in ramp)
        assert (count==ramp)==all(i|j==j for i,j in combinations(rows,2))
        families+=1
    print("Note 59. Four labelled coordinates, ranked pairs:",families)

def main():
    if not __debug__:raise RuntimeError("assertions required")
    t=Q(1,3)
    y=2*sum(t**j/j for j in range(1,24,2))
    assert L<y<y+2*t**25/(25*(1-t*t))<U
    assert L-Q(1,2)-(U-Q(1,2))/441-Q(1,252)>U/4
    assert 21**5334*2**2135>3**16000
    test_ranks()
    assert A==Q(5191,4000) and D==Q(7241,4000)
    assert c<1/2 and 11*c<5 and 11*c>1
    assert c*(A+D*Q(28,100))/(A-eps)<c/(1-c)
    assert 1-1/(2*U)<Q(28,100)
    assert c*A/(A-eps)>Q(4017065203,10**10)
    J=sum(k*limit_lower(w) for w,k in zip(params,weights))
    coeff=c*J/((A-eps)*U)
    assert coeff>Q(86,1000)
    print("Note 61. N>=32: coefficient of 1/log2(N) exceeds",decimal_floor(coeff))
    print("N    strict lower bound on p* (rounded down)")
    for n in [2,3,4,16,32,100,1000,10000,10**6,10**9,10**12,10**30,10**100]:
        Jn=J
        if n<32:
            Jn=sum(k*fixed_lower(n,w) for w,k in zip(params,weights))
        x=c*(A+Jn/log_interval(n)[1])/(A-eps)
        print(str(n) if n<10**10 else '10^'+str(len(str(n))-1),decimal_floor(x))
    print('PASS. Uses the local inequality of Note 55 as a premise for Note 61.')
if __name__=='__main__':main()
