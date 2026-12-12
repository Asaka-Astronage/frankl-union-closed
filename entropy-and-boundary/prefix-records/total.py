from witness import *
from math import prod
def trajectory(f,n):
 qs=[profile(f,i)[1] for i in range(n)]
 return tuple(sorted(tuple(q[x%(1<<i)] for i,q in enumerate(qs)) for x in f))
def terms(f,n):
 for i in range(n):
  q=profile(f,i)[1]; z=defaultdict(Counter);ce=F(1)
  for a,b in product(f,repeat=2):
   hist=tuple(((a>>j)&1)+((b>>j)&1) for j in range(i))
   w=a|b;v=(w>>i)&1
   z[hist][v]+=1
   t=q[w%(1<<i)];ce*=1-t if v else t
  yield prod(F(k,sum(c.values()))**k for c in z.values() for k in c.values())/ce
from itertools import product
def run():
 for n in [2,3,4]:
  tab={}
  for k in range(2,1<<n):
   for g in combinations(range((1<<n)-1),k-1):
    f=g+((1<<n)-1,)
    if any(x|y not in f for x,y in combinations(f,2)):continue
    key=trajectory(f,n)
    r=tuple(terms(f,n))
    if key in tab and prod(tab[key][1])!=prod(r):
     print(n,k,key,tab[key],(f,r));return
    tab[key]=f,r
  print(n,len(tab))
if __name__=='__main__':run()
