"""Certify a scalar Gram lower table by binary entropy chords, with exact fallback."""
from functools import cache
from fractions import Fraction as F
from math import lcm
from check384 import hlo
PANELS=8192
HEIGHT=1<<85

@cache
def nodes():
    return [(HEIGHT*hlo(F(i,PANELS))).__floor__() for i in range(PANELS+1)]

def verify_scalar(x,amp,vol,f,pairs,feature_scale):
    grid_den=lcm(*(v.denominator for v in x))
    amp_den=lcm(*(v.denominator for v in amp))
    den=lcm(grid_den**2,vol.denominator*amp_den**2)
    xx=[int(v*grid_den) for v in x]
    aa=[int(v*amp_den) for v in amp]
    ff=[int(v*feature_scale) for v in f]
    assert all(F(v,feature_scale)==w for v,w in zip(ff,f))
    pscale=den//grid_den**2
    ascale=vol.numerator*(den//(vol.denominator*amp_den**2))
    table=nodes();factor=feature_scale**2;rhs_scale=den*HEIGHT
    for i,j in pairs:
        num=xx[i]*xx[j]*pscale+aa[i]*aa[j]*ascale
        assert 0<=num<=den
        k,left=divmod(PANELS*num,den)
        height=den*table[k]
        if left:height+=left*(table[k+1]-table[k])
        if height*factor<ff[i]*ff[j]*rhs_scale:
            assert f[i]*f[j]<=hlo(F(num,den)),('scalar phase',i,j)
