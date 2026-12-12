"""Separate consistency tests for the pair and projection formulas."""
from arithmetic import ln
from itertools import product
from functools import cache
import sys
from random import Random
rng=Random(167035)
@cache
def term(k):
    if not k:return 0,0
    a,b=ln(k)
    return (a*k*10**20//1, b*k*10**20//1+1)
def entropy(row,upper):
    return term(sum(row))[upper]-sum(term(x)[1-upper] for x in row)
def join(a,b):
    out=[0]*len(a)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i|j]+=x*y
    return out
def pairs(file):
    count=0
    N=10**6
    with open(file) as src:
        m=int(next(src))
        for line in src:
            p,n,t,*_=map(int,line.split())
            u=p*N//10**14
            assert u*10**14==p*N
            v=-(-n*N//10**14)
            assert v<=u
            for rep in range(5):
                d=v if rep<3 else rng.randint(v,u)
                table=[N-u-d,d,d,u-d]
                if rep==0:
                    # Deterministic partner, three possible histories.
                    a=min(table[0]//4,table[1]//2)
                    rows=[[table[0],a,0,0],[0,table[1]-a,0,0],[0,0,d,u-d]]
                elif rep==1:
                    rows=[table]
                else:
                    rows=[[0]*4 for i in range(3)]
                    for j,x in enumerate(table):
                        a=rng.randint(0,x)
                        b=rng.randint(a,x)
                        for row,i in zip(rows,(a,b-a,x-b)):row[j]=i
                assert [sum(col) for col in zip(*rows)]==table
                H=sum(entropy(row,1) for row in rows)
                U=sum(entropy(join(a,b),0) for a,b in product(rows,repeat=2))
                assert U*10**14>=N*t*H
                count+=1
        assert count==5*m
    print("direct conditional OR entropy comparisons",count)
def projections():
    # First coordinate is mask 2, second mask 1. Refinement adds the high bit.
    for rep in range(500):
        for size in [4,8]:
            row=[rng.randint(1,18) for j in range(size)]
            l=[rng.randint(0,x) for x in row]
            a=[rng.randint(i,x) for x,i in zip(row,l)]
            x=[rng.randint(i,j) for i,j in zip(l,a)]
            u=[i-j for i,j in zip(row,x)]+x
            actual=join(u,u)
            W=join(row,row)
            free=[r-i for r,i in zip(row,l)]
            neg=join(free,free)
            assert [actual[i]+actual[i+size] for i in range(size)]==W
            assert sum(u[i] for i in range(size,2*size) if not i&2)==sum(x[0::4])+sum(x[1::4])
            assert sum(u[i] for i in range(size,2*size) if not i&3)==sum(x[0::4])
            for i in range(size):
                s=sum(free[j] for j in range(size) if i|j==i)
                def at(k):
                    t=k-l[i]
                    return row[i]*(W[i]-neg[i]+t*(2*s-t))-W[i]*k
                assert row[i]*actual[size+i]-x[i]*W[i]>=min(at(l[i]),at(a[i]))
            if size==4:
                A,B,C,D=row;e,f,h,j=x
                assert actual[4]==e*(2*A-e)
                assert actual[5]==f*(2*B-f)+2*(A*f+e*(B-f))
                assert actual[6]==h*(2*C-h)+2*(A*h+e*(C-h))
                assert actual[7]==j*(2*D-j)+2*((A+B+C)*j+(D-j)*(e+f+h))+2*(B*h+C*f-f*h)
    print("direct projection refinements",1000)
if __name__=='__main__':
    pairs(sys.argv[1]);projections()
