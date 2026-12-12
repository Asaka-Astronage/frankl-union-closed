"""Finite stress tests only, floating nats with exhaustive labelled enumeration.
All high panels and labelled families. Calculations reused modulo permutations."""
import math
from collections import Counter,defaultdict
from itertools import permutations,product
from functools import lru_cache
log=math.log
def h(x):return -x*log(x)-(1-x)*log(1-x) if 0<x<1 else 0.
def ent(d):
 t=sum(d.values())
 return log(t)-sum(x*log(x) for x in d.values() if x)/t
def powers(mask):
 j=mask
 while True:
  yield j
  if not j:return
  j=(j-1)&mask
def bits(mask):
 while mask:
  j=mask&-mask;yield j;mask-=j
def families(n):
 for code in range(1,1<<(2**n)):
  f=tuple(i for i in range(2**n) if (code>>i)&1)
  if all((code>>(i|j))&1 for i in f for j in f if i<j):yield f
def OR(x,y):
 z=Counter()
 for i,a in x.items():
  for j,b in y.items():z[i|j]+=a*b
 return z
def count(i,j):return (i|j,i&j)
def run(n):
 full=2**n-1
 s=.610888;T=4.57795;B=T-1+s/8/(2*s-1);L=T*(2*s-1);a=1/16;A=h(a)/log(2)
 cuts=[(.536,.944),(.604,.056)]
 stats=Counter();shapes={};eps=0;worst=1;maxR=0;maxP=0;maxGain=0
 seen=set()
 renamings=[tuple(sum(1<<pr[j] for j in range(n) if (i>>j)&1) for i in range(2**n)) for pr in permutations(range(n))]
 for f in families(n):
  N=len(f)
  stats['families']+=1
  if N>1 and all(sum(bool(i&j) for i in f)<=N*(1-s) for j in bits(full)):stats['capped']+=1
  for V in powers(full):
   stats['panels']+=1
   if (f,V) in seen:continue
   for p in renamings:seen.add((tuple(sorted(p[i] for i in f)),p[V]))
   stats['representatives']+=1
   E=full^V
   X=Counter(i&V for i in f)
   G=OR(X,X);HV=ent(X);HE=log(N)-HV
   def phi(U):return sum(v*log(X[i]) for i,v in U.items())/sum(U.values())-HE
   @lru_cache(None)
   def proj(M):return Counter(i&M for i in f)
   def cond(j,M):return ent(proj(j|M))-ent(proj(M))
   # Chain increments with count D, averaged over predecessor subsets.
   R=0;gap=0
   for j in bits(V):
    W=V^j
    H=[[] for _ in range(V.bit_count())]
    for M in powers(W):
     k=M.bit_count();H[k].append(cond(j,M))
     P=proj(M);C=proj(M|j)
     J=defaultdict(Counter)
     for i in X:
      for y in X:J[count(i&M,y&M)][bool((i|y)&j)]+=X[i]*X[y]
     for (v,_),cnt in J.items():
      t0=sum(cnt.values());p0=cnt[False]/t0;q=C[v]/P[v]
      ce=(-p0*log(q) if p0>0 else 0)-((1-p0)*log(1-q) if p0<1 else 0)
      price=t0/N**2/V.bit_count()/math.comb(W.bit_count(),k)
      R+=price*(ce-h(p0));gap+=price*h(p0)
     for l in bits(W^M):
      assert cond(j,M)>=cond(j,M|l)-1e-12
      for v in P:assert C[v]==sum(proj(M|j|l)[v|b] for b in (0,l))
    H=[sum(r)/len(r) for r in H]
    if len(H)>=3:
     val=H[0]-2*H[1]+H[2]
     if abs(val)>1e-6:shapes.setdefault('positive' if val>0 else 'negative',(f,V,j,H,val))
   eps=max(eps,abs(R+gap+phi(G)-HV))
   assert R>=-1e-10
   maxR=max(maxR,R)
   # Joint ordinary return from the exact receipt using OR convolution
   rec=defaultdict(Counter)
   for x,y in product(f,repeat=2):rec[count(x&V,y&V),(x|y)&E][x&V]+=1
   K=Counter();U=Counter();UK=defaultdict(Counter)
   for (key,_),law in rec.items():
    z=OR(law,law);z=OR(z,z);size=sum(law.values())
    K[key]+=size
    for x,wt in z.items():
     UK[key][x]+=wt/size**3;U[x]+=wt/size**3
   tc=2*(sum(ent(proj(j)) for j in bits(V))-HV)+ent(K)
   single=0
   for j in bits(V):
    z=sum(bool(i&j) for i in f)/N
    tc-=2*h(z)-2*z*(1-z)*log(2);single+=2*z*(1-z)*h(a)
   held=A*tc-single+sum(K[k]*ent(v) for k,v in UK.items())/N**2
   for (v,d),law in UK.items():
    for j in bits(V):
     eps=max(eps,abs(sum(v0 for i,v0 in law.items() if not i&j)/K[v,d]-(0 if d&j else a if v&j else 1)))
   # Decompose the actual 4-return CE and count charge in one order.
   def joint(S,T):
    out=Counter()
    for (v,d),law in UK.items():
     for i,w in law.items():out[v&S,d&S,i&T]+=w
    return ent(out)
   S=0;pooled=0;read=0
   for j in bits(V):
    C=proj(S|j);P=proj(S)
    ce=sum(w*log(P[i&S]/C[i&(S|j)]) for i,w in U.items())/N**2
    y_d=joint(S,j)-joint(S,0)
    y_dv=joint(S,S|j)-joint(S,S)
    info=joint(S|j,j)-joint(S,j)-joint(S|j,S|j)+joint(S,S|j)
    assert min(ce-y_dv,info)>-1e-10
    pooled+=ce-y_dv+info
    m=proj(j)[0]/N;e=cond(j,S)
    O=2*m*(1-m)*log(2)-2*e+joint(S|j,0)-joint(S,0)
    read+=y_d-e-A*O
    S|=j
   eps=max(eps,abs(read+pooled+phi(U)+held))
   maxP=max(maxP,pooled)
   # observable common entropy, exact mask MI and mask rank
   cw=0
   for t,prob in cuts:
    W=Counter();HM=0;post=Counter()
    for M in powers(V):
     pr=t**M.bit_count()*(1-t)**(V^M).bit_count()
     cells=defaultdict(Counter)
     for i,w in X.items():cells[i&M][i]=w
     wm=Counter()
     for cell in cells.values():
      den=N*sum(cell.values())
      for i,v in OR(cell,cell).items():wm[i]+=v/den
     HM+=pr*ent(wm)
     for i,v in wm.items():
      W[i]+=v*pr;post[M,i]+=v*pr
    rank=0;early=0;fullinfo=0
    for j in bits(V):
     m=proj(j)[0]/N;y=(sum(v for i,v in W.items() if not i&j)-t*m)/(1-t)
     rank+=h(t*m+(1-t)*y)-t*h(m)-(1-t)*h(y)
     for S in powers(V^j):
      law=defaultdict(Counter)
      for (M,i),w in post.items():law[M&S,i&M&S][M&j,i&j]+=w
      val=0
      for cell in law.values():
       wt=sum(cell.values())
       val+=wt*(h(t)+h((cell[0,0]+cell[j,0])/wt)-ent(cell))
      early+=val/V.bit_count()/math.comb(V.bit_count()-1,S.bit_count())
      if S==V^j:fullinfo+=val
    assert ent(W)-HM>=early-1e-10 and fullinfo>=early-1e-10 and early>=rank-1e-10
    maxGain=max(maxGain,early-rank)
    cw+=prob*phi(W)
   ext=B*phi(G)+L*cw+phi(U)+held
   # Any reverse reading with legal site means and e <= .295, regardless of cap on V
   @lru_cache(None)
   def legal(mask):
    if not mask:return True
    return any(proj(j)[0]/N>=s and cond(j,V|(mask^j))<=.295+1e-12 and legal(mask^j) for j in bits(mask))
   if legal(E) and E:
    stats['exterior_cases']+=1;worst=min(worst,ext)
    assert ext>=-1e-10,(f,V,ext)
 assert stats['families']=={3:121,4:4959}[n] and not stats['capped'] and eps<1e-10
 print(n,stats,'max residual',eps,'max total R',maxR,'max total P4',maxP,'max early rank gain',maxGain,'least local-eligible X',worst,'shapes',shapes)
if __name__=='__main__':
 run(3);run(4)
