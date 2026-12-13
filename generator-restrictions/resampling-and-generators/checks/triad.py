"""Note 32, repeated class of three in a mask of size >=4. Exact rational bounds."""
from fractions import Fraction as Q
from functools import cache
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('quartet.py')))
check,lo,hi,gap,discounts=[m[k] for k in ('check','lo','hi','gap','discounts')]
def nums(s):return tuple(map(Q,s.split()))
def ge(x,y,r):
    check(x**r.numerator>=y**r.denominator,x,y,r)
def g_row(line):
    u,a,c,b,l,e,d,g=nums(line)
    p=1/u
    ge(Q(2),1+c,p)
    if a:
        ge(Q(7),1+a,p/3)
        ge(Q(7),a*a/p,p-1)
        ge(Q(2),1+a,p)
        g0=u*3*lo(a)/2
        check(g0>=g)
    for shift,r in [(Q(2),b),(Q(3,2),l)]:
        check(p*(1+c*10)>=c*(10+shift))
        for n in range(11):
            ge(n+shift,r*(1+c*n),p)
    g1=u*(lo(c)+min(3*lo(b)/8,lo(l)/2))
    ge(Q(2),e,p)
    ge(Q(3),e*e,p)
    ge(Q(3),1+c*e,p)
    ge(Q(4),1+c*(e*e),p)
    ge(Q(2),d,p)
    ge(Q(3),d*d,p)
    g2=u*(lo(c)/2+min(7*lo(e)/8,3*lo(d)/4))
    check(g1>=g and g2>=g,u,g,g1,g2)
    return u,g
table=[
'.565 2.1519 2.4103 1.9981 1.4843 2.1000 2.6438 .877',
'.60 1.9478 2.1748 1.8841 1.4504 2.0432 2.4980 .833',
'.62 1.8467 2.0586 1.8281 1.4331 2.0146 2.4253 .806',
'.64 1.7552 1.9536 1.7777 1.4171 1.9883 2.3591 .779',
'2/3 1.6457 1.8284 1.7178 1.3975 1.9566 2.2795 .718',
'.75 0 1.5198 1.5378 1.3154 1.8761 2.0800 .500']
gains=[g_row(line) for line in table]
check(gains[-1][1]==Q(1,2))
def gain(u):
    for (i,a),(j,b) in zip(gains,gains[1:]):
        if i<=u<=j:return ((j-u)*a+(u-i)*b)/(j-i)
    raise ValueError(u)
# lower bound on 2^(3-h) with 3<=h<=6
@cache
def power(h):
    check(3<=h<=6)
    k=6-h
    z=k*m['m']['LL']/m['m']['S']
    unit=1<<55
    t=s=unit
    for j in range(1,20):
        t=t*z.numerator//(j*z.denominator)
        s+=t
    return Q(s,unit*8)
@cache
def choices(L,rev):
    h=L/(L-1)
    e=power(h)
    arr=[(Q(0),Q(0))]
    for j in ([0] if rev else [35,40,45,50,55,60,65,70,75,80,85,90]):
        p=Q(j,100)
        if rev:b=Q('.59');a=-hi(Q(8,7))
        else:b=p;a=-hi(1/(1-p))/4
        r=e*b
        arr.append((a+lo(1/(1-r)),min(1,h*r/(1-r))))
    return arr
def grids():
    check(Q('.59')**4<=Q(1,8))
    delta=Q('.093')
    check(discounts(Q('.71'))[1]>delta)
    for j in range(710,751,5):
        t=Q(j,1000)
        z=discounts(t)[0]
        pad=max(0,delta-z)
        minimum=Q(2)
        for i in range(600,750):
            L=Q(i,500)
            g=gain(1-L*(1-t))
            r=min(max(x+y*pad for x,y in choices(L,rev)) for rev in (False,True))
            margin=g+L*z+r-3*(L+Q(1,500)-1)
            check(margin>0,t,L,g,r,margin)
            minimum=min(minimum,margin)
        print('t',t,'margin * 10^6 >=',int(minimum*10**6))
def recur():
    K=Q('1.75')
    check((3/K)**5<2**4)
    step=gap['step'];M=gap['M']
    step(0,K,M(3,1))
    for i in range(1,4):
        for b in range(1,i+1):
            step(M(i,b),K,M(i+3,b))
    step(Q(2),K,Q(2)+Q(15,16))
    print('recurrence passed')
if __name__=='__main__':
    print('entropy constants passed',len(gains))
    grids()
    recur()
    print('PASS')
