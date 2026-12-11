"""Homogeneous tests for whole-pair and same-cut returns with the original prices."""
from intercept import h,LN2,brentq


def slope(p):
    s=1-p
    return h(s*s)-h(s)+(2*s-1)*(LN2-h(s))


if __name__=="__main__":
    print("both-arm homogeneous supremum",brentq(slope,.38197,.395))
    for j in (3,4,6,10,20):
        a=2.**-j
        s=1/(2*(1-a))
        z=s*s+2*a*s*(1-s)
        theta=(.5-z)/(s-z)
        assert 0<theta<1
        print("same-cut, B=T=0: arity,p,theta,margin",j,1-s,theta,LN2-h(s))
    # Uniform derivative certificate on 0.5 <= s <= 0.619.
    # d'(s) = 2s h'(s^2)-h'(s) > 0 as s^2 < 1/2 <= s.
    # [(2s-1)(ln2-h(s))]' is nonnegative there as well.
