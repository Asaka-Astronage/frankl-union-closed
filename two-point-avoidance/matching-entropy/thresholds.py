"""Outward Decimal logs with rational interval operations for the sharp caps."""
from decimal import Decimal,localcontext
from fractions import Fraction as R
from itertools import product
from math import ceil
class I:
    def __init__(s,l,h=None):
        s.l,s.h=R(l),R(h if h!=None else l)
        assert s.l<=s.h
    def __neg__(s):return I(-s.h,-s.l)
    def __add__(s,t):
        t=iv(t);return I(s.l+t.l,s.h+t.h)
    __radd__=__add__
    def __sub__(s,t):return s+-iv(t)
    def __rsub__(s,t):return iv(t)+-s
    def __mul__(s,t):
        t=iv(t);v=[a*b for a,b in product((s.l,s.h),(t.l,t.h))]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(s,t):
        t=iv(t);assert t.l>0
        return s*I(1/t.h,1/t.l)
    def __rtruediv__(s,t):return iv(t)/s
    def sign(s):
        assert s.l>0 or s.h<0
        return 1 if s.l>0 else -1
    def show(s,scale=10**12):
        return (int(s.l*scale//1),ceil(s.h*scale))
def iv(t):return t if isinstance(t,I) else I(t)
def log(x):
    x=iv(x);assert x.l>0
    def ln(n):
        if n==1:return I(0)
        with localcontext() as ctx:
            ctx.prec=45
            v=Decimal(n).ln()
            return I(v.next_minus(),v.next_plus())
    def at(t):return ln(t.numerator)-ln(t.denominator)
    return I(at(x.l).l,at(x.h).h)
def cells(i,p,z):
    if i==0:
        a=(1-p)/((1+z)*(1+z))
        b=a*z;c=b*z;d=p-b-2*c
    else:
        q=(1-p)*(1-p) if i==1 else I(1)/3
        d=z;a=3*q-2+3*p-d;b=2-3*p-2*q+d;c=q-1+2*p-d
    return a,b,c,d
def slope(vals):
    a,b,c,d=vals
    return log(d/a)+3*log(b/c)-1/d
def objective(vals):
    a,b,c,d=vals
    return a*log(a/d)+3*b*log(b/d)+3*c*log(c/d)
def verify():
    for i,left in enumerate([337086889490,435391522156,427106964965]):
        p=I(R(left,10**12),R(left+1,10**12))
        assert p.h*32768<[11046,14267,13996][i]
        z0,z1=([(R('.16'),R('.19')),(R('.158'),R('.160')),(R('.158'),R('.160'))])[i]
        abc=cells(i,p,I(z0,z1))
        assert min(t.l for t in abc)>0
        a,b,c,d=abc;L=log(a/b);M=log(b*b/(a*c))
        if i==0:assert L.l>0
        if i==1:assert M.l>0 and (L+M*p).l>0
        if i==2:assert M.l>0 and (L+2*M).l>0
        def sg(t,z):return slope(cells(i,t,iv(z))).sign()*(-1 if not i else 1)
        assert sg(p,z0)<0<sg(p,z1)
        print('type',i,'p bracket *1e12',p.show())
        for t in (p.l,p.h):
            u,v=z0,z1
            for _ in range(53):
                mid=(u+v)/2
                if sg(I(t),mid)>0:v=mid
                else:u=mid
            vals=cells(i,I(t),I(u,v))
            D=objective(vals)
            assert D.sign()==(1 if t==p.l else -1)
            print(' cells *1e12',[s.show() for s in vals],'Dinf *1e16',D.show(10**16))
    # Rational negative tables: per cell, ordered by rank.
    for a,b,c,d in [(480,84,14,226),(424,91,19,246),(389,94,23,260)]:
        assert a+3*(b+c)+d==1000
        A=[a,b,b,c,b,c,c,d]
        v=[I(R(i,1000)) for i in A]
        print('table',A,'/1000 cap',b+2*c+d,'Dinf',objective([v[0],v[1],v[3],v[7]]).show())
        assert objective([v[0],v[1],v[3],v[7]]).h<0
        for j in (2,3,4,5,8,12,16,24):
            out=[sum(A[y] for y in range(8) if x|y==x)**j for x in range(8)]
            for k in [1,2,4]:
                for t in range(8):
                    if k&t:out[t]-=out[t^k]
            assert sum(out)==1000**j and min(out)>=0
            D=sum((v[t]-R(out[t],1000**j))*log(v[t]) for t in range(8))
            print(' j',j,'D *1e9',D.show(10**9))
            if j==2:assert D.l>0
            if j==24:assert D.h<0
if __name__=='__main__':verify()
