from trace import enumerate_traces
from fractions import Fraction as F
count=0
for g in enumerate_traces():
 for f in [g,g[1:]]:
  n=len(f); e=5*sum(x.bit_count() for x in f)-8*n
  s=len(set(f)&{1,2,4,8}) if 0 in f else 0
  a=sum(x&1 for x in f)
  assert e>=0
  if e==0:assert (n,s)==(5,2)
  else:assert 3*e>=n
  if s>2:assert 9*e>=8*n
  assert -4*e<=2*n*(1+2*(0 in f and 1 in f))-10*a<=e
  assert n*(2-s)<=3*e
  assert n**n<=5**n*2**e
  assert sum(2*x.bit_count()-(x&1) for x in f)*5>=13*n
  if not (0 in f and 1 in f):assert sum(2*x.bit_count()-(x&1) for x in f)>=3*n
  if 0 not in f: assert e>=2*n
  if s==4:assert (n,e)==(16,32)
  if s==3:assert n>=9 and e>=8
  count+=1
print('PASS',count)
