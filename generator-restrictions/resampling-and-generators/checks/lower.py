"""Note 38, lower repeated pair, certificates over rational intervals."""
from fractions import Fraction as Q
from pathlib import Path
from functools import cache
import runpy
m=runpy.run_path(str(Path(__file__).with_name('five.py')))
S,LL,F,lo,hi,need=[m[k] for k in ('S','LL','F','lower','upper','need')]
one=Q(1);zero=Q(0)
def numbers(s):return list(map(Q,s.split()))
def Lg(r):return lo(r) if r>=1 else -hi(1/r)
def Ug(r):return hi(r) if r>=1 else -lo(1/r)
def ent(w):return w*lo(1/w)+(1-w)*lo(1/(1-w))
def basic():
    a,b,P,V=numbers('.27 .45 1.401 .564')
    need(4*a*b<lo(P) and 4*(1-2*a)*b>hi(1/V) and P+V<2)
    for s in numbers('.29 .71'):
        need(s*lo(1/s)>(1-a)*b)
    s=Q('.71')
    need(1-s*hi(1+1/s)>hi(1+(P-1)/Q('1.29'))/4)
    need(lo(Q(3))-s*hi(1+2/s)>a*b)
    need(4*S>Q('5.76')*m['m']['LU'] and LL>Q('.693')*S)
    print('joint entropy and logarithms passed')
def cost(L,t,d0,p0=zero):
    H=L/(L-1)
    y=t*(1-d0)
    rho=y/(Q(1,4)+y)
    if d0:need(t*hi(1/rho)<Q('.45'))
    base=2+lo(1+t)+t*lo((1+t)/t)-hi(1/(1-rho))/4+t*(2-H)-y*hi(1/rho)
    z=F(L,p0)
    nxt=F(L,p0+F(L,Q('5.76')*(1+t)))
    return base+z+F(t*H,nxt-z)-2*(L+Q('.002'))
def priv(w,a,x,t):
    need(w*hi(1+a)<1)
    r=x*Q('.693')/(4*(1+t))
    for k in range(16):
        need(lo(2+k+r*(k+1))>x+w*hi(1+a*k))
    need((1+r)*(1+15*a)>w*a*(17+16*r))
    return w*lo(a)/2
def axis(w,u,a,b):
    v=w+u
    need(v<1 and 0<u<=w and min(a,b)>1)
    for k in range(6):
        for l in range(6-k):
            if not k+l:continue
            need(w*hi(1+k*a)+u*hi(1+l*b)<lo(one+k+l))
    z=1/a+1/b
    need(6*(1-v)>=v-z)
    need(w*Ug(w*a*(6+z)/v)+u*Ug(u*b*(6+z)/v)<lo(Q(7)))
    return (w*lo(a)+u*lo(b))/2
# left endpoint x100, t, t with joint entropy, private a,x, shared a,b
tab="""
118 0.03 0.04 1.672 0.61 0 0
120 0.04 0.04 1.691 0.613 0 0
122 0.05 0.06 1.711 0.615 1.437 3.376
124 0.05 0.06 1.73 0.617 1.523 3.064
126 0.07 0.08 1.75 0.618 1.645 3.206
128 0.085 0.1 1.771 0.618 1.7 3.521
130 0.105 0.13 1.792 0.618 1.792 3.803
132 0.13 0.13 1.813 0.618 1.813 4.85
134 0.13 0.16 1.835 0.62 1.835 4.852
136 0.16 0.2 1.858 0.62 1.858 6.549
138 0.2 0.24 1.881 0.618 1.881 10.366
140 0.25 0.29 1.904 0.617 1.904 20.007
142 0.31 0.34 1.928 0.614 1.928 20.256
144 0.37 0.4 1.953 0.613 1.953 20.511
146 0.44 0.47 1.978 0.611 1.978 20.771
148 0.52 0.55 2.004 0.608 2.004 21.036
150 0.6 0.63 2.031 0.607 2.031 21.306
152 0.7 0.72 2.058 0.605 2.058 21.582
154 0.85 0.82 2.086 0.601 2.086 21.864
156 0.85 0.94 2.115 0.603 2.115 22.151
158 1.0 1.06 2.144 0.601 2.144 22.444
160 1.2 1.23 2.174 0.598 2.174 22.744
162 1.2 1.23 2.205 0.601 2.205 23.049
164 1.4 1.4 2.237 0.599 2.237 23.362
"""
def run():
    basic()
    gaps=[one]*4
    j=590
    for line in tab.strip().splitlines():
        i,t,t1,a,x,b,k=numbers(line)
        need(j==5*i)
        w=1-i/400
        gc=priv(w,a,x,t)
        vals=[]
        for _ in range(10):
            L=Q(j,500)
            H=L/(L-1)
            vals.append(1-L/2-t*(H/2-1))
            j+=1
        gs=axis(w,max(Q('.12'),*vals),b,k) if b else ent(w)/2
        for n in range(j-10,j):
            L=Q(n,500)
            for typ,v in enumerate((gc+cost(L,t,0,x),gs+cost(L,t,0),
                         ent(1-L/4)/2+cost(L,t1,Q('.27')),
                         3*lo(Q(3))/8+cost(L,t,0))):
                need(v>0,typ,n,v)
                gaps[typ]=min(gaps[typ],v)
    need(j==830)
    last=min(cost(Q(n,500),Q('1.5'),0)+Q('.4') for n in range(j,1000))
    need(last>0)
    print('intervals 240; lower margins x 10^6')
    for name,v in zip(('private','shared','outside','empty'),gaps):print(name,int(v*10**6))
    print('last 170 intervals',int(last*10**6))
    print('PASS')
if __name__=='__main__':run()
