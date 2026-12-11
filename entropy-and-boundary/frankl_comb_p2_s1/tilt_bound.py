"""Certified rational bounds on the projected 3:1 entropy argument."""
from functools import cache
from fractions import Fraction as Q
from fractions import Fraction
import json

scale=10**12

def reduced_log(x):
    # 1 <= x <= 2; tail of the atanh series bounded by a geometric series.
    y=(x-1)/(x+1)
    terms=18
    low=sum(2*y**(2*j+1)/(2*j+1) for j in range(terms))
    tail=2*y**(2*terms+1)/((2*terms+1)*(1-y*y))
    return low,low+tail
ln2=reduced_log(Q(2))
def natural_log(x):
    x=Q(x); k=0
    while x>=2:x/=2;k+=1
    assert x>=1
    lo,hi=reduced_log(x)
    return lo+k*ln2[0],hi+k*ln2[1]
@cache
def log_bounds(t):
    lo,hi=natural_log(t)
    return (lo*scale)//ln2[1], -((-hi*scale)//ln2[0])

def large_projection():
    l3,u3=natural_log(3)
    klo,khi=8*ln2[0]-3*u3,8*ln2[1]-3*l3
    # Round down before nesting the log to keep exact denominators small.
    logk_lo=natural_log(Q((klo*scale)//1,scale))[0]
    a_hi=Q(3,2)*u3-1-logk_lo
    assert a_hi<0 and a_hi/ln2[1]<-Q(2347,10000)
    assert (khi-Q(3,2)*l3)/ln2[0]<Q(8677,10000)
    for z in (Q(1),Q(223607,100000)):
        loss=Q(1,4)+z/2*(Q(61804,100000)*7/(7+Q(2347,10000)-Q(8677,10000)/z)-Q(1,2))
        assert loss<Q(37,93)
        simple=Q(1,4)+z/2*(Q(61804,100000)*5/(5+Q(2347,10000)-Q(8677,10000)/z)-Q(1,2))
        assert simple<Q(407,1000)

def main():
    # phi>1618033988/10^9. alpha=(3-sqrt(5))/2 > 381966011/10^9.
    assert 2236067976**2<5*10**18<2236067978**2
    phi_lo=1618033988
    alpha_lo=381966011
    def frequent(m):
        return (m+1)//2 if m<=50 else (alpha_lo*m+10**9-1)//10**9
    large_projection()
    worst=Fraction(0);params=None;tested=0
    for M in range(2,128):
        lm=log_bounds(M)[1]
        for a in range(2,M+1):
            for b in range(max(1,M-a),M+1):
                N=a+b
                if b<frequent(N):continue
                i=N-M;z=3*a+b
                # H projected = log Z - (3(a-i)log 3 + 4i log 4)/Z.
                ent=z*log_bounds(z)[0]-3*(a-i)*log_bounds(3)[1]-8*i*scale
                assert ent>0
                den=phi_lo*ent
                # integer lower bound on maximum tilted incidence W
                W=z-(z*z*lm*10**9)//den
                W=max(W,3*frequent(a)+1,frequent(b))
                num=N+z-2*W
                tested+=1
                if num*worst.denominator>worst.numerator*4*N:
                    worst=Fraction(num,4*N);params=[M,a,b,i,W]
    assert worst==Fraction(37,93)
    print(json.dumps(dict(M_below=128,checked=tested,worst=str(worst),parameters=params),indent=1))
if __name__=='__main__':main()
