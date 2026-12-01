# Claude's independent check of the layered construction (written without reading verify_phi.py).
# Usage: python3 check_phi.py L
import sys, itertools
from fractions import Fraction as Fr
L=int(sys.argv[1])
D={1:0}; m={}
for j in range(2,L+1):
    for i in range(1,j): m[(i,j)]=D[i]+j-i
    D[j]=sum(m[(i,j)] for i in range(1,j))
# coordinates
coords=[('t',i) for i in range(1,L+1)]
for (i,k) in sorted(m):
    for x in range(m[(i,k)]): coords.append(('b',i,k,x))
idx={c:n for n,c in enumerate(coords)}
def block_bits(i,k): return [idx[('b',i,k,x)] for x in range(m[(i,k)])]
sets={}  # mask -> layer
for r in range(1,L+1):
    for I in itertools.combinations(range(1,L+1),r):
        Iset=set(I); base=0; free=[]
        for i in I: base|=1<<idx[('t',i)]
        for (i,k) in m:
            if i in Iset:
                for b in block_bits(i,k): base|=1<<b
            elif k in Iset: free+=block_bits(i,k)
        for sub in range(1<<len(free)):
            s=base
            for n,b in enumerate(free):
                if sub>>n&1: s|=1<<b
            assert s not in sets
            sets[s]=max(I)
N={j:sum(1 for v in sets.values() if v==j) for j in range(1,L+1)}
w={s:Fr(1,L*N[j]) for s,j in sets.items()}
masks=list(sets)
bad=0
for a_ in range(len(masks)):
    A=masks[a_]; wa=w[A]
    for B in masks[a_:]:
        U=A|B
        if U not in w or w[U]<min(wa,w[B]): bad+=1
W=sum(w.values())
freq=[sum(wv for s,wv in w.items() if s>>c&1)/W for c in range(len(coords))]
delta=max(freq)
print("L",L,"coords",len(coords),"N",[N[j] for j in range(1,L+1)],"support",len(sets),"bad_pairs",bad,
      "W",W,"delta",delta,"<=3/L",delta<=Fr(3,L),"R",max(w.values())/min(w.values()),"2^(2^L)",2**(2**L))
