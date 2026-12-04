"""Integer certificate of packet slack for a viable finite set of parameters."""
from fractions import Fraction
from math import ceil


def main():
    d,g,f,b = 4,4096,300,4096
    logP = 2*g
    P = 1<<logP
    k0 = logP+2
    layers = ceil(k0/g)
    delta = 2*layers
    assert layers*f < g//2 and g>4
    # Missing one letter on each of g-2 coordinates. Count the union of all
    # normal boxes and then all possible nonconstant tail modifications.
    added = (d-1)*k0*d**2*(d-1)**(g-2)
    added += (d-1)*(g*g*d*d+g*d)*2**delta
    assert added * (1<<1000) < P
    eta = Fraction(1,5*d*(d-1))
    for mass in (2*P, 2*P-(2*P>>20)):
        roots = mass-P-added
        assert roots>0 and 2**k0-2 >= ceil_div(mass-P,d-1)
        # Rounding equally across the roots changes any one bit count by at
        # most d. Check the least possible numerator of the physical deficit.
        deficit = Fraction(roots,d*(d-1))-added-d
        assert deficit >= eta*mass
    assert f*eta>4 and Fraction(2,1<<20)<(f*eta-1)/(2*b)
    print('finite four-letter certificate: g,f,b,edges per root,max degree',
          g,f,b,k0,delta)
    print('ordinary extra + tails < P / 2^1000; both integer targets have drop >=',eta)
    print('per-class aggregate margin f*eta-1 =',f*eta-1)
    for n in (31,103):
        # eps=1/16; log2(4*b/eps)=18 here.
        ell = ceil_div(f*n+18,logP)
        sparse = f*n-n*logP
        dense = f*n-ell*logP
        assert 0<ell<=n and -18-logP < dense <= -18
        print('n, dense ell, sparse/dense log2(T/P^(bn))',n,ell,sparse,dense)


def ceil_div(a,b):
    return (a+b-1)//b


if __name__=='__main__':
    main()
