"""Note 18. Exact supplementary certificates, standard Python only."""
from fractions import Fraction as Q
from itertools import product
from math import isqrt

def require(ok,*args):
    if not ok:raise ArithmeticError(args)

# Rational bounds for v^(3/4), using integer fourth roots.
unit=2**36
def interval(v):
    r=Q(v)**3*unit**4
    k=isqrt(isqrt(r.numerator//r.denominator))
    require(k**4<=r<(k+1)**4)
    return Q(k,unit),Q(k+(k**4<r),unit)
def lo(v):return interval(v)[0]
def hi(v):return interval(v)[1]

def just_one(mode,a,b,c):
    opts=tuple(product([0,1],repeat=2))
    def term(x,y):
        if mode=='triangle':return b**(x+y+h)
        if mode=='private' and h==0 and x+y==2:return b
        return b**x*c**y
    if mode=='triangle': require(a*b*b>=4 and b==c)
    if mode=='mixed': require(a**6*b**4*c**3>=2**12)
    if mode=='private': require(a*b>=4 and b==c)
    bound=a*b*c*(b if mode=='triangle' else 1)
    require(bound**2<=100)
    count=0
    for x0,y0 in opts:
        for h in range(2):
            if mode=='mixed' and h:continue
            if mode=='private' and h and x0+y0!=2:continue
            u=1+x0+y0+h
            dp={0:term(x0,y0)}
            for j in range(100):
                if j not in dp:continue
                count+=1
                require(dp[j]**2<=(u+j)**3,mode,x0,y0,h,j)
                for x,y in opts:
                    if mode=='mixed' and y>y0:continue
                    if mode=='private' and (x>x0 or y>y0):continue
                    k=j+1+x+y
                    dp[k]=max(dp.get(k,0),dp[j]+a*term(x,y))
    print('one high group only:',mode,count,'DP states')

def two_high():
    # Weight (7/4)^r (4/3)^(f+g), integer products with common denominator.
    a=Q(7,4);b=Q(4,3);den=4**2*3**2
    require(a*a*b>=4 and (a*b)**4<=30)
    W=[]
    for i in range(3):
        entries=[]
        for j in range(3):
            t=den*a**i*b**j
            require(t.denominator==1);entries.append(int(t))
        W.append(entries)
    count=0
    for n in range(30):
        for m in range(30-n):
            for f,g,i,j in product(range(n+1),range(m+1),range(2),range(2)):
                score=W[0][i+j]+f*W[1][1+j]+(n-f)*W[1][j]+g*W[1][1+i]+(m-g)*W[1][i]
                u=1+m+n+f+g+int(i or j)
                for k in range(min(n*m,28-n-m)+1):
                    if k:score+=W[2][int(k<=f*g)+int(k<=f*m+g*n-f*g)]
                    count+=1
                    require(score**2<=den**2*(u+k)**3,n,m,f,g,i,j,k)
    print('two high groups, no low group:',count,'profiles')

def two_mixed():
    A,B,F,G=Q(7,4),Q(5,2),Q(3,2),Q(7,4)
    require(A*A*B*F**2>=16 and G**3>=F**4)
    require((A*F)**4*(G*B)**3 < 8**4)
    require(8**4<=36**3 and Q(3,2)**2*36>=8**2)
    count=0
    for n in range(35):
        for m,f0,g0 in product(range(n+1),range(2),range(2)):
            z=1+n+m+int(f0 or g0)
            base=F**f0*hi(G**g0+B*(n+(G-1)*m))
            require(base<=lo(z*z))
            for r,f in product(range(n+1),range(2)):
                v=1+r+f
                t=A*F**f*hi(G**g0+B*(r+(G-1)*min(r,m)))
                count+=1
                require(base+t<=lo((z+v)**2),n,m,f0,g0,r,f)
                require(hi((z+1)**2)+t<=lo((z+1+v)**2),n,m,f0,g0,r,f)
    print('one high and one low group:',count,'first and later steps')

def three_one_high():
    a=Q(7,4);b=Q(16,7)
    require(a*b>=4 and b<=3)
    # For k>=12, a*b^1.5*(1+k/2)^.5 <= (3/2)(k+1).
    require(a*a*b**3*7<=Q(9,4)*13**2)
    count=0
    for k in range(12):
        for m in range(k*k//4+1):
            z=1+k+m;v=1+k
            require(hi(z*z)+a*hi(1+b*k+b*b*m)<=lo((z+v)**2),k,m)
            count+=1
    print('one high and two low groups:',count,'bounded cases')

def three_two_high():
    a=Q(7,4);b=Q(7,4)
    require(a**4*b>=16 and (1+b)**3<=(Q(11,10)*2)**4)
    for z,k in [(1,Q(1)),(2,Q(11,10))]:
        # r = r0 + r1 t, t = sqrt(e)-1
        r0=k*(a+a*a/2);r1=k*a*a/2
        v=(r0*(z+1)-Q(4,27)*r0**3-k*z,
           r1*(z+1)+2*r0-Q(4,9)*r0**2*r1,
           2*r1+r0-Q(4,9)*r0*r1**2,
           r1-Q(4,27)*r1**3)
        require(min(v)>0 and r0>k)
        # e=0, z>=2 or z=1 and l>=1. Compare at the minimum allowed l.
        j=int(z==1)
        require((k*(z+a*j))**2<=(z+j)**3 and (k*a)**2<=Q(9,4)*(z+j))
        print('two high and one low group: coefficients',*[str(x) for x in v])

if __name__=='__main__':
    just_one('private',Q(9,5),Q(9,4),Q(9,4))
    just_one('mixed',Q(9,5),Q(37,20),Q(11,5))
    just_one('triangle',Q(8,5),Q(8,5),Q(8,5))
    two_high();two_mixed()
    three_one_high();three_two_high()
    print('PASS')
