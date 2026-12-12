from run import families,trajectory
from itertools import product
from math import prod
from fractions import Fraction
from collections import Counter,defaultdict
import sys,json
def measure(f,n):
 rows=[tuple(x>>i&1 for i in range(n)) for x in f]
 pairs=Counter(tuple(x+y for x,y in zip(a,b)) for a,b in product(rows,repeat=2))
 energy=sum(t*t for t in pairs.values())
 ratio=Fraction(1);cross=[];sizes=[];norm=Fraction(0)
 for i in range(n):
  D=defaultdict(lambda:[0,0])
  for row,t in pairs.items():D[row[:i]][int(row[i]>0)]+=t
  sizes.append(tuple(sorted(a+b for a,b in D.values())))
  cross.append(sum(a*b for a,b in D.values()))
  for a,b in D.values():
   ratio*=Fraction(a**a*b**b,(a+b)**(a+b))
   norm+=Fraction(a*b,a+b)
 return ratio,{'T':0,'energy':energy,'cross':sum(cross),'joint':(energy,sum(cross)),'vector':tuple(cross),'sizes':tuple(sizes),'normalized':norm}
def evaluate(n,k):
 groups=defaultdict(list)
 for f in families(((1<<n)-1,),k):groups[trajectory(f,n)].append(f)
 out=defaultdict(Counter)
 for g in groups.values():
  if len(g)<2:continue
  partition=defaultdict(lambda:defaultdict(Counter))
  for f in g:
   r,keys=measure(f,n)
   for tag,x in keys.items():partition[tag][x][r]+=1
  for tag,parts in partition.items():
   for c in parts.values():
    m=sum(c.values());out[tag]['all']+=m*(m-1)//2;out[tag]['bad']+=(m*m-sum(t*t for t in c.values()))//2
 return dict(n=n,maxrows=k,total=sum(map(len,groups.values())),groups=len(groups),scores=out)
if __name__=='__main__':
 for n,k in [(4,16),(5,7),(5,9),(6,7)]:
  print(json.dumps(evaluate(n,k)),flush=True)
