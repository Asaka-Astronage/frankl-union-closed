"""Reuse the five upper tag blocks as disjoint subsets of the first lower B block."""
from math import comb
from one_baseline import census,r,v,b,g,z,e,M

def bounded_popcount(M,k):
    # Count 0<=a<=M of weight <=k using the first differing bit.
    n=0
    for j in reversed(range(M.bit_length())):
        if M>>j&1:
            n+=sum(comb(j,i) for i in range(min(j,k)+1))
            k-=1
            if k<0:return n
    return n+1

def merged():
    d=census()
    assert g*z<b and M<1<<z
    overlaps=1+g*(bounded_popcount(M,e)-1)
    raw=1+g*sum(x.bit_count()<=e for x in range(1,M+1))
    assert raw==overlaps
    F=d['F']-overlaps;D=d['D']-overlaps
    B=d['B']-overlaps
    C=d['W_C_after']-overlaps;W=d['W_nonC_after']-overlaps
    # A B-point outside the reused positions attains the incidence upper bound.
    assert 2*B<F and 2*max(C,W)<D
    return dict(points=r*(v+b),overlap=overlaps,F=F,D=D,whole_B_max=B,
                W_C_after=C,W_nonC_after=W,margin_first=F-2*B,margin_second=D-2*max(C,W))
if __name__=='__main__':
    for k,a in merged().items():print(k,a)
