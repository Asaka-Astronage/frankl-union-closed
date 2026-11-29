"""Fixed, multiplicative intervals. Integer powers enclose logarithms in base 2."""
from fractions import Fraction as Q
from functools import cache

ONE = Q(1)
SCALE = 2048
LN2_LO = Q(69314718, 10**8)
LN2_HI = Q(69314719, 10**8)


@cache
def ceiling_ln(k):
    bit = (k**SCALE).bit_length()  # 2**(bit-1) <= k**SCALE < 2**bit
    return Q(bit, SCALE) * LN2_HI


def run():
    # Bound ln(2) independently by integrating 2/(1-x*x) up to 1/3.
    terms = [Q(2, (2*j+1)*3**(2*j+1)) for j in range(12)]
    assert LN2_LO < sum(terms) < sum(terms) + Q(9,8)*Q(2,25*3**25) < LN2_HI
    mins = [ONE, ONE]
    blocks = represented = 0
    for n in range(27,64):
        t = n-4
        left = 62*n+4
        stop = 2**((n+3)//2-1)
        while left<=stop:
            right = min(stop, left*11//10)
            represented += right-left+1
            blocks += 1
            x = Q(t,left)
            j = 1+Q(2,t)
            # delta is (m_star-eta)/eta.
            delta = Q(4*(left+t),t*(left-4))
            blank = delta/(1-x)
            marginal = (j+blank)*x
            assert (1+marginal)/2 < Q(511,1000)
            def cap(dim):
                log_empty = dim*(marginal-LN2_LO)
                assert ceiling_ln(right)+log_empty>0
                var = Q(5*4**dim,2)*blank**2*x
                return blank*(ceiling_ln(right)+log_empty)+var+dim*marginal**2/(4*x)
            upper = (1+x)*delta+x
            abs_pair = max(upper,4*(cap(2)-1))
            p,r = j*x,abs_pair*x
            distortion = 2*p+r
            assert upper<1 and distortion<1
            ax,by = Q(199,500),Q(83,250)
            single = p + ax*(2*p*p+r)+by*p*(1+r)
            pair = r + 2*ax*p*(1+r)+by*r*r
            or_margin = 1-(ax+single)**2-max(2*upper,abs_pair*(Q(3,20)+4*single+pair))
            or_margin -= distortion**2/(x*(1-distortion))
            coef3 = Q(200,199)*delta
            coef2 = upper+j*distortion+(2+distortion)*coef3
            tri_margin = min(3*v-coef2*v*v-coef3*v**3 for v in (Q(1,2),ONE))-cap(3)
            assert min(or_margin,tri_margin)>0,(n,left,right)
            mins = [min(a,b) for a,b in zip(mins,(or_margin,tri_margin))]
            left = right+1
    print(blocks, represented, [int(m*1000000) for m in mins])


if __name__ == '__main__':
    run()
