"""Independent integer checks, finite catalog validation and asymptotic scales."""
from collections import Counter
from itertools import combinations,product
from fractions import Fraction as Q
from pathlib import Path
from math import prod, exp,log,log2,sqrt,comb
import json
def close(g):
    r={0}
    for a in g:r|={b|a for b in r}
    return r
def B(N):
    if not N:return 0
    k=N.bit_length()-1
    return (k+2)*N-2**(k+1)
def data(F):
    w=sum(x.bit_count() for x in F)
    E=sum((x^(1<<i)) in F for x in F for i in range(x.bit_length()) if x>>i&1)
    return len(F),w,E,w+E-B(len(F))
def core(F,n):
    def roots(x):
        s=x
        for y in F:
            if y&x==y:s&=~y
        return s.bit_count()
    return Counter(roots(x) for x in range(2**n))
def margin(masks,F):
    # Split into fibres independently, then compute corrected child costs
    parts=[]
    for D in masks:
        a={}
        for x in F:a.setdefault(x&D,set()).add(x&~D)
        parts.append(a)
    J=0
    for t in product(*parts):
        H=[a[z] for a,z in zip(parts,t)]
        m=prod(map(len,H))
        fixed=sum(z.bit_count() for z in t)
        for k,z in enumerate(t):
            for j in range(5):
                if z>>j&1:
                    J+=len(H[k]&parts[k].get(z^(1<<j),set()))*(m//len(H[k]))
        stripped=[]
        for block in H:
            common=31
            for word in block:common&=word
            fixed+=common.bit_count()
            stripped.append([x^common for x in block])
        if not all(0 in a for a in stripped):
            single=sum(sum(z.bit_count()==1 for z in a) for i,a in enumerate(stripped)
                       if all(0 in s for j,s in enumerate(stripped) if j!=i))
            child=B(m+1)-single
        else:child=B(m)
        J+=fixed*m+child
    return J-B(len(F)**len(masks))
def s1():
    F=close([7]+[1<<i|1<<j for i in range(3) for j in (3,4)])
    print('block',data(F),core(F,5))
    for k in (1,2,3):
        vals=Counter()
        for C in combinations(range(25),k):
            masks=[sum(1<<(x%5) for x in C if x//5==i) for i in range(5)]
            vals[margin(masks,F)]+=1
        print('split',k,sorted(vals.items()),'pass',sum(v for t,v in vals.items() if t>=0))
        assert max(vals)==(-279820,-70731,1051906)[k-1]
    N=23**5;e=5*5*23**4
    print('n25 N,e,j1 slack',N,e,N+2**23-e)
    assert N+2**23-e==7828926
    for G,n in [([7],3),([7,28],5),([4,10,48,64,129,192,256,388],9),
                ([12,8,10,9,48,192],8),([12,8,10,9,48,192,7],8)]:
        A=close(G);P=core(A,n)
        print(G,data(A),sorted(P.items()),'H(-1)',sum(v*(-1)**i for i,v in P.items()))
def pairs(A,n):
    assert all(x|y in A for x,y in product(A,repeat=2))
    N=len(A)
    d=[sum(x>>i&1 for x in A) for i in range(n)]
    U={(i,j):sum(not x&(1<<i|1<<j) for x in A) for i,j in combinations(range(n),2)}
    D={t:Q(2*u+abs(d[t[0]]-d[t[1]]),2*N) for t,u in U.items()}
    return d,U,D
def p2():
    A={0,1,2,3,6,7}
    d,u,D=pairs(A,3);print('six row',d,D)
    w={x:(1 if x&2 else 3)/10 for x in A}
    G=Counter()
    for x,y in product(A,repeat=2):G[x|y]+=w[x]*w[y]
    H=lambda r:-sum(v*log2(v) for v in r.values())
    print('tilted gain bits',H(G)-H(w))
    A={0}
    for t in [1,2,4]:
        for h in range(32):
            if (t==1 and h&12==0) or (t==2 and h&3==0) or (t==4 and h<16 and h&3!=3 and h&12!=12):
                A.add(t|((31-h)<<3))
    A=close(A)
    d,u,D=pairs(A,8)
    print('35 row',len(A),[u[i] for i in combinations(range(3),2)],min(u.values()))
    assert len(A)==35 and min(u.values())==2
    for A in [{0,1,3,5,7,11,15,21,23,24,25,27,29,31},{0,1,14,15,17,21,31,33,41,47,49,51,53,55,57,59,61,63}]:
        d,u,D=pairs(A,max(A).bit_length())
        print('stronger toggle examples',len(A),d,'pivot partner losses',[x for k,x in D.items() if 0 in k])
    T=Counter()
    for line in Path('inputs/catalog.jsonl').read_text().splitlines():
        sc,n,_,g=json.loads(line)
        A=close(g);d,u,D=pairs(A,n);N=len(A)
        assert d[0]==max(d)<N-1 and len(g)<=7
        best=min(D[0,j] for j in range(1,n))
        assert best==(Q(16,65) if sc else Q(1,4))
        if not sc:
            assert any(2*d[j]==N and 2*u[0,j]==N-d[0] for j in range(1,n))
        T[best]+=1
    print('all supplied reduced catalog records',T)
    assert T[Q(1,4)]==455 and T[Q(16,65)]==26
    for b in [1/4,1/3,.37356]:
        print('B, prescribed, existential necessary',b,1-sqrt(b),.5-(sqrt(b)-.5)/(4*sqrt(b)-1-2*b))
    for rho in [.3850905,.3888,.4,.42265]:
        d=.5-rho
        a=(-(.5-d)+sqrt((.5-d)**2+d*d))/(2*d*d)
        print('rho, lambda, L, square',rho,a,(.5+a*d)**2,(1-rho)**2)
        assert abs((.5+a*d)**2-(.5+a*(.5-2*rho)))<1e-10
    for t in [2,4,8,16,32,64]:
        k=t*t;W=(t+1)**k+t**k-1
        rb=Q((t+1)**(k-1)+t**k-1,W);rc=Q((t//2+1)*(t+1)**(k-1)+t**k//2-1,W)
        worst=rc/(1-2*rb+2*rc)
        print('slice',t,float(rb),float(rc),float(worst),'pivot loss using C',float(Q(2,W+2)+Q(W,2*(W+2))*(1-rc)))
    # explicit constant-gap eligible pivot: L={0,all}, H=Boolean cube
    # for growth with comparable slices use L=2^(n-1) on all but one bit,H=2^n
    # upper vs upper projected unions in the enlarged example, disjoint supports
    for n in [8,16,32,64,128,256,512]:
        N=3*2**(n-1);m=int(log2(N/log(N)));S=2**(m+1)-1
        u=2*(2**m-1)**2/(N+S)**2
        print('Renyi',n,'top lower',u,'H2 upper/logN',-2*log(u)/log(N),'Shannon lower/logN',
              (2**n/(2**n+S))**2*n*(-.75*log(.75)-.25*log(.25))/log(N))
    # 2 exact rational Claim S lines
    a,b,c,d=Q(757489,6250000),Q(1620967,12500000),Q(170659821,100000000),-Q(1147243,1562500)
    v=(c-a)/(b-d);print('S envelope',v,1/(a+b*v),float(1/(a+b*v)))
    assert v>1 and 1/(a+b*v)<Q(2784165,10**6)
    n,l,t,M,k=1000000195087,389062310257,7,100000,3
    p=l/n;u=2*p-p*p;eta=.00005
    h=lambda x:-x*log(x)-(1-x)*log(1-x)
    bad=1/(M-2*k)+n/(4*(eta*n-5*k)**2)
    gain=(M+3)*log(2)+(1-bad)*(n*h(p)+n*h(u-eta)+log(n+1))/2+bad*n*log(2)-(n*h(p)-log(n+1)+k*log(p-k/n))
    cap=Q(l,n)+(1-Q(l,n))*Q(t,M)
    print('recursive exact cap margin',Q(389105,10**6)-cap,'entropy upper gain',gain)
    assert cap<Q(389105,10**6) and gain< -3.81e9
if __name__=='__main__':s1();p2()
