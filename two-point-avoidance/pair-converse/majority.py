"""Tilt, Frankl and small-slice certificates. All log comparisons via integer powers or outward Decimal."""
from fractions import Fraction as F
from arithmetic import compare
from math import ceil

def partitions(n,c,m=1):
    if not c:
        if not n: yield ()
        return
    for k in range(m,n//c+1):
        for t in partitions(n-k,c-1,k):yield (k,)+t

def large():
    # D-1/4 <= 3T log T /(4(T+1)((T+3)log a+T log T)).
    # At .297 need a > T^[T(703/47-T)/((1+T)(3+T))].
    for k in range(100,1500):
        x,y=F(k,100),F(k+1,100)
        e=y*max(0,F(703,47)-x)/((x+1)*(x+3))
        # round exponent up to a multiple of .001
        j=-(-e*1000//1)
        assert 6**1000*y.denominator**j>y.numerator**j,(k,e)
    print("a >= 6, strict .297, ratio intervals",1400)
def survives(a,b,J,rho):
    # Test h <= u E(log size of binary join) at u=(1-rho)*Z/(Z-J).
    Z=3*a+b
    R=(Z-J)/(1-rho)
    return not compare([(a,3*a*R),(b,b*R)],[(a,9*a*a),(b,Z*Z-9*a*a)])
def fibers(b,K,rho):
    assert K<rho*b
    checked=0
    for c in range(1,K+1):
        for v in partitions(b,c):
            if max(v)*rho>K-c+1:continue
            # H fibers over exterior traces, top dilution.
            M=max(v)
            for k in range(c):
                t=v[k:]; n=sum(t); R=(n-K+k)/(1-rho)
                if R<=n:continue
                second=[(i,i*i) for i in t]+[(M,n*n-sum(i*i for i in t))]
                if compare([(i,i*R) for i in t],second) and compare([(i,i*R*R) for i in t],[(M,n**3)]):break
            else:raise AssertionError((b,K,v))
            checked+=1
    return checked
def split(a,b,J,rho):
    Z=3*a+b
    checked=0
    for l in range(a//2+1,a+1):
        for j in range(1,J-3*l+1):
            v=[a-l,l,b-j,j]; w=[3*v[0],3*l,b-j,j]
            def greater(k,other):return compare([(i,x*k) for i,x in zip(v,w)],other)
            B=[0]*4
            for x in range(4):
                for y in range(4):B[x|y]+=w[x]*w[y]
            R=(Z-J)/(1-rho)
            assert greater(R,zip(v,B))
            for h in range(3,33):
                if greater(R**(h-1),[(max(v),Z**h)]):break
                assert h<32
                C=[0]*4
                for x in range(4):
                    for y in range(4):C[x|y]+=B[x]*w[y]
                B=C
                assert greater(R**(h-1),zip(v,B))
            checked+=1
    return checked
def finite(rho,target,T):
    print("one-point hypothesis",rho,"target",target)
    count=0
    for a in [2,3,4,5]:
        assert ceil(a*rho)==(a+1)//2
        for b in range(a,T*a):
            J=(2*a+b-2*target*(a+b))//1
            assert J<rho*(3*a+b)
            if max(3*ceil(a*rho)+1,ceil(b*rho))>J or not survives(a,b,J,rho):continue
            print('exception a,b,J, final checks',a,b,J,split(a,b,J,rho), fibers(b,J-3*a//2,rho) if a%2==0 else 0)
            count+=1
    print("exceptions resolved",count)
def weaker():
    c=F('.454')
    # T>=9 already handled unconditionally in zero.py.
    for k in range(1000,9000):
        x,y=F(k,1000),F(k+1,1000)
        r=3/(3+x);s=3/(3+y)
        t=(4+x)/(9+3*x)
        assert t<c
        E=r*(1-s)*(1-c)/(c-t)-(1-r)
        z=ceil(max(0,E)*1000)
        assert 6**1000*y.denominator**z>y.numerator**z,(k,E)
    print("a >= 6, conditional third, ratio intervals",8000)
    finite(c,F(1,3),9)
if __name__=='__main__':
    large()
    finite(F(1,2),F('.297'),15)
    weaker()
