"""Every labelled nonempty union-closed family and panel up to four bits.
Integer laws with common denominators. Directed log sums and interleaved accounting."""
from params import *
from itertools import permutations,product
from math import lcm
from collections import Counter,defaultdict
def powers(mask):
 i=mask
 while True:
  yield i
  if not i:break
  i=(i-1)&mask
def bits(mask):
 while mask:
  j=mask&-mask;yield j;mask-=j
def families(n):
 for code in range(1,1<<(2**n)):
  f=tuple(i for i in range(2**n) if (code>>i)&1)
  if all((code>>(i|j))&1 for i in f for j in f if i<j):yield f
def OR(x,y):
 z=Counter()
 for i,v in x.items():
  for j,w in y.items():z[i|j]+=v*w
 return z
@lru_cache(None)
def log(n):return I(n).log()
def ent(x):
 n=sum(x.values())
 return log(n)-sum(v*log(v) for v in x.values() if v)/n
def run(n):
 full=2**n-1
 seen=set();stats=Counter();residual=0
 renamings=[tuple(sum(1<<pr[j] for j in range(n) if i&(1<<j)) for i in range(2**n)) for pr in permutations(range(n))]
 for f in families(n):
  N=len(f);stats['families']+=1
  if N>1 and all(100000*sum(1 for i in f if i&j)<=38890*N for j in bits(full)):stats['capped']+=1
  for V in powers(full):
   stats['labelled panels']+=1
   if (f,V) in seen:continue
   for pm in renamings:seen.add((tuple(sorted(pm[i] for i in f)),pm[V]))
   stats['representatives']+=1
   E=full^V
   @lru_cache(None)
   def proj(M):return Counter(i&M for i in f)
   X=proj(V);G=OR(X,X);HV=ent(X);HE=log(N)-HV
   def C(Y):return sum(v*log(X[i]) for i,v in Y.items())/sum(Y.values())
   def step(Y,S,j):
    return sum(w*(log(proj(S)[i&S])-log(proj(S|j)[i&(S|j)])) for i,w in Y.items())/sum(Y.values())
   rec=defaultdict(Counter)
   for x,y in product(f,repeat=2):rec[(x|y)&V,(x&y)&V,(x|y)&E][x&V]+=1
   den=lcm(*(sum(cell.values())**2 for cell in rec.values()))
   K=Counter();U=Counter();UK=defaultdict(Counter)
   for (i,j,_),cell in rec.items():
    k=sum(cell.values());K[i,j]+=k
    z=OR(OR(cell,cell),cell)
    for y,v in z.items():
     w=v*(den//(k*k));U[y]+=w;UK[i,j][y]+=w
   assert sum(U.values())==N*N*den
   tc=2*(sum(ent(proj(j)) for j in bits(V))-HV)+ent(K)
   sing=I(0)
   for j in bits(V):
    Y=Counter()
    for (v,d),law in UK.items():
     Y[v&j,d&j]+=K[v,d]
     omit=sum(t for i,t in law.items() if not i&j)
     assert 8*omit==(0 if d&j else 1 if v&j else 8)*den*K[v,d]
    tc-=ent(Y)
    sing+=I(Y[j,0])*h(a)/(N*N)
   held=A*tc-sing+sum(K[k]*ent(law) for k,law in UK.items())/(N*N)
   @lru_cache(None)
   def joint(S,T):
    out=Counter()
    for (v,d),law in UK.items():
     for i,w in law.items():out[v&S,d&S,i&T]+=w
    return ent(out)
   S=0;pooled=I(0);base=I(0)
   for j in bits(V):
    ce=step(U,S,j)
    yd=joint(S,j)-joint(S,0)
    ydv=joint(S,S|j)-joint(S,S)
    info=joint(S|j,j)-joint(S,j)-joint(S|j,S|j)+joint(S,S|j)
    m=I(proj(j)[0])/N;e=ent(proj(S|j))-ent(proj(S))
    O=2*m*(1-m)*log(2)-2*e+joint(S|j,0)-joint(S,0)
    assert min((ce-ydv).l,info.l,O.l)>D('-1e-40')
    pooled+=yd-e-A*O+(ce-ydv)+info
    base+=step(G,S,j)-e
    S|=j
   @lru_cache(None)
   def common(tnumer,tden):
    W=Counter()
    for M in powers(V):
     cells=defaultdict(Counter)
     for i,w in X.items():cells[i&M][i]+=w
     scale=lcm(*range(1,N+1))
     weight=tnumer**M.bit_count()*(tden-tnumer)**(V^M).bit_count()
     for cell in cells.values():
      for i,v in OR(cell,cell).items():W[i]+=weight*(scale//sum(cell.values()))*v
    assert sum(W.values())==N*scale*tden**V.bit_count()
    S=0;ce=I(0)
    for j in bits(V):ce+=step(W,S,j);S|=j
    return ce-HV,C(W)-HE
   assert theta.l==D('.523') and a.l==D('.125')
   for t in [(523,1000),(523001,1000000)]:
    c,cw=common(*t)
    ext=B*(C(G)-HE)+L*cw+C(U)-HE+held
    diff=base*B+c*L+pooled+ext
    for check in [diff,pooled+C(U)-HE+held,base+C(G)-HE,c+cw]:
     assert check.l<=0<=check.u
     residual=max(residual,check.absmax())
 assert residual<D('1e-14') and stats['families']=={3:121,4:4959}[n] and not stats['capped']
 print(n,stats,'max absolute enclosure',residual,flush=True)
if __name__=='__main__':run(3);run(4)
