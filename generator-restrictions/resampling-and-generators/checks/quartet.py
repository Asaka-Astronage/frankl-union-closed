"""Four repeated traces (note 31). All certifying computations use rational arithmetic."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
base=Path(__file__).parent
m=runpy.run_path(str(base/'five.py'))
F,lo,hi,check=[m[i] for i in ('F','lower','upper','need')]
gap=runpy.run_path(str(base/'gap.py'))
def entropy(s):
    return s*hi(1/s)+(1-s)*hi(1/(1-s))
def leaves():
    for k in range(2,8):
        s=Q(k-1,k)
        check(2*lo(Q(k)) + s*lo(1/s)+lo(Q(k))/k>=6*s)
    check(F(1,Q(2))>Q(1,3))
    check(Q('2.45')**3<15<Q('2.47')**3 and Q('1.45')**2>2 and Q('1.47')**3<4)
    print('private points of leaves passed')
def discounts(t):
    f=Q(11)
    for _ in range(3):f=F(1,f)
    if t==Q('.71'):return Q(0),F(1,f)
    w=t-Q('.005')
    upper=Q(1,2)
    for D in [Q(0),Q(1,4),Q(1,2),Q(3,4),Q(1),Q(9,8)]:
        B=Q(7,2)*w-D
        a,b=F(1,B),F(1,D)
        check(a>b)
        # 1-w >= s*a + (.5-s)*b when s<=.5.
        if a/2>1-w:upper=min(upper,(1-w-b/2)/(a-b))
    check(0<upper<Q('.4'))
    z=1-entropy(upper)
    check(upper*(1+Q(8,7))<1)
    return z,z+upper*f
table=[
(710,15948,16545,1354,2235),
(715,15776,16364,1349,2229),
(720,15607,16187,1344,2223),
(725,15441,16014,1339,2217),
(730,15279,15844,1334,2211),
(735,15120,15678,1329,2205),
(740,14964,15515,1324,2199),
(745,14811,15355,1320,2194),
(750,14662,15198,1315,2188)]
def costs(row):
    T,A,C,B,E=row
    t=Q(T,1000);p=1/t;a=Q(A,10000);c=Q(C,10000);b=Q(B,1000);e=Q(E,1000)
    def ge(x,y,r=p):
        check(x**r.numerator>=y**r.denominator,x,y,r)
    ge(Q(15),1+a,p/4)
    ge(Q(15),a**3/p,p-1)
    ge(Q(2),1+a)
    check(Q(7,5)<=a<=Q(8,5))
    ge(Q(2),1+c)
    for h,k in [(Q(2),Q('1.5')),(Q('1.5'),b)]:
        check(p*(1+10*c)>c*(10+h))
        for j in range(11):ge(j+h,k*(1+j*c))
    ge(Q(3),1+c*e)
    ge(Q(2),e)
    ge(Q(3),Q(4))
    z,r=discounts(t)
    g0=2*t*lo(a)
    g1=t*(Q(3,2)*lo(c)+min(Q(7,16)*lo(Q('1.5')),lo(b)/2))
    g2=t*(lo(c)+min(lo(e)/2,Q(2,3)))
    g=min(g0,g1,g2)
    check(g+z>Q('.925') and g+r>1)
    print(T,*[int(10**6*n) for n in (g0,g1,g2,z,r,g+z,g+r)])
def recurrence():
    G=gap
    k=Q('2.11')
    check(2**37> (4/k)**40)
    step=G['step'];M=G['M']
    step(0,k,M(4,1))
    for s in range(1,4):
        for b in range(1,s+1):
            step(M(s,b),k,M(s+4,b))
    print('transition for a class of four passed')
if __name__=='__main__':
    leaves()
    print('t/0.001   G0,G1,G2,Z,Z+R,G+Z,G+Z+R (lower bounds in millionths)')
    for row in table:costs(row)
    recurrence()
    print('PASS')
