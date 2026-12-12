from total import *
from math import isclose
from itertools import permutations
def direct(f,n):
 pairs=list(product(f,repeat=2))
 t=F(len(f))**len(pairs)
 for i in range(n):
  def prefix(a):return tuple((a>>j)&1 for j in range(i))
  def count(a,b):return tuple(x+y for x,y in zip(prefix(a),prefix(b)))
  c=Counter(count(a,b) for a,b in pairs)
  d=Counter((count(a,b),((a|b)>>i)&1) for a,b in pairs)
  t*=prod(k**k for k in d.values())/F(prod(k**k for k in c.values()))
 return t
A=(0,5,11,13,14,15);B=(0,7,9,13,14,15)
assert tuple(sorted((x&3)|((x&4)<<1)|((x&8)>>1) for x in A))==B
assert trajectory(A,4)==trajectory(B,4)
for f in [A,B]:
 assert all(a|b in f for a,b in product(f,repeat=2))
 assert direct(f,4)==prod(terms(f,4))
 print(f, 'sum R',log(direct(f,4))/36)
ratio=direct(A,4)/direct(B,4)
assert ratio==F(3**12,2**20)
print(ratio,log(ratio)/36)
for n in range(1,5):
 tab={};nf=0;bad=0;first=None
 for k in range(1,(7 if n==4 else (1<<n)+1)):
  for g in combinations(range((1<<n)-1),k-1):
   f=g+((1<<n)-1,)
   if any(x|y not in f for x,y in combinations(f,2)):continue
   nf+=1
   key=trajectory(f,n);r=direct(f,n)
   if key in tab and tab[key]!=r:
    bad+=1
    if not first:first=k
   else:tab[key]=r
 print('n, families, first differing size',n,nf,first)
 assert first==(6 if n==4 else None)
