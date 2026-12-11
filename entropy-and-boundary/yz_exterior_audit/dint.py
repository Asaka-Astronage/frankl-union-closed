"""Closed Decimal intervals. Directed contexts for arithmetic, faithful nearest rounding
plus one representable neighbour for Decimal's correctly rounded log and square root."""
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, getcontext
from fractions import Fraction
from functools import lru_cache
getcontext().prec = 48
down=Context(prec=42,rounding=ROUND_FLOOR)
up=Context(prec=42,rounding=ROUND_CEILING)
near=Context(prec=42)
class I:
    __slots__=('lo','hi')
    def __init__(self,x,y=None):
        if isinstance(x,Fraction):
            a,b=D(x.numerator),D(x.denominator)
            self.lo,self.hi=down.divide(a,b),up.divide(a,b)
        else:
            self.lo,self.hi=D(x),D(x if y is None else y)
    def __neg__(s):return I(s.hi.copy_negate(),s.lo.copy_negate())
    def __add__(s,o):
        o=box(o)
        return I(down.add(s.lo,o.lo),up.add(s.hi,o.hi))
    __radd__=__add__
    def __sub__(s,o):return s+-box(o)
    def __rsub__(s,o):return box(o)+-s
    def __mul__(s,o):
        o=box(o)
        p=[(x,y) for x in (s.lo,s.hi) for y in (o.lo,o.hi)]
        return I(min(down.multiply(x,y) for x,y in p),max(up.multiply(x,y) for x,y in p))
    __rmul__=__mul__
    def __truediv__(s,o):
        o=box(o)
        assert o.lo*o.hi>0
        return s*I(down.divide(D(1),o.hi),up.divide(D(1),o.lo))
    def __rtruediv__(s,o):return box(o)/s
    def sq(s):
        a=max(abs(s.lo),abs(s.hi))
        b=0 if s.lo<=0<=s.hi else min(abs(s.lo),abs(s.hi))
        return I(down.multiply(b,b),up.multiply(a,a))
    def root(s):
        assert s.hi>=0
        return I(max(D(0),near.next_minus(near.sqrt(max(0,s.lo)))),near.next_plus(near.sqrt(s.hi)))
    def log(s):
        assert s.lo>0
        return I(near.next_minus(near.ln(s.lo)),near.next_plus(near.ln(s.hi)))
    def __repr__(s):return f'[{s.lo},{s.hi}]'
def box(x):return x if isinstance(x,I) else I(x)
@lru_cache(maxsize=60000)
def hp(x):
    if x in (0,1):return I(0)
    t=I(x)
    return -t*t.log()-(1-t)*(1-t).log()
def h(t):
    t=box(t)
    l,r=max(0,t.lo),min(1,t.hi)
    assert l<=r
    return I(min(hp(l).lo,hp(r).lo),hp(max(l,min(r,D('.5')))).hi)
