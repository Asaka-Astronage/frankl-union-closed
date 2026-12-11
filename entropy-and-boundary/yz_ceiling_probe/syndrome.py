"""Posterior count pairs in a complemented parity-block prefix construction."""
from intercept import h
from math import log


def run(m,q):
    b=m/q
    limit=(q*q,2*q*(1-q),0.,2*m*q/(m+q))
    print("mean, q, live probability, limiting two coarse pairs",m,q,b,limit)
    for bits in (4,8,16,32):
        M=2**bits
        zero=b*b+(1-b)**2/(M-1)
        both=b*b/zero
        mixed=2*b*(1-b)/(1-zero)
        p0=q*q*both
        t0=2*q*(1-q)*both
        t1=q*mixed
        g=zero*h(p0)-b*b*h(q*q)
        assert abs(zero*p0-m*m)<1e-14
        assert abs(zero*t0+(1-zero)*t1-2*m*(1-m))<1e-14
        print("bits, Pr[syndrome xor=0], p0, t0, p1, t1, count gap",bits,zero,p0,t0,0.,t1,g)


if __name__=="__main__":
    for q in (.685,.85):
        run(.609,q)
