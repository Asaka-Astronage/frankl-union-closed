import sys,itertools,json
from collections import Counter
import calibrate_yz as z
out=[]; c=Counter()
for code in range(1,256):
 f=tuple(i for i in range(8) if code>>i&1)
 if z.support(f)!=7 or any(x|y not in f for x in f for y in f):continue
 c['families']+=1
 paths=set(z.paths(f)); freqs=[sum(bool(x&b) for x in f) for b in (1,2,4)]
 cap=z.physical(f,z.F('.3888'))
 c['cap']+=cap
 c['has_path']+=bool(paths)
 for v in range(1,8):
  for order in itertools.permutations(z.bits(7^v)):
   legal=(v,order) in paths
   a,b=z.exterior(f,v,order)
   sign='neg' if a.hi<0 else 'pos' if a.lo>0 else 'zero_or_uncertain'
   c['all']+=1;c['all_'+sign]+=1
   if legal:c['legal']+=1;c['legal_'+sign]+=1
   out.append([code,v,order,legal,cap,sign,str(a.lo),str(a.hi),freqs])
   if code==143 and (legal or (v,order)==(4,(1,2))):print(out[-1])
print(c)
json.dump(out,open('panels.json','w'))
json.dump(c,open('counts.json','w'))
def canonical(code):
 return min(sum(1<<sum(((x>>j)&1)<<perm[j] for j in range(3)) for x in range(8) if code>>x&1) for perm in itertools.permutations(range(3)))
both={a[0] for a in out if a[3]} & {a[0] for a in out if a[5]=='neg'}
print('both',sorted(both),'iso reps',sorted({canonical(c) for c in both}))
assert len(out)==900 and len(both)==12 and c['legal_neg']==0 and c['cap']==0
