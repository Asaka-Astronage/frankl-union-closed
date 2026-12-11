"""Outward interval checks for numerical signs used in the proofs."""
from fractions import Fraction as F
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'yz_exterior_audit'))
from dint import I, D, h
from finite_exact import jp

s=F(6112,10000)
t=(F(1,2)-s*s)/(s-s*s)-F(14,1000)
L=F(955,100)*(2*s-1)
a=F(103,800)
log2=I(2).log()
for m in [F(2,3),F(4,5)]:
    d=m*m*(log2-h(I(F(1,4))))
    for k in (3,4):
        lost=I((1-t)*(m*m-m**k))*log2
        # Conservative endpoint lower witness from the S13 finite dual.
        extra=I(a*m*m)*(2*h(I(F(1,4)))-log2-jp(F(1,2),F(1,2)))
        upper=d+I(2*a*m*(1-m))*log2+extra-I(L)*lost
        print('m,k',m,k,'C_k minus gate per bit',-lost,'upper on full plug-in residual',upper)
        if m==F(2,3):assert upper.hi<D('-.002')
m=F(6112,10000); q=F(86,100); b=m/q
T=F(955,100); gamma=2*m-1; abar=F(103,800)
u=I(b*b)*h(I(q*q)); E=I(b)*h(I(q))
row=I(T+abar/gamma)*(u-I(2*m)*E)+I(T*gamma)*u
print('coarse B.2 exterior site at no-copy zero/live record, entropy and row',E,row)
assert E.hi<D('.295') and row.hi<0
m=F(2,3)
for k in (3,4):
    # Conditional failure after attaching the three-word branch to a base of
    # 2^6 rows, with all six original sites retained. Bounded bad-mask error.
    pi=F(3,64+3)
    miss=(1-t)**12
    normalized=(1-miss)*pi*(1-t)*(m**k-m*m)+miss
    print('gated attachment',k,'upper slack / ln(2)',normalized)
    assert normalized<0

edges=[(1<<i)|(1<<((i+1)%5)) for i in range(5)]
weights=[F(3,5)**x.bit_count()*(1+F(sum(x&edge==edge for edge in edges),5)) for x in range(32)]
pmin=min(weights)/sum(weights)
# 2*5*exp(-128/8) < 1/500000.
assert I(5000000).log().hi < 16
assert I(F(4,500000)/pmin).hi < I(F(25,21)).log().lo
assert I(F(50,11)).log().hi<2
print('finite Gaussian signs: cyclic tilt at all t_i=128; .39 product at all t_i=16')
reserve_cell=h(I(F(1,3)))-I(F(2,3))*log2
assert reserve_cell.lo>D('.174')
print('capped-attachment conditional reserve',reserve_cell)
