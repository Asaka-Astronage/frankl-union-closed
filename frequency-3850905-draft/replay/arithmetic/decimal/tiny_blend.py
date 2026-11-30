"""Bound the entropy deficit by two robust output amplitudes before squaring."""
from fractions import Fraction as F
from math import isqrt
BANK=(('2.03','2.46','.115','.37'),)
def rows(s,w,r):
    s,w,r=map(F,(s,w,r));values=[]
    for i,row in enumerate(BANK):
        m,c,a,b=map(F,row);beta=max(0,s-c*w);t=min(1/(m*w),4*beta*m/r);K=1+2*t*beta/m-t*t*r/(4*m*m)
        unit=10**8;rt=F(isqrt((K*unit**2).__floor__()),unit)
        values.append((1/(a/rt+b)**2,i))
    best,i=max(values);return i,best
