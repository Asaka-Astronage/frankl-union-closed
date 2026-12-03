"""Outward-rounded base-two logarithms and Shannon entropies using rational arithmetic."""
from fractions import Fraction as F
from functools import lru_cache

SCALE=10**11

def scaled(lower,upper):
    return (F((lower*SCALE).__floor__(),SCALE),F((upper*SCALE).__ceil__(),SCALE))

def ln_unit(x):
    t=(x-1)/(x+1)
    assert 0<=t<=F(1,3)
    tt=t*t
    term=t;total=0
    for k in range(16):
        total+=2*term/(2*k+1)
        term*=tt
    return total,total+2*term/(33*(1-tt))

LN2=ln_unit(F(2))

@lru_cache(None)
def log_bounds(x):
    x=F(x)
    assert x>0
    if x<1:
        u,v=log_bounds(1/x)
        return -v,-u
    power=x.numerator.bit_length()-x.denominator.bit_length()
    if x<(1<<power):power-=1
    a,b=ln_unit(x/(1<<power))
    return scaled(power+a/LN2[1],power+b/LN2[0])

@lru_cache(None)
def binary(p):
    if not p or p==1:return (F(0),F(0))
    q=1-p
    a,b=log_bounds(1/p);c,d=log_bounds(1/q)
    return scaled(p*a+q*c,p*b+q*d)

def entropy(probs):
    lo=hi=0
    for p in probs:
        if p:
            l,h=log_bounds(1/p)
            lo+=p*l;hi+=p*h
    return scaled(lo,hi)
