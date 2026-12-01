# Independent check of 8-point witness (Claude, without reading witness8.py)
from fractions import Fraction
from itertools import combinations
n=8
def m(s): 
    r=0
    for c in s: r|=1<<(int(c)-1)
    return r
def closure(gens):
    G=[m(g) for g in gens]; fam=set()
    for k in range(1,len(G)+1):
        for c in combinations(G,k):
            u=0
            for x in c: u|=x
            fam.add(u)
    return fam
F1=closure(["3","4","5","24","15","123","6","7","8"])
F2=closure(["4","5","24","15","123","6","7","8"])
F3=closure(["123","6","7","8"]); F4=closure(["123"])
print(len(F1),len(F2),len(F3),len(F4), F2<=F1, F3<=F2, F4<=F3)
w=[0]*(1<<n)
for S,c in [(F1,1),(F2,1),(F3,4),(F4,8)]:
    for a in S: w[a]+=c
assert w[0]==0
W=sum(w); cols=[sum(w[a] for a in range(1<<n) if a>>i&1) for i in range(n)]
print("W",W,"cols",cols)
bad=sum(1 for a in range(1<<n) for b in range(a,1<<n) if w[a|b]<min(w[a],w[b]))
print("violations of w(a|b)>=min",bad)
print("delta",Fraction(max(cols),W))
