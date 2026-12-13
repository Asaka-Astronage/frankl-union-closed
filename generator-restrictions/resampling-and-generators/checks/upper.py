"""Note 38, upper repeated pair. Uses exact rationals."""
from fractions import Fraction as Q
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('lower.py')))
need,lo,hi,F,ent,numbers=[m[k] for k in ('need','lo','hi','F','ent','numbers')]
def axis(w,a,b,G):
    need(w*hi(1+a)<1)
    for k in range(16):
        need(w*hi(b*(1+a*k))<lo(Q(2+k)))
    need(1+15*a>w*a*17)
    need(w*(lo(a)/2+lo(b)/4)>G and ent(w)/2>G and lo(Q(3))/3>G)
    print('weight',w,'gain',G)
def cost(L,t):
    H=L/(L-1)
    y=t/4
    rho=1/(1+y)
    base=2+lo(1+t)+t*lo((1+t)/t)-hi(1/rho)-y*hi(1/(1-rho))+t*(2-H)
    return base+F(t*H,F(L,F(L,Q('5.76')*(1+t))))-2*(L+Q('.002'))
def run():
    for s in ['.75 1.519 1.535 .33','.71 1.65 1.60 .37','.655 1.88 1.73 .427']:
        axis(*numbers(s))
    ts=numbers('.03 .05 .08 .12 .18 .24 .28 .34 .4 .5 .6 .7 .8 1 1.25 1.5 2 3 4')
    gaps=[]
    for i in range(580,1000):
        L=Q(i,500)
        G=Q('.37') if L<Q('1.38') else Q('.427')
        v=G+max(cost(L,t) for t in ts)
        need(v>0,i,v)
        gaps.append(v)
    print('intervals',len(gaps),'margin x 10^6 >=',int(min(gaps)*10**6))
    print('PASS')
if __name__=='__main__':run()
