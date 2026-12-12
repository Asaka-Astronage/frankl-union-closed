"""Integer intervals for a two-coordinate cross entropy bound. Endpoints are inclusive."""
from fractions import Fraction as Q
from decimal import Decimal,getcontext
from functools import lru_cache
from collections import Counter
getcontext().prec=40
D=10**12
def ceildiv(x,y):return -((-x)//y)
def val(x):return (x,x) if type(x)==int else x
def plus(*A):return tuple(map(sum,zip(*map(val,A))))
def sub(x,y):
    a,b=val(x);c,d=val(y)
    return a-d,b-c
def mul(x,y):
    a,b=val(x);c,d=val(y)
    L=[a*c,b*c,a*d,b*d]
    return min(L)//D,ceildiv(max(L),D)
def div(x,y):
    a,b=val(x);c,d=val(y)
    assert a>=0 and c>0
    return a*D//d,ceildiv(b*D,c)
@lru_cache(maxsize=350000)
def log(x):
    assert 0<x<=4*D
    z=int((Decimal(x)/D).ln()*D)
    return z-2,z+2
def ln(x):
    a,b=val(x)
    return log(a)[0],log(b)[1]
def costupper(p):
    # upper bound -x log x
    a,b=p
    if a<=367879441172 and b>=367879441171:return 367879441172
    x=b if b<367879441171 else a
    return 0 if x==0 else ceildiv(-x*log(x)[0],D)
def entropy(t):
    return sub(0,plus(mul(t,ln(t)),mul(sub(D,t),ln(sub(D,t)))))
def G(t):
    # t=exp(-a)
    return sub(sub(0,ln(t)),mul(div(sub(D,t),t),ln(sub(D,t))))
def low():
    # K(x)=.61 G(x^2)-G(x), x >= .845. Concavity in a=-log x for this range.
    def B(x): # -G''(a) scaled by 1-x
        return plus(D,mul(div(sub(D,x),x),ln(sub(D,x))))
    r=845000000000
    assert mul(610000000000,G(r))[0]>300000000000
    assert sub(mul(610000000000,G(mul(r,r))),G(r))[0]>0
    count=0
    for u in range(r,999000000000,10000000):
        x=(u,u+10000000);y=mul(x,x)
        assert sub(mul(2440000000000,B(y)),mul(plus(D,x),B(x)))[0]>0
        count+=1
    # 1-x^2<=.002 -> (1-x^2) log(1/(1-x^2)) <= .002 log 500
    assert 244*(998-2*7)>200*998 and log(2000000000)[0]>-7*D
    print('low-entropy rectangles',count,'endpoint',(G(r),G(mul(r,r))))
C0=Q('0.3828852549667978'); B0=1-C0
beta=1-1/(2*B0)-Q(1,800000000);tau=Q(1409,2000)**2
def box(x):
    return int(x*D),ceildiv(x.numerator*D,x.denominator)
T=box(tau);P=box(beta)

def joint(x,y,s,u): # symmetric mass of two ordered words (one orientation)
    return mul(mul(x,y),plus(D,mul(P,plus(mul(T,s),mul(mul(T,u),plus(D,mul(T,s)))))))
def test(t,b,c,limit):
    if b[1]<c[0] or b[0]>t[1]:return 'empty'
    b=max(b[0],c[0]),min(b[1],t[1])
    c=c[0],min(c[1],b[1])
    d=max(0,t[0]-b[1]),max(0,t[1]-b[0])
    m=sub(D,t);a=sub(m,c)
    # conditional entropy H(second|first)
    if sum(map(costupper,[a,b,c,d]))-entropy(t)[0]<=300000000000:return 'entropy'
    if any(p[0]==0 and p[1]>a[0] for p in (b,c,d)):return None
    A=div(c,m);B=div(d,t)
    X=[a,b,c,d];r=[sub(0,t),m,sub(0,t),m]
    s=[sub(0,A),sub(0,B),sub(D,A),sub(D,B)]
    def J(i,j):return joint(X[i],X[j],mul(r[i],r[j]),mul(s[i],s[j]))
    ab,ac,ad,bc,bd,cd=J(0,1),J(0,2),J(0,3),J(1,2),J(1,3),J(2,3)
    # cross-entropy difference in log ratios vs 00
    def term(p,coef):
        if p[1]==0:return 0
        if p[0]==0 and coef[0]<0:
            # q-p >= -p.  -p log(a/p) >= p log p.
            return -costupper(p)
        if not p[0]:
            return mul(coef,sub(log(a[0]),log(p[1])))[0]
        return mul(coef,sub(ln(a),ln(p)))[0]
    L=term(d,plus(ad,bc,bc,bd,cd))+term(b,sub(ab,plus(bc,bd)))+term(c,sub(ac,plus(bc,cd)))
    if L>=limit:return 'CE'
    return None
def cover(cap,limit,k):
    start=[(int(C0*D),cap),(0,cap),(0,cap)]
    todo=[start];counts=Counter();diam=D
    while todo:
        R=todo.pop()
        status=test(*R,limit)
        if status:
            counts[status]+=1;continue
        i=max(range(3),key=lambda i:R[i][1]-R[i][0])
        lo,hi=R[i];h=(lo+hi)//2;diam=min(diam,hi-lo)
        assert hi-lo>=100,(R,counts)
        for x in [(lo,h),(h,hi)]:
            todo.append(R[:i]+[x]+R[i+1:])
    print('two-bit boxes',counts,'minimum split width',diam)
    assert entropy(start[0][0])[0]>660000000000
    assert Q(cap,D)-C0 < B0*Q(limit,D)/(k*Q(log(2*D)[1],D)-Q(96,100))
    print('cap',Q(cap,D),'M <=',2**k,'certificate',float(C0+B0*Q(limit,D)/(k*Q(log(2*D)[1],D)-Q(96,100))))
if __name__=='__main__':
    low()
    cover(390000000000,149000000000,20)
    cover(389110000000,151500000000,23)
