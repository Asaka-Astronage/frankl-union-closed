from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import families as fk
from collections import defaultdict
pc=lambda v: bin(v).count('1')
def H(G,x,far):
    S=set(G); G0=[A for A in G if not A>>x&1]; G1=[A for A in G if A>>x&1]
    layers=defaultdict(lambda: defaultdict(int)); out=0
    for a in G0:
        for b in G1:
            d=pc(a^b)
            if (d>=4)!=far: continue
            layers[pc(a|b)][a|b]+=1
    outs=set(z for L in layers.values() for z in L)
    tot=0
    for L in layers.values():
        M=sum(L.values()); E=sum(v*v for v in L.values()); tot+=-(-M*M//E)
    return len(G0),len(G1),tot,len(outs-S)
for name,G,n in list(fk.hard_instances())+[('P1+P2',[0,3,7,11,15,16,20,24,28],5),('UC3',[0,1,14],4)]:
    print(name,'G0,G1,H_far,外=',H(G,0,True),' H_near=',H(G,0,False)[2])
