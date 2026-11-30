"""Independent exact-integer verification of the continuous three-stage dual.

The only input is the published JSON multiplier file.  Logarithms are bounded
by a positive rational atanh series.  Square roots use integer square root.
No floating point, numerical solver, or third-party package is used.
"""
from functools import lru_cache
from fractions import Fraction
from math import isqrt
from pathlib import Path
import hashlib, json, sys

D=10**22
class Box:
    __slots__=('lo','hi')
    def __init__(self,lo,hi=None):
        self.lo=lo; self.hi=lo if hi is None else hi
    def __add__(a,b):
        return Box(a.lo+b.lo,a.hi+b.hi)
    def __sub__(a,b):
        return Box(a.lo-b.hi,a.hi-b.lo)
    def __mul__(a,b):
        terms=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi)
        return Box(min(terms)//D,-(-max(terms)//D))
    def times(a,n):
        return Box(a.lo*n,a.hi*n) if n>=0 else Box(a.hi*n,a.lo*n)
    def div(a,n):
        assert n>0
        return Box(a.lo//n,-(-a.hi//n))
    def root(a):
        assert a.lo>=0
        return Box(isqrt(a.lo*D),isqrt(a.hi*D)+1)
    def pos(a):
        return Box(max(0,a.lo),max(0,a.hi))
    def __repr__(a):
        return f'[{a.lo}/{D}, {a.hi}/{D}]'

def rat(a,b=1):
    assert b>0
    return Box(a*D//b,-(-a*D//b))

def dec(s):
    a=Fraction(str(s))
    return rat(a.numerator,a.denominator)

zero=rat(0); one=rat(1)
def add(it):
    ans=zero
    for z in it:ans=ans+z
    return ans

def log_1_to_2(a,b):
    assert b<=a<=2*b
    z=rat(a-b,a+b)
    z2=z*z; power=z; result=zero
    for j in range(30):
        result=result+power.div(2*j+1)
        power=power*z2
    assert 9*D<4*3**61
    return result.times(2)+Box(0,1)

LOG2=log_1_to_2(2,1)
@lru_cache(None)
def minus_log(a,b):
    assert 0<a<=b
    k=b.bit_length()-a.bit_length()
    if a<<k < b:k+=1
    assert b<=a<<k<2*b
    return LOG2.times(k)-log_1_to_2(a<<k,b)

@lru_cache(None)
def h(a,b):
    assert 0<=a<=b
    if a==0 or a==b:return zero
    return rat(a,b)*minus_log(a,b)+rat(b-a,b)*minus_log(b-a,b)
