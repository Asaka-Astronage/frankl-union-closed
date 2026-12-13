"""Exact scalar checks for the deletion lemma. Python >=3.9, standard library.
No imported theorem is verified by this file.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial

def require(ok):
    if not ok:
        raise ArithmeticError("comparison failed")

def log_small(x):
    # x in [1,2].  Sum 28 positive terms in the atanh expansion.
    require(1<=x<=2)
    u=(x-1)/(x+1)
    y=sum(2*u**(2*i+1)/(2*i+1) for i in range(28))
    return y,y+2*u**57/(57*(1-u*u))

@lru_cache(None)
def log_bounds(x):
    x=Q(x)
    require(x>0)
    if x<1:
        lo,hi=log_bounds(1/x)
        return -hi,-lo
    shift=0
    while x>2:
        x/=2
        shift+=1
    lo,hi=log_small(x)
    a,b=log_small(Q(2))
    return lo+shift*a,hi+shift*b

def entropy(x,upper):
    if x in (0,1):
        return Q(0)
    return -x*log_bounds(x)[not upper]-(1-x)*log_bounds(1-x)[not upper]

def exp_upper(x,n=24):
    x=Q(x)
    require(0<=x<n+2)
    return sum(x**j/factorial(j) for j in range(n+1))+x**(n+1)/factorial(n+1)/(1-x/(n+2))

def entropy_cost(a=Q(5,7),weight=3,k=256):
    # q(r) increasing. Concavity gives min h(q) at one endpoint.
    def out(r):
        return r-a*r*(1-r)
    bounds=[]
    for i in range(k):
        l,r=Q(i,k),Q(i+1,k)
        middle=min(r,max(l,Q(1,2)))
        bound=(a*middle*(1-middle)*log_bounds(weight)[1]+entropy(middle,True)
               -min(entropy(out(l),False),entropy(out(r),False)))
        bounds.append(bound)
    return max(bounds)

def main():
    a,c,t,L=Q(5,7),Q(40111,100000),Q(9,4),4
    A=entropy_cost()
    require(A<Q(36,100))
    require(exp_upper(t)<Q(19,2) and log_bounds(4)[1]<Q(7,5))
    gamma=(Q(19,2)-1-t)/(L-1)
    margin=a*t*c*(1-c)-Q(36,100)
    slope=(a*18-Q(7,5))/(1-c)-L/(1-c)-t-gamma*L-a*t*(1-c)
    require(margin>0 and slope>0)
    require(log_bounds(10**8)[0]>18)
    p=(4-9*c)/(3-6*c)
    require((4-3*p)==c*(9-6*p))
    print("cost < 0.36, maximum upper bound rounded up to 1e-6:",-(-A*10**6//1),"/ 1000000")
    print("Gamma upper",gamma,"constant margin",margin,"slope margin",slope)
    print("p cutoff",p,"gap 2-3p",2-3*p)
    print("All exact comparisons passed.")

if __name__=="__main__":
    main()
