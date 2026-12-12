from total import trajectory,terms
from collections import Counter,defaultdict
from fractions import Fraction
from math import prod
import sys,json
def families(f,limit):
 yield f
 if len(f)<limit:
  for x in range(f[-1]):
   if all(x|y in f for y in f):
    yield from families(f+(x,),limit)
def pair(f,n):
 return tuple(sum(bool(v>>i&1) and bool(v>>j&1) for v in f) for i in range(n) for j in range(i))
def features(f,n):
 z=[defaultdict(lambda:[0,0]) for _ in range(n)]
 for a in f:
  for b in f:
   h=0
   for i in range(n):
    t=(a>>i&1)+(b>>i&1)
    z[i][h][int(t!=0)]+=1
    h=3*h+t
 sizes=tuple(tuple(sorted(x+y for x,y in d.values())) for d in z)
 splits=tuple(tuple(sorted(t for x,y in d.values() for t in (x,y) if t)) for d in z)
 def factor(v):return prod(x**x for l in v for x in l)
 return sizes,splits,Fraction(len(f)**(len(f)**2)*factor(splits),factor(sizes))
def run(n,limit):
 groups=defaultdict(list)
 for f in families(((1<<n)-1,),limit):groups[trajectory(f,n)].append(f)
 print(n,limit,'total',sum(map(len,groups.values())),'groups',len(groups),flush=True)
 counts=defaultdict(Counter); examples={};tested=0
 for g in groups.values():
  if len(g)<2:continue
  sets=defaultdict(lambda:defaultdict(list))
  for f in g:
   a,b,r=features(f,n);p=pair(f,n)
   if tested<40:assert r==prod(terms(f,n))
   tested+=1
   for tag,key in [('base',0),('pair',p),('size',a),('both',(a,p)),('split',(a,b))]:
    sets[tag][key].append((f,r))
  for tag,sub in sets.items():
   for rows in sub.values():
    if len(rows)<2:continue
    c=Counter(r for f,r in rows);m=len(rows)
    v=counts[tag];v['group']+=1;v['pairs']+=m*(m-1)//2
    if len(c)>1:
     v['badgroup']+=1;v['badrows']+=m;v['badpairs']+=(m*m-sum(t*t for t in c.values()))//2
     if tag not in examples:
      f,r=rows[0];h,s=next((x,y) for x,y in rows if y!=r)
      assert prod(terms(f,n))==r and prod(terms(h,n))==s
      examples[tag]=[f,h,str(r/s)]
 print(json.dumps(dict(counts)),flush=True)
 print(json.dumps(examples),flush=True)
 assert counts['split']['badpairs']==0
if __name__=='__main__':run(*map(int,sys.argv[1:]))
