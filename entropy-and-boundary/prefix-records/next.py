"""Second cycle. Keep the row-10 slice disjoint from the first experiment."""
from common import *
from itertools import combinations
from pathlib import Path
def next_round():
 groups=defaultdict(list)
 for f in families((31,),10):
  if len(f)==10: groups[trajectory(f,5)].append(f)
 totals=defaultdict(Counter);examples={}
 for g in groups.values():
  if len(g)<2:continue
  for (f,(r,d)),(h,(s,e)) in combinations([(f,measure(f,5)) for f in g],2):
   for k,x in d.items():
    if x==e[k]:
     totals[k]['all']+=1;totals[k]['bad']+=int(r!=s)
     if r!=s and k not in examples:examples[k]=[f,h,str(r/s)]
 print(json.dumps(dict(n=5,rows=10,total=sum(map(len,groups.values())),scores=totals,examples=examples)))
if __name__=='__main__':next_round()
