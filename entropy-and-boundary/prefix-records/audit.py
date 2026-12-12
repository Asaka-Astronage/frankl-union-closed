from run import *
from itertools import combinations,permutations
for n,fn in [(5,'five.log'),(6,'six.log')]:
 head,c,ex=open(fn).read().splitlines()
 print(head)
 c=json.loads(c);ex=json.loads(ex)
 for tag in ('base','size','pair','both','split'):
  v=c.get(tag,{})
  print(tag,v.get('pairs',0),v.get('badpairs',0),v.get('pairs',0)-v.get('badpairs',0))
 for tag,(f,g,ratio) in ex.items():
  assert trajectory(f,n)==trajectory(g,n)
  assert all(x|y in a for a in (f,g) for x,y in combinations(a,2))
  if tag in ('size','both'):assert features(f,n)[0]==features(g,n)[0]
  if tag in ('pair','both'):assert pair(f,n)==pair(g,n)
  assert prod(terms(f,n))/prod(terms(g,n))==Fraction(ratio)!=1
  iso=any({sum(1<<p[i] for i in range(n) if x>>i&1) for x in f}==set(g) for p in permutations(range(n)))
  print(tag,'isomorphic',iso)
