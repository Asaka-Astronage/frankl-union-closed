"""Notes 27-28, exact verification for the large and small ratios.
Only Python's standard library and the neighboring checkers are needed.
"""
from pathlib import Path
import runpy
from fractions import Fraction as Q
from math import factorial
from functools import cache
from collections import Counter
from itertools import product
path=Path(__file__).parent
P=runpy.run_path(str(path/'neighbors.py'))
R=runpy.run_path(str(path/'balanced.py'))
d,F,lg,S,LL,LU,need=[P[k] for k in ('d','F','lg','S','LL','LU','check')]
def logs(z):
    return [Q(k,S) for k in lg(z.numerator,z.denominator)]
def dhi(w,b,m=1):
    # Evaluating at one integer is enough for an upper bound.
    k=max(m,int(b*LL/(S*w)))
    return min(w*logs(Q(i))[1]+b/i for i in (k,k+1))
def pair():
    w=Q(3,4);c=1-w;y=c/2
    # One low with two earlier neighbors.
    rem=d(Q(1),Q(7,2))-Q(7,4)-1/w+F(1/w,Q(7,4))/2
    need(rem>0)
    print('single low, margin x 10^6 >=',int(rem*10**6))
    B=Q(5,2);a=Q(9,10)
    u=d(w,B);v=d(w,B*a);r=d(y,B);s=d(y,B*(1-a))
    dd=2*d(y,B*(1-a/2))-dhi(y,B)-dhi(y,B*(1-a))
    du=d(w,B+dd)-dhi(w,B)
    need(dd>0 and du>0)
    A=B+u-dhi(w,B*a);T=r-dhi(y,B*(1-a))+du
    need(A>T>0)
    f=F(1,A);g=F(1,T)
    need(f>=g)
    z=u+v+r+s+du-B-3+g+F(1,2*(f-g))
    need(z>0)
    print('two branches, margin x 10^6 >=',int(z*10**6))
    # One true leaf. h-field J_i here means the outside of the other branch.
    a=Q(7,10);D=Q(2,5);U=Q(2);V=Q(7,10);eta=Q(2,5)
    u=d(w,B+D);v=d(w,B*a+D)
    dl=u-dhi(w,B*a+D);dh=dhi(w,B+D)-v
    need(0<dl<=dh)
    pieces=[]
    for i,j in product((0,1),repeat=2):
        m=U*i+B*(1-a*j)*(1+i)
        cost=d(w,U+i*V)+V*(1-i)+d(c,m,2)
        if not i:cost=min(cost,U+V+m)
        pieces.append(cost+eta*j)
    f=F(1,B);g=F(1,D+eta)
    need(f>=g)
    z=min(pieces)+u-(B+D+eta+U+V+dh)/2-3+g/2+F(1,F(1,U+V+dl)-V/2+f-g)
    need(z>0)
    print('one leaf and one branch, margin x 10^6 >=',int(z*10**6))

scale=10**6
# All scores, tangents, and gains below are in millionths of a bit.
LAMS={310:2546190,340:2679460,345:2700520,370:2801450,400:2913920}
def basics():
    e=sum(Q(1,factorial(i)) for i in range(15))
    for lam,v in LAMS.items():
        need(logs(Q(lam,100)*e*Q(LL,S))[0]*scale>v)
    need((Q(3,10)*logs(Q(5,3))[0]+Q(1,5)*logs(Q(5,2))[0])*scale>485470)
    need((Q(3,5)*logs(Q(4,3))[0]+Q(2,5))*scale>649020)
    need(5**3>4*3**3 and 4**3>=2*3**3)
    # gain + 1.91 mass - n >= .07 n + 4 Var/3
    for n,L,G,V in [(2,1,Q(48547,100000),Q(3,16)),(3,Q(8,5),Q(64902,100000),Q(8,25)),(2,1,Q(1,2),Q(3,16))]:
        need(G+Q(191,100)*L-Q(4,3)*V>=Q(107,100)*n)
    print('tangents, gains, bonuses and variance threshold 43 passed')

def prof(n):
    for b in range(1,n//3+1):
        for a in range(1,(n-3*b)//2+1):
            for p in R['parts'](n-3*b-2*a):
                yield a,b,p
@cache
def stardist(a,b):
    if a==b==0:return {0:1}
    if a:parts=[(0,3),(10,1)];a-=1
    else:parts=[(0,5),(8,2),(16,1)];b-=1
    out=Counter()
    for x,m in stardist(a,b).items():
        for y,k in parts:out[x+y]+=m*k
    return out
def dist(a,b,p):
    v=Counter()
    for x,m in stardist(a,b).items():
        for y,k in R['distribution'](p).items():v[x+5*y]+=m*k
    return v
def bonus(n,lam):
    # Indices 0,2 centers; 1,4 uniquely assigned; 3 can meet both.
    v=Counter()
    for t in product((0,1),repeat=n):
        def z(i,u,j,v):
            score=10*t[i]*t[u]+8*t[j]*(t[3]+t[v])
            if n==7:score+=10*t[5]*t[6]
            if n==8:score+=5*(t[5]*t[6]+t[6]*t[7]+t[7]*t[5])
            return 1000*lam*score+(800000 if n==5 else 400000)*t[i]*t[3]+200000*t[j]*(t[3]+t[v])
        x=z(0,1,2,4)
        if n==5:x=(x+z(2,4,0,1))//2
        v[x]+=1
    return v
Junit=1<<40
@cache
def ent(t,M):
    # Lower bound on -f log f in units 2^-40.
    if t==0:return 0
    u=1<<80
    a=u*M//t;v=0
    while a>=2*u:a//=2;v+=1
    for _ in range(40):
        a=a*a//u;v*=2
        if a>=2*u:a//=2;v+=1
    return t*v//M

def chords(d,M,mean,Z):
    pp=[(0,0,0)];t=y=0
    for x,k in sorted(d.items()):
        t+=k;y+=x*k
        pp.append((t,y,ent(t,M)))
    need(t==M and y==mean*M)
    ct=0
    for i,(t,y,j) in enumerate(pp):
        if 2*t>M:break
        C=(y-M*mean+(M-t)*Z)*Junit+2*scale*t*j
        need(C>=0,'first',t)
        for f,v,z in pp[i+1:]:
            A=2*scale*(f-t)*(z-j)
            B=(v-y-(f-t)*Z)*Junit+2*scale*((f-t)*j+t*(z-j))
            l=min(M//2-t,f-t);r=f-t
            need(A*l*l+B*l*r+C*r*r>=0,'last',t,f)
            if A>0 and 0<-B*r<2*A*l:need(4*A*C>=B*B,'middle',t,f)
            ct+=1
    return ct

def run():
    pair()
    basics()
    num=checks=0
    for n in range(5,43):
        cnt=steps=0
        for a,b,p in prof(n):
            M=1<<n
            L=10*a+16*b+5*sum(p)
            G=485470*a+649020*b+250000*sum(p)
            cnt+=1
            if n>=24:
                v=dist(a,b,p);s=0;t=M//2
                for y,k in sorted(v.items(),reverse=True):
                    h=min(t,k);t-=h;s+=y*h
                    if not t:break
                need(t==0 and (G-n*scale+191000*L+100000*L)*M>=8*scale*s//10,n,a,b,p)
                continue
            lam=310 if n==5 else 340 if n<=8 and b==1 else 345 if n<10 else 370 if n<14 else 400
            ext=1200000 if n==5 else 800000 if n<=8 and b==1 else 0
            Z=G-n*scale+LAMS[lam]*L//10+ext//2
            mean=(lam*L*1000+ext)//4
            v=bonus(n,lam) if ext else {lam*y*1000:k for y,k in dist(a,b,p).items()}
            if ext:need(b==1 and a>=1 and (n==5 or n==7 or n==8))
            steps+=chords(v,M,mean,Z)
        if cnt:print('n',n,'profiles',cnt,'chords',steps)
        num+=cnt;checks+=steps
    print('PASS',num,'profiles',checks,'chords')
if __name__=='__main__':run()
