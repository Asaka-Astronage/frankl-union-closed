"""Directed parameters for the replicated bulk and rare product construction.
Keep the tiny hole probability symbolic to avoid cancellation in 1 - 2^-65536.
"""
from fractions import Fraction as F
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'yz_exterior_audit'))
from dint import I, D, h

def limiting_margin(b):
    w=2*b-b*b
    return h(I(b))-h(I(w))-I((1-2*b)*b*(1-b))*I((1-b)/b).log()

for b in map(F,['.39991105142','.39991105144']):
    val=limiting_margin(b)
    print('limiting margin',b,val)
    assert val.hi<0 if b<F('.39991105143') else val.lo>0

b=F('.39992')
w=2*b-b*b
epsilon=F(1,10**12)
p=b+epsilon*(w-b)
K=65536
# D=2^(K+64), d=2^-K, e*D*d=e*2^64.
e=F('.097405')/(K*F('.693147')*2**64)
edh=I(e*2**64)
d=I(0,D('1e-30'))
q=1-d
log_odds=K*I(2).log()+I(D('-2e-30'),0)
h_over_d=K*I(2).log()+I(D('0.999999999999999999999999999999'),1)
strength=edh*q*log_odds
required=I((1-e)*p*(1-p))*I((1-b)/b).log()
startup=h(I(w))-I((1-e)*(1-epsilon))*h(I(b))+edh*(h_over_d-2*I((1-e)*b)*log_odds)
# Test e*(2M-U) instead of huge D. 2M-U>A ensures the initial
# independent-label endpoint bounds every possible posterior label correlation.
slope=edh*(h_over_d+log_odds*(q-I(2*b)))-I(e)*h(I(w))
print('frequency upper',I(p+e),'guard strength minus required',strength-required)
print('weak aggregate upper / group',startup,'e*(2M-U-A)',slope)
assert (strength-required).lo>D('.00001') and startup.hi<D('-.000001')
assert slope.lo>0 and p+e<F('.399921')
# n=D^100, delta=D^-12, kappa=D^-15. Store the dimensions by their
# base-two exponents. The remaining comparisons only need D >= 2^100.
logD=(K+64)*I(2).log()
assert logD.hi<50000 and K+64>100
assert I(e).log().lo> -80 and (q-I(w)).lo>D('.35')
assert (strength-required).lo>D('.00001')
assert 2**64 > 20
assert 2**100 > 10**10 * 2**64
assert I(F(2**8500,16)).lo>(1000*logD).hi
print('explicit n=2^',100*(K+64),' physical sites=2^',101*(K+64),sep='')
