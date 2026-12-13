"""Rational certificate for a truncated linear tilt and two quadratic tests.
The labelled resampling inequality is an external hypothesis.
"""
from fractions import Fraction as Q
from pathlib import Path
import runpy
lib=runpy.run_path(str(Path(__file__).resolve().parents[1]/'checks/frequency.py'))
L,U,c,a,dp=[lib[k] for k in ('L','U','c','a','dplus')]
def require(t,*args):
    if not t: raise ArithmeticError(*args)
def nums(row):return tuple(map(Q,row.split()))
def envelope(u,k,m,K,j,T,s,P):
    t=T-s
    B=(2*(1-s)-Q(1,3)+j)/(1+j)
    D=m*k*B/(T-P)
    require(min(u,k,m)>0 and K>u and (not j or u>=2*(1-s)*k))
    require(u+t*(u*u/2+D*T)<=K)
    C=(K-u)/t-D*t
    require(C>0)
    def test(y):return u*y-k*y*y
    count=0
    for r0,r1,poly,deriv in [
        (Q(0),t,lambda y:1+u*y+C*y*y+D*y**3,
          [2*C+2*k-u*u,3*D-u*C+2*k*u,2*k*C-u*D,2*k*D]),
        (T-P,1-s,lambda y:1+K*y,
          [K-u,2*k-u*K,2*k*K])]:
        todo=[(r0,r1)]
        while todo:
            l,r=todo.pop()
            require(r-l>Q(1,10**11),u,k,l,r)
            signlo=sum(v*(l if v>0 else r)**i for i,v in enumerate(deriv))
            signhi=sum(v*(r if v>0 else l)**i for i,v in enumerate(deriv))
            if signlo>=0:require(L(poly(l))>=test(l),l)
            elif signhi<=0:require(L(poly(r))>=test(r),r)
            elif L(poly(l))<test(min(r,max(l,u/(2*k)))):
                h=(l+r)/2
                todo.extend([(l,h),(h,r)])
                continue
            count+=1
    return count
def pointcost(l,r,P,row,j):
    u,k,m,K=row
    W=r*(1-r)/3+r*(r-Q(1,3))/2
    return (u*l*(1-l)-k*W)/(1+j)+1-U(m)-(1+K*(P-l))/m
def binary(l,P):
    b=(P-l)/(1-l)
    return (3*dp(l,b)+4*dp(l/2,b))/7
def verify(H,P,T,s,first,second):
    require(0<s<c<P<Q(1,2)<T<=1)
    print('H',H,'P',P,'T',T,'s',s)
    for j,row in enumerate((first,second)):
        print('envelope',j,'intervals',envelope(*row,j,T,s,P))
    for start,end in [(0,s),(s,c),(c,P)]:
        todo=[(Q(start),end)]
        count=0
        cert=1
        while todo:
            l,r=todo.pop()
            require(r-l>Q(1,10**10),'gap',l,r)
            d=U((T-l)/(T-P))
            if r<=c:
                cost=(a*(c-r)*H/2-(1-l)*d)/(1-c)
            else:
                require(l>=c)
                cost=a*(c-r)*H/c-(1+a*(c-l)/c)*d
            J=binary(l,P)
            if l>=s:
                J=max(J,(3*pointcost(l,r,P,first,0)+4*pointcost(l,r,P,second,1))/7)
            if cost+J>Q(1,1000000):
                cert=min(cert,cost+J)
                count+=1
            else:
                h=(l+r)/2
                todo.extend([(l,h),(h,r)])
        print('range',start,end,'boxes',count,'certified margin x 10^9 >=',int(cert*10**9))
if __name__=='__main__':
    H=Q('34.54')
    require(15*U(10)<H)
    verify(H,Q('.425'),Q('.75'),Q('.4'),nums('19 20 2.5 202'),nums('11.4 9.5 1.35 53.6'))
    print('PASS')
