"""Equal laws of conditional zero probabilities, distinct pooled cross entropy."""
from fractions import Fraction as F
from collections import Counter,defaultdict
from itertools import combinations
from math import log
def profile(f,i):
 d=Counter(x% (1<<i) for x in f)
 z=Counter(x% (1<<i) for x in f if not (x>>i)&1)
 return d,{a:F(z[a],v) for a,v in d.items()}
def marginal(f,i):
 d,q=profile(f,i);c=Counter()
 for a in d:c[q[a]]+=d[a]
 return tuple(sorted(c.items()))
def evaluate(f,i):
 d,q=profile(f,i);ce=F(1);entropy=F(1)
 for a in d:
  for b in d:
   w=d[a]*d[b];p=q[a]*q[b];r=q[a|b]
   for z,t in ((p,r),(1-p,1-r)):
    if not z:continue
    k=int(z*w);assert k==z*w and t
    ce*=t**k;entropy*=z**k
 return entropy/ce
def search(n):
 tab={}
 for k in range(2,1<<n):
  for g in combinations(range((1<<n)-1),k-1):
   f=g+((1<<n)-1,)
   if any(x|y not in f for x,y in combinations(f,2)):continue
   key=tuple(marginal(f,i) for i in range(n))
   r=evaluate(f,n-1)
   if key in tab and tab[key][1]!=r:
    print(n,k,key,tab[key],(f,r));return True
   tab[key]=f,r
 return False
if __name__=='__main__':
 for n in (2,3,4):
  if search(n):break
