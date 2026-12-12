"""Outward Decimal intervals. No binary floats used in verification."""
from decimal import Decimal as D, getcontext, ROUND_HALF_EVEN
from functools import lru_cache
getcontext().prec=50
getcontext().rounding=ROUND_HALF_EVEN

class I:
 __slots__=('l','u')
 def __init__(self,l,u=None):
  assert not isinstance(l,float) and not isinstance(u,float)
  self.l=D(l);self.u=self.l if u is None else D(u)
  assert self.l<=self.u
 def __repr__(self):return f'[{self.l},{self.u}]'
 def __add__(self,y):
  y=iv(y)
  return I((self.l+y.l).next_minus(),(self.u+y.u).next_plus())
 __radd__=__add__
 def __neg__(self):return I(self.u.copy_negate(),self.l.copy_negate())
 def __sub__(self,y):return self+(-iv(y))
 def __rsub__(self,y):return -self+y
 def __mul__(self,y):
  y=iv(y)
  r=self.l*y.l,self.l*y.u,self.u*y.l,self.u*y.u
  return I(min(r).next_minus(),max(r).next_plus())
 __rmul__=__mul__
 def inv(self):
  assert self.l>0
  return I((1/self.u).next_minus(),(1/self.l).next_plus())
 def __truediv__(self,y):return self*iv(y).inv()
 def __rtruediv__(self,y):return self.inv()*y
 def sq(self):
  a=self.l*self.l;b=self.u*self.u
  return I(0 if self.l<=0<=self.u else min(a,b).next_minus(),max(a,b).next_plus())
 def __pow__(self,k):
  assert k>=0 and isinstance(k,int)
  if k==0:return I(1)
  if k==1:return self
  if k%2:return self*(self**(k-1))
  return (self**(k//2)).sq()
 def log(self):
  assert self.l>0
  return I(self.l.ln().next_minus(),self.u.ln().next_plus())
 def root(self): # radicand known nonnegative
  assert self.u>=0
  return I(0 if self.l<=0 else self.l.sqrt().next_minus(),self.u.sqrt().next_plus())
 def absmax(self):return max(abs(self.l),abs(self.u))
def iv(x):return x if isinstance(x,I) else I(x)
@lru_cache(None)
def hp(t):
 if t==0 or t==1:return I(0)
 assert 0<t<1
 x=I(t)
 return -x*x.log()-(1-x)*(1-x).log()
def h(x): # argument known to be a probability
 x=iv(x);a=max(x.l,D(0));b=min(x.u,D(1));assert a<=b
 A=hp(a);B=hp(b)
 return I(min(A.l,B.l),hp(D('.5')).u if a<=D('.5')<=b else max(A.u,B.u))
def dh(x):return ((1-x)/x).log()
