"""Exact scalar and polynomial comparisons in the proof. No numerical libraries."""
from fractions import Fraction as F
from math import comb

def need(x):
    if not x:
        raise ArithmeticError('failed rational check')
def add(*polys):
    return [sum(p[i] for p in polys if len(p)>i) for i in range(max(map(len,polys)))]
def mul(a,b):
    res=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            res[i+j]+=x*y
    return res
def scale(c,p):
    return [c*x for x in p]
def bernstein(p,n):
    need(len(p)<=n+1)
    return [sum(F(comb(j,i),comb(n,i))*p[i] for i in range(min(j+1,len(p)))) for j in range(n+1)]

# Polynomials for the product and binary lemmas
N=[12,0,6,0,-1,0,5]
M=[8,0,0,4]
D=add(N,scale(-1,M))
B=add(mul([0,125,0,125],mul(D,D)),mul(N,add(scale(-144,N),scale(216,M))))
need(B[0]==0)
b=bernstein(B[1:],14)
need(min(b)>0)
V=[0,0,F(3,4),-F(1,4)] # z=w/2
P=add(V,scale(F(1,2),mul(V,V)),scale(F(1,3),mul(V,mul(V,V))))
need(P[:2]==[0,0])
c=bernstein(scale(4,P[2:]),7)
need(min(c)>=F(8,3))
print('Bernstein minima',min(b),min(c))

q=F(1196589,2000000)
s=F(1,40)
k=F(191,250)
alpha=k+F(3,4)
D=1+k+s*F(37,20)
eps=F(26550632383127709,10400000000000000000000)
# log 2 and exp(1/20)
t=F(1,3)
L=2*sum(t**i/i for i in range(1,22,2))
lo,hi=F(693,1000),F(694,1000)
need(lo<L and L+2*t**23/(23*(1-t*t))<hi)
step=F(105132,100000)
t=F(1,20)
need(1+t+t*t/(2*(1-t))<step and step**46<10)
need(1+1+F(1,2)>F(9,4)) # e > 9/4 > sqrt(5)
for r,y in [(F(1,10),F(23,10)),(F(1,2),lo)]:
    need(r*((y+1-r)**2+y+lo+1-r/2)>2*hi)
need((1+F(23,10))/2>2*hi)
need((1-2*F(81,190))>4*(1-F(81,100))**2)
u,v=F(21,10),F(9,5)
a,b,c=F(362,100),F(206,100),F(432,1000)
need((1+u*u+v*v)*alpha<a*a)
need(u*u*8*(1-q)/(3*(1+q)*hi)>b*b)
need(v*v*s*F(8,5)/hi>c*c)
need(2*hi<F(118,100)**2)
need((a-b)**2<c*c*F(141,10))
bound=F(37,10)
need(a<bound)
for i in range(23,140):
    t=F(i,10)
    m=F(118,100)*step**(i+1)/(t+F(9,10))
    z=a-b-bound/m
    need(z<=0 or z*z<c*c*(t+F(1,10)))
slack=2*q*alpha-bound**2/10000-D-eps
need(slack>0)
print('Tiny PASS 117 intervals and tail, excess per unit >=',slack)
