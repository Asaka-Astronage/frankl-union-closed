"""Exact checks for the limiting collision calculation and the binary test."""
from fractions import Fraction as Q
from pathlib import Path
from runpy import run_path
lib=run_path(str(Path(__file__).with_name('frequency.py')))
U,c,check,upper_entropy=(lib[name] for name in ['U','c','check','upper_entropy'])

def lower_entropy(x): return -x*U(x)-(1-x)*U(1-x)

def scalar(p):
    return 3*upper_entropy(2*p-p*p)+4*upper_entropy(p+p*(1-p)/2)-7*lower_entropy(p)

def check_vertices(p):
    # x=max cluster mass, y=2nd, u=3rd. The objective is increasing in x
    # when x>=y>=u. At the upper endpoint x=min(p,1-p-y), and
    # u=min(y,p-y), the objective is convex on each piece in y.
    D=[Q(0),1-2*p,p/2,(1-p)/2]
    check(all(i<=j for i,j in zip(D,D[1:])))
    V=1-3*p+3*p*p
    def obj(y):
        x=min(p,1-p-y)
        u=min(y,p-y)
        return x*x+y*y+(1-x-y)*u
    check(max(obj(y) for y in D)==V)
    check(obj(D[1])==obj(D[2])==V)
    check(obj(D[3])==V-(1-p)*(1-2*p)/2)
    for j,(l,r) in enumerate(zip(D,D[1:])):
        if r==l:continue
        mid=(l+r)/2
        check(2*(obj(l)+obj(r)-2*obj(mid))/(r-l)**2==[0,2,2][j])
    return p*(1-V)

def exact_design():
    # A tight regular incidence example at c=2/5. It need not be union-closed.
    # w=(2/5,1/5,1/5,1/5), row masses equal to w.
    p=Q(2,5)
    w=[p,p/2,p/2,p/2]
    rows=[{0},{1,2},{1,3},{2,3}]
    check(all(sum(w[i] for i in row)==p for row in rows))
    check(all(sum(m for m,row in zip(w,rows) if i in row)==p for i in range(4)))
    check(sum(m*m for m in w)==1-3*p+3*p*p)
    print('regular four-pattern collision probability',sum(m*m for m in w))

def bit_check():
    count=0
    for i in range(4):
        for j in range(4):
            if bool(i)!=bool(j):continue
            A=[i&1,i>>1];B=[j&1,j>>1]
            crossed=sum(x|y for x in A for y in B)
            check(2*(crossed-sum(A)-sum(B))>=int(i in (1,2))+int(j in (1,2)))
            count+=1
    print('shared-union bit patterns',count)
if __name__=='__main__':
    bit_check()
    p=Q(404,1000)
    check(scalar(p)<Q(-2,1000))
    print('gap for one-bit input .404 (units of 1e-9, rounded up)',-(-10**9*scalar(p)//1))
    for i in range(1001):
        check_vertices(Q(2,5)+Q(i,10000))
    print('vertex and quadratic checks on 1001 rational parameters passed')
    val=check_vertices(c)
    check(val>Q(28906,100000))
    print('coefficient at c=.40111',val)
    exact_design()
