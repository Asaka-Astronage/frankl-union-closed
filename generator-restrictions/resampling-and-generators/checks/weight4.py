"""Reconstruct the 27-row example in the user's earlier weighted_p2 report.
Bit 6 is x, 0..2 are B, 3..5 are C. Only the change of weight is tested here."""
from fractions import Fraction as Q
from itertools import product

def require(truth):
    if not truth: raise ArithmeticError("contradiction")

x=64
B,C=7,56
L={0,B}
H={0}
gens=[B,8,16,32]+[(1<<i)|(C^(8<<i)) for i in range(3)]
for g in gens:
    H|={u|g for u in H}
F=L|{x|u for u in H}
require(len(F)==27)
require(all(u|v in F for u,v in product(F,repeat=2)))
deg=[sum(bool(u&(1<<i)) for u in F) for i in range(7)]
require(deg==[13]*3+[16]*3+[25])
print('N',len(F),'degrees',deg,'closure tested',len(F)**2)
for w in [Q(3),Q(7,2),Q(4)]:
    hits=[sum((1 if u&x else w) for u in F if u&(1<<i)) for i in range(6)]
    require(hits==[12+w]*3+[16]*3)
    freq=max(hits)/(2*w+25)
    print('weight',w,'highest weighted incidence',freq)
    if w==4: require(freq==Q(16,33))
loss=min(Q(sum(not(u&(x|(1<<i))) for u in F),len(F))+Q(abs(deg[-1]-deg[i]),2*len(F)) for i in range(6))
require(loss==Q(13,54))
print('original loss',loss,'< 1/4')
