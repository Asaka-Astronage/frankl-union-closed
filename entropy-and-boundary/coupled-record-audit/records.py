"""Independent numerical checks. All logs natural. No sibling imports."""
from math import log,log1p,sqrt,exp,comb,prod
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from scipy.optimize import brentq,minimize_scalar
import numpy as np

def h(x):return -x*log(x)-(1-x)*log1p(-x) if 0<x<1 else 0.
def kl(x,y):return -h(x)-x*log(y)-(1-x)*log1p(-y)
def row(m,q,j=2):
    b=m/q;v=b*b;t=2*m*q/(m+q);a=2.**(-j)
    e=b*h(q);u=v*h(q*q)
    IK=2*h(m)-2*m*(1-m)*log(2)-u-v*(1-q*q)*h(2*q/(1+q))-(1-v)*h(t)
    O=2*(h(m)-e)-IK
    # conditional K information on a not-both-live cell, K=1 with prob t
    pay=(1-v)*((1-t/4)*h((.5-t/4)/(1-t/4))-.75*t*h(1/3)-(1-t)*log(2))
    fj=v*h(q*q+2*a*q*(1-q))+(1-v)*h(a*t)-e-h(a)/log(2)*O+(j==2)*pay
    return u-e,fj,e,pay
def unexp(m,q,j,T,x):
    base,f,*_=row(m,q,j)
    a=2**-j; g=2*m-1;B=T-1+2*m*a/g;L=T*g
    d=h(m*m)-h(m);H=h(m*m+2*a*m*(1-m))-h(m)
    J=h(x*m+(1-x)*m*m)-x*h(m)-(1-x)*h(m*m)
    return x*(B*d+H)+(1-x)*((B+L)*base+f)+L*J
def rows():
    for q in (.6845,.8554,.6873,.85236,.85545,.85):
        m=.610895
        b=m/q
        print('rate',q,'three masses',m,b-m,1-b,'exact R floor',b*b*kl(q*q,q),'e,P2',row(m,q)[2:],
              'feature',(h(.91*q)/.91-h(q))/q+log(.91),'marker entropy given focal',(1-m)*h((1-b)/(1-m)))
    q1,q2=.6845,.8554
    # independent two-block exact forecast panel: R of two literal reads adds
    print('joint literal R lower',sum((m/q)**2*kl(q*q,q) for q in (q1,q2)))
    for q in (.6845,.85545,.8500):
        print('rate sensitivity .389105 pure4',q,unexp(m,q,4,4.5483,.5411))
    print('three rate failure T intercept/slope',unexp(.609,.8,3,0,.5),unexp(.609,.8,3,1,.5)-unexp(.609,.8,3,0,.5))
    res=minimize_scalar(lambda x:-unexp(.61,.6845,2,6,x),bounds=(0,1),method='bounded',options={'xatol':1e-14})
    print('C1 anchor max',res.x,-res.fun)
    print('E2 free hom unexposed example',min(unexp(.6108,q,4,4.54758,.541116) for q in (.6845,.8554)))
    zroot=brentq(lambda p:h((1-p)**2)-h(p)+(1-2*p)*(log(2)-h(p)),.38,.4)
    print('disclosure root',zroot,'coefficients at .389105',h(m*m)-h(m),h(m*m)-h(m)+(2*m-1)*(log(2)-h(m)))
    print('marker .72 H given focus',(1-m)*h((1-m/.72)/(1-m)))
    print('Track C singleton',-4/25*log(4)*(9.55-1+2*.6112*.12875/.2224+.2224*9.55*(1-6011117/11603250)+1-2*.12875))
    for m,q in [(.61,.68446366804),(.61,.85),(.61684,.6949)]:
        d=(m/q-m)/(1-m);v=lambda z:z+2*(m-z)*d+(1-2*m+z)*d*d
        z=sum((m*r)**2/(m*r+(1-m)*(1-r)) for r in [.13,.87])
        b,f,e,_=row(m,q);c=v(z)*h(z/v(z))-e
        print('BSC',m,q,'z,b,f,e,c,net at .390',z,b,f,e,c,281/44*b+f+1.32*c)
        if m==.61684:
            u=.51556890163664;g=2*m-1
            C=max(-a*log(u)-(v(a)-a)*log(1-u)-e for a in (m*m,m))
            print('BSC tangent',C,b+g*C,max(row(m,q,j)[1]+(g-2*m*2**-j)*C for j in range(2,60)))
    for p in (.389105,.395):
        q=.854;m=1-p
        print('deletion u/e',p,(m/q)*h(q*q)/h(q))
    # finite static checks, keep tiny q complement symbolic
    root=brentq(lambda b:h(b)-h(2*b-b*b)-(1-2*b)*b*(1-b)*log((1-b)/b),.39,.41)
    print('static limiting root',root,'F(.39991105144)',(lambda b:h(b)-h(2*b-b*b)-(1-2*b)*b*(1-b)*log((1-b)/b))(.39991105144))
    K=65536;b=.39992;eps=1e-12;t=.097405/(K*.693147);e=t/2**64
    p=(1-e)*(b+eps*b*(1-b))+e
    print('static p, S, W coarse',p,t*K*log(2)-(1-e)*p*(1-p)*log((1-b)/b),
          h(2*b-b*b)-(1-e)*(1-eps)*h(b)+t*(K*log(2)+1-2*(1-e)*K*log(2)*b))
def code():
    L=6;d=6
    pairs=list(combinations(range(L),2))
    words=[frozenset(i for i,P in enumerate(pairs) if a not in P) for a in range(L)]
    unions={words[i]|words[j]:(i,j) for i,j in combinations_with_replacement(range(L),2)}
    assert len(unions)==L*(L+1)//2
    fr=F(4,6)*F(2**(d-1),2**d-1)
    ent=F(4,6)*F(2**d-2,2**d-1)*log(2)
    print('six-symbol active groups, unions, frequency, entropy lower',list(map(len,words)),len(unions),fr,float(fr),ent)
    assert ent>.35 and fr<F(38,100)
    # For each ordered donor symbol pair, every pooled pattern projects to the
    # same set of active groups as the logical pooled unordered distinct symbols.
    for j in [2,3,4]:
        D=F(); N=F()
        for a,b,c,d0 in product(range(L),repeat=4):
            designated=lambda x,y:F(int(x==0)+int(y==0),2)**j
            D+=F(int(a==c==0)+int(b==d0==0),2)**j/L**4
            N+=designated(a,b)*designated(c,d0)/L**4
        print('diagnostic',j,D,N,'delta',D-N)
        assert D-N==2*F(1,2**j)*(1-2*F(1,2**j))*(L-1)**2/L**4
        # characters that survive conditional mixed-output orientation
        nz=[mask for mask in range(1,2**j) if abs(sum((-1)**((mask&x).bit_count()) for x in range(1,2**j-1)))==2**j-2]
        print('surviving nontrivial characters',nz)
    # A has M-1? exact M = old size -1 + R on replacing its single top
    # by a free d-cube. Demonstrate KL slack even with ordered old donors.
    d=4096
    print('apex numerical scale (ratio M/R=129 as an illustration)')
    # conditional on the other donor also in apex, L=#zeros of a fair d-cube
    # yields L bits of uncertainty under full counts and both old donor values.
    gain=d/(2*129); rate=4092
    print('log2(M/R)',log(129,2),'KL saving in bits',gain,'D upper',d+log(129,2)-gain,'slot log2 rate',rate)
    assert d+log(129,2)-gain<rate<d
    for r in [4,8,16]:
        print('r, log2 K/M^r, log2 K/R^r, log2 high TV bound',r,r*(rate-d-log(129,2)),r*(rate-d),-1+r*(log(129,2)-rate)/2)
    # Verify exact conditional likelihood calculation on a two-word toy base
    # with old values 0,1, top replaced by a free 3-cube
    from collections import Counter
    A=[(0,0)]+[(1,y) for y in range(8)]
    sig=lambda x,y:(x[0],y[0],tuple((x[1]>>i&1)+(y[1]>>i&1) for i in range(3)))
    c=Counter(sig(x,y) for x,y in product(A,repeat=2))
    t=Counter(sig(A[-1],y) for y in A)
    div=sum(n/9*log(9*n/c[k],2) for k,n in t.items())
    print('toy KL',div,'upper',log(9,2)-8/9*1.5)
    assert abs(div-(log(9,2)-8/9*1.5))<1e-12
if __name__=='__main__':rows();code()
