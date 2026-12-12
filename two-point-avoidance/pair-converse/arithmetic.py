from decimal import Decimal, localcontext
from fractions import Fraction as F
from functools import cache
from math import ceil
@cache
def ln(n):
    if n==1:return F(0),F(0)
    assert n>0
    with localcontext() as c:
        c.prec=40
        v=Decimal(n).ln()
        return F(v.next_minus()),F(v.next_plus())
def log(x):
    i,j=ln(x.numerator);u,v=ln(x.denominator)
    return i-v,j-u
def compare(u,v):
    # product of i**x > product of i**y
    return sum(ln(i)[0]*x for i,x in u if x)>sum(ln(i)[1]*x for i,x in v if x)
