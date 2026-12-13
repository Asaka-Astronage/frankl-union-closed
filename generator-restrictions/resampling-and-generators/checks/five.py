"""Certificates for Note 30: truncation of a product and bounds on leaf charges."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
from functools import cache

m=runpy.run_path(str(Path(__file__).with_name('neighbors.py')))
S,LL,F,lg,need=[m[k] for k in ('S','LL','F','lg','check')]
def lower(a):return Q(lg(a.numerator,a.denominator)[0],S)
def upper(a):return Q(lg(a.numerator,a.denominator)[1],S)
def exp_ok(a,b):
    # upper bound 2^-a+2^-b <= 1, via Taylor lower bounds.
    def ex(t):
        need(t>0)
        z=int(t*LL)
        u=v=S
        for j in range(1,25):
            u=u*z//(S*j)
            v+=u
        return Q(S,v)
    return 1-ex(a)-ex(b)
tables=[(4,750,550,1290),(5,750,1000,1448),(5,780,840,1348),(5,800,750,1297)]
def verify(k,t,g,c):
    t,g,c=(Q(i,1000) for i in (t,g,c))
    p=1/t;r=upper(1+c)
    need(p>r and t*lower(c)*k/2>=g and p*(k-1)>=k)
    z=Q(1);its=0;gap=Q(1)
    while z<128:
        u=Q((z.numerator*10100)//z.denominator,10000)
        n=(1+z)**k-z**k
        a=lower(n)
        gap=min(gap,exp_ok((p-r)*a,p*a-k*upper(c*u)))
        z=u;its+=1
    a=lower(k*128**(k-1))
    gap=min(gap,exp_ok((p-r)*a,p*a-k*upper(c*128)))
    need(gap>0)
    print('k',k,'t',t,'gain',g,'c',c,'intervals',its,'gap * 10^6 >=',int(gap*10**6))
@cache
def box(a):
    if a==750:return Q(3,4),Q(1,2),Q(1)
    x=Q(a,1000)
    s=(1-x)/F(Q(1),Q(7,2)*x)
    need(0<s<Q(1,2))
    h=s*upper(1/s)+(1-s)*upper(1/(1-s))
    return x+Q(1,1000),s,h
def mix():
    tested=skipped=0;gap=Q(1)
    for a0 in range(750,1000):
        a,s,h=box(a0)
        for b0 in range(750,a0+1):
            b,r,f=box(b0)
            if s+r<Q(1,2):
                skipped+=1
                continue
            best=-1
            for _,t,g,_ in tables[1:]:
                t,g=Q(t,1000),Q(g,1000)
                v=max(0,(a-t)/(1-t))
                if (1-v)*t+v*Q(3,4)>=b:
                    best=max(best,(1-v)*g+v*Q(55,100))
            need(best>=h+f-1,a,b,best,h+f-1)
            if a0!=750:gap=min(gap,best-h-f+1)
            tested+=1
    print('leaf intervals passed',tested,'excluded',skipped,'margin for raised charges * 10^6 >=',int(gap*10**6))
def flags():
    # One or two generators with no points shared with an outside generator.
    for k,t,g,_ in tables:
        t,g=Q(t,1000),Q(g,1000)
        p=1/t
        c={Q('.75'):Q('1.519'),Q('.78'):Q('1.431'),Q('.80'):Q('1.378')}[t]
        a=Q('1.44') if t==Q('.75') else Q('1.25')
        b=Q('1.25')
        d=Q('1.9')
        def power(x,y):
            need(x**p.numerator>=y**p.denominator)
        power(Q(2),1+c)
        power(Q(3),1+c*d)
        power(Q(3),d*d)
        power(Q(2),d)
        for shift,coef in [(Q(2),a),(Q(3,2),b)]:
            # (x+shift)^p/(1+c*x) is increasing past 10.
            need(p*(1+c*10)>=c*(10+shift))
            for n in range(11):
                power(shift+n,coef*(1+c*n))
        need(t*((k-1)*lower(c)/2+min(lower(a)/4,lower(b)/2))>=g or k==4)
        if k==4:need(t*3*lower(c)/2>=g)
        need(t*((k-2)*lower(c)/2+lower(d)/2)>=g)
        print('empty coordinates 1 or 2, selected',k,'t',t,'passed')
if __name__=='__main__':
    for row in tables:verify(*row)
    flags()
    mix()
    print('PASS')
