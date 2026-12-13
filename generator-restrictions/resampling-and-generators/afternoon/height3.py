"""Notes 66-67. Integer / rational checks only. No third-party modules."""
import sys
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
from collections import Counter
from itertools import combinations
from math import prod
def lattices(l):
 def rec(H):
  k=len(H)
  if k==l-1:
   yield H+[(1<<l)-1]
   return
  for x in range(1,1<<k,2):
   if all(x&v in H for v in H):yield from rec(H+[x|(1<<k)])
 yield from rec([1])
def solve(H,cols):
 l=len(H)
 n={j:H[j].bit_count() for j in cols}
 R=[{j for j in cols if H[j]>>i&1==0} for i in range(l)]
 if len(set(map(frozenset,R)))<l:return 'duplicates'
 assert all(a|b in R for a in R for b in R)
 def low(s):return min((n[i] for i in s),default=l)
 for k in range(1,l):
  for rows in combinations(R[1:],k):
   d=max(sum(i in r for r in rows) for i in cols)
   base=prod(map(low,rows))
   T=l**(k-d)
   if base<=T:return 'single'
   for a,b in combinations(rows,2):
    if a&b:
     w=base//(low(a)*low(b))*low(a&b)**2
     if w**l<=T**l<< (2*l-low(a-b)-low(b-a)):return 'pair'
 for a in R[1:]:
  for b in R[1:]:
   if (a==b and a!=R[-1]) or (a!=b and a&b):continue
   B=[a] if a==b else [a,b]
   U=1
   V=l**l
   for T in B:
    x=min(T,key=n.get)
    z=sum(x in r and r<=T for r in R)
    U*=l**l * z**(l-max(n[i] for i in T))
    V*=n[x]**l
   if U>=V:return 'block'
 return 'fail' 
def tiny():
 tot=Counter()
 for l in range(2,8):
  for H in lattices(l):
   tot['lattice']+=1
   for v in range(1,1<<(l-1)):
    z=solve(H,[j for j in range(l-1) if v>>j&1])
    tot[z]+=1
    assert z!='fail',(l,H,v)
 print('All lattices through size 7, linear extensions counted:',dict(tot))


# Natural log. The passed argument is always at least 2 here.
def series(v):
 z=(v-1)/(v+1)
 assert 0<=z<=F(1,3)
 a=2*sum(z**i/i for i in range(1,24,2))
 return a,a+2*z**25/(25*(1-z*z))

lo2,hi2=series(F(2))
@lru_cache(maxsize=None)
def log_bounds(v):
 v=F(v)
 e=v.numerator.bit_length()-v.denominator.bit_length()
 if v<2**e:e-=1
 assert e>=1
 a,b=series(v/(2**e))
 return e*lo2+a,e*hi2+b

@lru_cache(maxsize=None)
def logbits(k):
 p=k**4096
 v=p.bit_length()-1
 return v,v+(p!=1<<v)

def projection(l,g,m,S,direct,c):
 t=g*(l-2)-S
 assert t>0
 for j in range(1,g+1):
  a=max(0,m-(g*(g-1)-j*(j-1))//2)
  u=j*j+max(0,a*j-S+2*(m-a))
  c['supports']+=1
  if not direct:
   # c log K - j + u/K has its minimum at K=max(2,u/c).
   C=t/(l*log_bounds(l)[1])
   K=max(F(2),u/C)
   gap=C*log_bounds(K)[0]-j+u/K
   assert gap>0,(l,g,m,S,j)
   c['min_gap_ppm']=min(c['min_gap_ppm'],int(gap*10**6))
  else:
   # For K >= u*l*log_2(l)/t the natural-log version is increasing.
   hi=logbits(l)[1]
   end=max(2,(u*l*hi+4096*t-1)//(4096*t))
   for K in range(2,end+1):
    if j*K<=u:continue
    c['integer_checks']+=1
    assert t*K*logbits(K)[0]>=l*(j*K-u)*hi,(l,g,m,S,j,K)

def run(direct):
 tiny()
 assert 6**7>2**16  # l=8, n=2, exponent 7/16
 assert 128**3>18**5
 c=Counter()
 if not direct:c['min_gap_ppm']=10**8
 for k in range(1,16):
  D=2*(k+2)**2+k
  for g in range(k+1,D):
   start=max(2,6-g,(k*k*g+g+k-2)//(g+k-1))
   for m in range(start,min(g*(g-1)//2,D-g-1)+1):
    l=m+g+2
    b=m+g-k
    assert l>=8 and b>=4 and b<2*(k+2)**2
    c['triples']+=1
    if (k,g,m)==(2,3,3):
     c['cube']+=1
     continue
    if b**max(m+1,l//2)>=(k+2)**l:
     c['image']+=1
     continue
    def cap(v,w):
     # S^2 <= v(S+w(w-1))
     return (v+isqrt(v*v+4*v*w*(w-1)))//2
    S=min(g*(g-1)-(g-1-k),cap(g,m),cap(m,g))
    if direct:
     test=g*(g-1)-(g-1-k)
     while test**2>min(g*(test+m*(m-1)),m*(test+g*(g-1))):test-=1
     assert S==test
    if S<max(2*m,g*k):
     c['impossible']+=1
     continue
    c['projected']+=1
    c['max_l']=max(c['max_l'],l)
    c['max_k']=max(c['max_k'],k)
    projection(l,g,m,S,direct,c)
 assert c['triples']==sum(c[i] for i in ['cube','image','impossible','projected'])
 print('integer K' if direct else 'continuous K',dict(c))
 print('PASS. l >= 8 and k >= 16 outside the finite check as in the proof.')
if __name__=='__main__':
 if not __debug__:raise RuntimeError('assertions required')
 run('--direct' in sys.argv)
