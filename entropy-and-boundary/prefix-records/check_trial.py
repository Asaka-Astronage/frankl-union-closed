from common import *
from total import terms
from itertools import permutations
def reverse(f,n):
 return tuple(int(format(x,'0%db'%n)[::-1],2) for x in f)
def audit(f,h,n):
 assert len(f)==len(h) and all(a|b in s for s in (f,h) for a,b in product(s,repeat=2))
 assert trajectory(f,n)==trajectory(h,n)
 r,x=measure(f,n);s,y=measure(h,n)
 assert r!=s and r/s==prod(terms(f,n))/prod(terms(h,n))
 iso=any({sum(1<<p[i] for i in range(n) if a>>i&1) for a in f}==set(h) for p in permutations(range(n)))
 return r/s,x,y,iso
a=[15,13,11,10,7,2];b=[15,14,11,9,7,2]
for n,f,h,value in [(4,a,b,Fraction(729,256)),(4,a+[0],b+[0],Fraction(9765625,2985984)),(5,[31,30,23,19,15,1],[31,27,23,22,15,1],Fraction(4096,729))]:
 ratio,x,y,iso=audit(reverse(f,n),reverse(h,n),n)
 assert ratio==value and not iso
 print('verified',n,f,h,ratio,'E',x['energy'],y['energy'],'D',x['cross'],y['cross'])
for key,(f,h,z) in json.load(open('next.json'))['examples'].items():
 ratio,x,y,iso=audit(f,h,5)
 assert ratio==Fraction(z) and x[key]==y[key]
 print(key,'verified','isomorphic',iso)
counts=[json.loads(l) for l in open('counts.jsonl')]
assert len(counts)==4 and [r['total'] for r in counts]==[4542,47369,191754,762928]
assert [r['scores']['energy']['bad'] for r in counts[:2]]==[7,115]
assert counts[0]['scores']['cross']['bad']==4
