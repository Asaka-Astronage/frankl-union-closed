import sys, random, itertools, math

from fractions import Fraction as Fr
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import families as fk
random.seed(1)
def closure(gens):
    F=set(gens); ch=True
    while ch:
        ch=False
        for a in list(F):
            for b in list(F):
                if a|b not in F: F.add(a|b); ch=True
    return F
def shadow(G,n):
    W={}
    for A in G:
        for i in range(n):
            if not A>>i&1 and (A|1<<i) not in G: W.setdefault(A|1<<i,[]).append(i)
    return W
# F2 checks (pure python)
def sgn(x,i): return -1 if bin(x&((1<<i)-1)).count('1')&1 else 1
def apply(idxset,vec,n):
    out={x:0.0 for x in idxset}
    for x,v in vec.items():
        for i in range(n):
            y=x^(1<<i)
            if y in idxset: out[y]+=sgn(x,i)*v
    return out
for n in range(2,9):
    N=1<<n
    # anticommutation on basis
    for x in random.sample(range(N),min(N,16)):
        for i in range(n):
            for j in range(i):
                # D_i D_j e_x vs D_j D_i e_x
                assert sgn(x,j)*sgn(x^(1<<j),i)== -sgn(x,i)*sgn(x^(1<<i),j)
            assert sgn(x,i)==sgn(x^(1<<i),i)
    worst=0; mx=0; cnt=0
    for trial in range(200 if n<8 else 40):
        G=closure([random.randrange(1,N) for _ in range(random.randint(1,2*n))])
        if random.random()<.3: G.add(0)
        W=shadow(G,n)
        assert all(len(v)==1 for v in W.values())
        for U,(l,) in W.items():
            assert U>>l&1
            for k in range(n):
                V=U^(1<<k)
                if V in W: assert W[V][0]==l and k!=l
        if not W: continue
        idx=set(W); v={x:random.gauss(0,1) for x in idx}
        lam=0
        for it in range(300):   # power iteration on S_W^2
            w=apply(idx,apply(idx,v,n),n); nr=math.sqrt(sum(t*t for t in w.values()))
            if nr<1e-12: lam=0; break
            lam=math.sqrt(nr/math.sqrt(sum(t*t for t in v.values()))); v={x:t/nr for x,t in w.items()}
        worst=max(worst,lam/math.sqrt(n-1)); mx=max(mx,len(W)/(N/2)); cnt+=1
    print('F2 n',n,'families',cnt,'max ||S_W||/sqrt(n-1)',round(worst,6),'max |W|/2^(n-1)',mx)
# F1 identities
def walsh(G,n):
    D=1<<n; S=set(G); a=[1 if x in S else -1 for x in range(D)]; h=1
    while h<D:
        for i in range(0,D,2*h):
            for j in range(i,i+h):
                u,v=a[j],a[j+h]; a[j],a[j+h]=u+v,u-v
        h*=2
    return [Fr(c,D) for c in a]
def F1(G,n):
    G=set(G); D=1<<n; c=walsh(G,n); m=c[0]
    a=[c[1<<i] for i in range(n)]
    T3=sum((bin(S).count('1')-2)*c[S]**2 for S in range(D) if bin(S).count('1')>=3)
    L=T3+sum(abs(x)*(1-abs(x)) for x in a)
    B=sum(1 for A in G for i in range(n) if not A>>i&1 and (A|1<<i) not in G)
    W=shadow(G,n)
    # a_i formula
    for i in range(n):
        q=Fr(sum(1 for A in G if A>>i&1),len(G)); assert a[i]==2*len(G)*(1-2*q)/D
    chk=L-2*m*m+2-Fr(4*B,D)
    assert chk==sum(abs(x)-x for x in a)
    return m,L,L-2*m*m,chk,B,len(W)
for name,G,n in fk.hard_instances():
    print(name,[str(x) for x in F1(G,n)])
for n in range(1,7):
    for t in range(200):
        G=set(random.sample(range(1<<n),random.randint(1,1<<n))); F1(G,n)
print('F1 identity ok on random (non-closed) families')
