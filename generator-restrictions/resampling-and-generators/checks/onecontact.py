"""Note 40. One exceptional external coordinate. Integer power certificates."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('doublemark.py')))
bound,lo,need=[m[k] for k in ('bound','lo','need')]
def below(x,p):
    d=10**7
    k=p.denominator
    n=d**k*x.numerator**p.numerator//x.denominator**p.numerator
    l,h=0,1
    while h**k<=n:h*=2
    while l+1<h:
        j=(l+h)//2
        if j**k<=n:l=j
        else:h=j
    return Q(l,d)
def check(t,a,b):
    p=1/t
    def diff(x,y,z):
        eps=Q(1,10**7)
        return below(x,p)-below(y,p)-eps-a*(below(z,p/2)+eps)
    need(2<b<3 and 1+6*b+7*b*b<49 and b+b*b<14)
    need(1+a<=below(Q(2),p))
    tests=[diff(Q(3),Q(2),b*b/4)]
    for r in range(1,6):
        for q in range(r*r//4+1):
            tests.append(diff(Q(2+2*r+q),Q(1+r+q),1+b*r+b*b*q))
    g=t*lo(a)/2+lo(b)/2+bound(t,0)
    print(t,b,int(10**6*min(tests)),int(10**6*g))
    need(min(tests)>0 and g>1)
if __name__=='__main__':
    print('t, b, lower bounds x 10^6 on increment slack and total gain')
    for T,A,_ in m['table']:
        B=216 if T<=735 else (215 if T==740 else 212)
        check(Q(T,1000),Q(A,10000),Q(B,100))
    print('PASS')
