from arithmetic import F,log,ln,ceil
from functools import cache
from collections import Counter
K=F('.618033989')
C=1-K
def pos(a):return max(a,0)
def k(v,d):return 2*d*d+8*d*d*((v+d/3-F(1,2))**2+d*d/18)
def k0(d):return 2*d*d+4*d**4/9
def mul(x):return x*(1-x)
def pr(l,h):return min(mul(l),mul(h))
def hh2(l,h,u,v):
    w=1-h
    if w*u>h:return 1
    z=(h-w*u)/h
    step=min((1-t)*(2*w*u+l*t)/(2-l) for t in [0,z])
    return k0(pr(l,h))+w*w*k0(pr(u,v))+l*(2-l)*k0(step)
def cover(l,h,u,v,z):
    if hh2(l,h,u,v)>=z:return 1
    assert h-l>F(1,10**6),(l,h,u,v)
    if 4*(h-l)>v-u:
        x=(h+l)/2
        return cover(l,x,u,v,z)+cover(x,h,u,v,z)
    x=(u+v)/2
    return cover(l,h,u,x,z)+cover(l,h,x,v,z)
Z=F('.195')
@cache
def freq(n):
    if n<=1:return n
    return ceil(n*min(F(1,2),C+K*Z/ln(n)[1]))
def need(a,b):
    J=(4*a+b)//3
    if J<max(3*freq(a)+1,freq(b)):return 0
    z=3*a+b;r=F(3*a,z)
    gap=(1-F(J,z))/K*(r*ln(a)[0]+(1-r)*ln(b)[0])-r*r*ln(a)[1]-(1-r*r)*ln(b)[1]
    if gap+(1-r)**2*Z>0:return 0
    x=F(freq(a),a);q=F(J-3*freq(a),b)
    ll=2*pr(x,min(1,F((J-1)//3,a)))**2
    if gap+r*r*ll+2*r*(1-r)*k0(x*(1-q))+(1-r)**2*Z>0:return 0
    best=10
    for l in range(freq(a),min(a,(J-1)//3)+1):
        P=F(l,a);R=F(J-3*l,b)
        d=P*(1-R)
        lh=k0(d)+8*d*d*pos(F(1,2)-R-d/3)**2
        if a-l>=2:
            u=F(freq(a-l),a-l)
            v=min(1,F(J-3*freq(a-l),b)/(1-R))
            lh+=(1-P)*(1-R)*k0(u*(1-v))
        ll=k(P,mul(P))
        if l*2<a:ll=max(ll,Z)
        y=ll*r*r+2*r*(1-r)*lh
        best=min(best,y)
        if 2*r*(1-r)*k0(d)>best:break
    return -(gap+best)/(1-r)**2
# Uniform on a in [A,B] (infinite if B=0) and x <= T <= y.
def large(A,B,x,y):
    r=3/(3+x);s=3/(3+y)
    P=C+(K*Z/ln(B)[1] if B else 0)
    t=(4+x)/(9+3*x)
    z=(1-t)/K-1;assert z>0
    gap=z*(ln(A)[0]+(1-r)*log(x)[0])-r*(1-r)*log(y)[1]+(1-r)**2*Z
    if gap>0:return True
    # L maximum in [l,u]. Second LH charge optional.
    for l,u in [(P,F('.42')),(F('.42'),F('.46')),(F('.46'),F('.5')),(F('.5'),F(1))]:
        l=max(P,l)
        if l>=u:continue
        R=F(1,3)+max((F(4,3)-3*l)/x,(F(4,3)-3*l)/y)
        lhs=gap+2*s*(1-s)*k0(l*(1-R))
        if u<=F('.5'):lhs+=s*s*Z # band excludes upper endpoint
        if lhs<=0:
            if u>F('.5'):return False
            assert (1-u)*A>=2
            V=min(1,(F(1,3)+(F(4,3)-3*(1-u)*P)/x)/(1-R))
            lhs+=2*s*(1-s)*(1-u)*(1-R)*k0(P*(1-V))
        if lhs<=0:return False
    return True
def boxes(A,B,x,y):
    if large(A,B,x,y):return 1
    assert y-x>F('.000001'),(A,B,x,y)
    t=(x+y)/2
    return boxes(A,B,x,t)+boxes(A,B,t,y)
if __name__=='__main__':
    import sys
    assert K*K+K>1 and 28*C>F(32,3)
    print('two-coordinate boxes',cover(C,F(1,2),C,F(1),Z))
    for u,v in [(180,200),(200,400),(400,0)]:
        print('a band',u,v,'T >= 9 boxes',boxes(u,v,F(9),F(28)))
    print('a >= 60, T >= 12 boxes',boxes(60,0,F(12),F(28)))
    N=2160
    co=Counter()
    with open(sys.argv[1],'w') as out:
        print(N,file=out)
        print(*(freq(n) for n in range(N+1)),file=out)
        for a in range(1,180):
            for b in range(9*a,(28 if a<60 else 12)*a):
                z=need(a,b)
                co[z>Z]+=1
                if z>Z:
                    assert b<=N
                    print(a,b,(4*a+b)//3,ceil(z*10**9),file=out)
    print('finite pairs',sum(co.values()),'remaining for high.cpp',co[True])
