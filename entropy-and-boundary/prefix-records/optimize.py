"""Learn an integer summary at fixed precision from mixed cell sizes."""
from common import *
from itertools import combinations
from pathlib import Path
import hashlib
def summaries(f,n):
 r,d=measure(f,n)
 M=Fraction(0); L=Fraction(0)
 for i in range(n):
  cells=defaultdict(lambda:[0,0])
  for x,y in product(f,repeat=2):
   cells[tuple((x>>j&1)+(y>>j&1) for j in range(i))][(x|y)>>i&1]+=1
  for a,b in cells.values():
   z=Fraction(a*b,a+b);u=Fraction((a-b)**2,(a+b)**2)
   M+=z*u;L+=z*u*u
 v=d['normalized']
 return r,[d['energy'],d['cross'],v]+[round(64*y) for y in (v,M,L,v+M/4,v+M/2,v+M/4+L/8)]
names=['E','D','Dprime','round64_Dprime','round64_M','round64_L','round64_Dprime_M4','round64_Dprime_M2','round64_Dprime_M4_L8']
def test(k):
 g=defaultdict(list)
 for f in families((31,),k):
  if len(f)==k:g[trajectory(f,5)].append(f)
 scores=[[0,0] for _ in names]
 for rows in g.values():
  if len(rows)<2:continue
  for (r,x),(s,y) in combinations([summaries(f,5) for f in rows],2):
   for j,(a,b) in enumerate(zip(x,y)):
    scores[j][0]+=int(a==b and r!=s)
    scores[j][1]+=int(a!=b and r==s)
 return {'rows':k,'families':sum(map(len,g.values())),'errors':dict(zip(names,scores))}
if __name__=='__main__':
 p=Path('selected.json')
 if sys.argv[1]=='fit':
  train=test(10)
  eligible=names[3:]
  picked=min(eligible,key=lambda name:sum(train['errors'][name]))
  p.write_text(json.dumps(dict(train=train,selected=picked,hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())))
  print(p.read_text())
 elif sys.argv[1]=='test':
  v=json.loads(p.read_text());assert v['hash']==hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
  res=test(11)
  print(json.dumps(dict(test=res,selected=v['selected'],errors=res['errors'][v['selected']])))
