"""Exact, independent spot checks for REPORT.md. Only the fixed certificate and
a necessary condition for the specified norm relaxation are addressed here."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

def need(test):
    if not test:raise ArithmeticError("obstruction")
@lru_cache(None)
def loglo(x):
    x=F(x)
    need(x>0)
    if x<1:return -loghi(1/x)
    if x>2:
        k=x.numerator.bit_length()-x.denominator.bit_length()
        if 2**k>x:k-=1
        return k*loglo(2)+loglo(x/2**k)
    t=(x-1)/(x+1)
    # v<=1/3, exponents through 45. Tail below 10^-22.
    z=2*sum(t**j/j for j in range(1,46,2))
    return F(int(10**22*z),10**22)
def loghi(x):
    return loglo(x)+F(2,10**22) if 1<=x<=2 else (-loglo(1/F(x)) if x<1 else loglo(x)+F(1,10**19))
# loglo for x<1 uses loghi on 1/x, so it is still a lower bound.
def logmid(x):
    x=F(x)
    need(F(1,2**80)<=x<=2**80)
    # error at most 10^-18, also for the reciprocal reduction
    return loglo(x)
def H(x):
    return -(x*logmid(x)+(1-x)*logmid(1-x)) if 0<x<1 else F(0)
q=F(1196589,2000000)
s=F(1,40)
D=F(7241,4000)
eps=F(26550632383127709,10400000000000000000000)
K=(F(191,250),F(17,20))
def read():
    t=iter(map(int,Path('cert.txt').read_text().split()))
    def take(n,scale=1):return [F(next(t),scale) for _ in range(n)]
    take(2*next(t))
    for _ in range(next(t)):take(13+4*next(t))
    for _ in range(next(t)):
        n,r,m=next(t),next(t),next(t)
        g=take(n,10**9)
        selected=None
        for j in range(m):
            a,b=take(2,1000)
            c=take(6,10**12)
            w=[take(n,10**12) for k in range(5)]
            if a==F(585,1000):selected=(a,b,c,w)
        if selected:
            cells=[]
            for arm in range(2):
                z=[]
                for i in range(n-1):
                    for j in range(i+1):
                        z.append((i,j,take(4,2**40)))
                        for h in range(3):next(t)
                cells.append(z)
            return (g,F(r,1000),cells,*selected)
        for i in range(7*n*(n-1)):next(t)
def witness():
    g,r,cells,a,b,c,(w,pos,neg,u,v)=read()
    X,Y=F(657,1000),F(663,1000)
    hX,hY=H(X),H(Y)
    det=X*hY-Y*hX
    nX=q*hY-Y*a
    nY=X*a-q*hX
    need(max(nX,nY,det-nX-nY)<-F(1,10**6))
    print("Extremal weights in order 0, .657, .663 (display only)",*(round(float(z/det),12) for z in [det-nX-nY,nX,nY]))
    def base(x,y,e,f):return c[0]+c[1]*(x+y)+c[2]*x*y+c[3]*(e+f)+c[4]*(x*f+y*e)+c[5]*e*f
    need(base(q,q,a,a)==(D+eps)*a)
    need(all(neg[g.index(x)]==0 for x in [0,X,Y]))
    def slack(i,j,z,arm):
        x,y=g[i],g[j];e,f=H(x),H(y)
        d=F(31,50)
        t=lambda x:min(x*(1-d),d*(1-x))
        r0=x*y+arm*r*t(x)*t(y)/(d*(1-d))
        pi=(r0,x-r0,y-r0,1-x-y+r0)
        J=2*K[arm]*sum(l*logmid(k/l) for k,l in zip(z,pi) if l)
        C=u[i]+u[j]+v[i]*v[j]
        B=base(x,y,e,f)+w[i]*(y-q)+w[j]*(x-q)+pos[i]*(f-a)+pos[j]*(e-a)+neg[i]*(b-f)+neg[j]*(b-e)
        return J-C if arm else J+s*C-B
    targets=[(0,0),(X,0),(X,X),(Y,0),(Y,X),(Y,Y)]
    for arm,ids in enumerate([[0,2485,2626,2850,2920,2924],[0,2485,2627,2850,2921,2925]]):
        for target,j in zip(targets,ids):
            i,l,z=cells[arm][j]
            scores=sorted((slack(h,t,z,arm),g[h],g[t]) for h in [i,i+1] for t in [l,l+1])
            need(scores[0][1:]==target and scores[1][0]-scores[0][0]>F(1,10**9))
    print("PASS all 12 minimizing corners and the active mean equality")
def upper():
    x=F(6474,10000);d=F(31,50);p=q/x;e=p*H(x)
    need(F(59,100)<e<F(61,100))
    total=0
    for j,(k,X,t) in enumerate(zip(K,[F(247752656,10**8),F(226023157,10**8)],[F(17042,10**6),F(15810,10**6)])):
        need(X**k.numerator>2**k.denominator)
        g=x*x+j*F(225,1000)*d*(1-x)**2/(1-d)
        a=p*p*g;u=p*p*(1-g);v=(1-p)**2
        need(a*(X+2*t+t*t)>a+u+v)
        z=(u+v)*logmid((X-1+2*t+t*t)/(u+v)**2)+2*u*logmid(u)+2*v*logmid(v/t)
        total+=(s if j else 1)*(k*(2*p*p*H(g)+z)+p*(1-p)*logmid(2)/2)
    need(total+F(1,10**14)<(D+F(862,10**7))*(e-F(1,10**16)))
    print("PASS uniform norm obstruction, epsilon < 862/10000000")
if __name__=='__main__':
    need(F(2,3**47)*9/8/47<F(1,10**22))
    witness()
    upper()
