"""Exact fixtures for the early Level-2 tests. No upstream imports."""
from fractions import Fraction as F
from itertools import combinations,product
from math import comb, log2
from functools import reduce
from operator import or_
def check(A):assert all(x|y in A for x,y in product(A,repeat=2))
def deg(A):return [sum(x>>i&1 for x in A) for i in range(max(A).bit_length())]
def close(gen):
    A={0}
    for x in gen:A.update([x|y for y in A])
    check(A);return A
A={0,1,2,3,7};check(A)
N=len(A);d=deg(A)
cov=[F(sum((x>>i)&(x>>j)&1 for x in A),N)-F(d[i]*d[j],N*N) for i,j in combinations(range(3),2)]
irr=[x for x in A if x and reduce(or_,[y for y in A if y!=x and x|y==x],0)!=x]
rank=[sum((x&i==i)!=(x&j==j) for x in A) for i,j in combinations(irr,2)]
print('covariances, irreducibles, ranks',cov,irr,rank)
assert min(cov)==F(1,25) and max(rank)==2
for n in [6,14]:
    A={0}|{x for x in range(1<<n) if x.bit_count()>=n-3}
    print('threshold',n,len(A),F(14,len(A))-F(1,2))
    A={(1<<(n//2))-1,(1<<n)-(1<<(n//2)),(1<<n)-1};check(A)
    sizes=[n-reduce(or_,[x for x in A if not x&t],0).bit_count() for t in (sum(1<<i for i in v) for v in combinations(range(n),3))]
    print('two disjoint blocks',n,'E|K|, slack',F(sum(sizes),len(sizes)),3+F(n,3)-F(sum(sizes),len(sizes)))
A={6,7,9,11,13,14,15};check(A)
def peak(U):return F(max(deg(U)),len(U))
res=[peak({x&~(1<<i) for x in A}) for i in range(4)]
print('deletion',peak(A),res)
assert res==[F(4,5)]*4 and peak(A)==F(5,7)
B,C=7,56
H=close([B]+[1<<(i+3) for i in range(3)]+[(1<<i)|(C^(1<<(i+3))) for i in range(3)])
A={0,B}|{64|x for x in H};check(A)
d=deg(A)
def score(i,j):
    return len(A)-4*sum(not x&(1<<i|1<<j) for x in A)-2*abs(d[i]-d[j])
v=[score(6,i) for i in range(6)]
print('Wave 2',len(A),d,v,score(3,4))
assert v==[-1]*3+[1]*3
print('sparse L4 full-chain RHS and LHS',4+8/5-sum((1-2*i/5)**2 for i in range(1,5)),2*log2(5))
print('801 row non-UC test',F(307,801),F(200,801),2*comb(300,3)+2)
