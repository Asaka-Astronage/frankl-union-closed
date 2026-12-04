from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
# 独立計数：単点被覆の Shearer 量 W=Σ_S r(S)/Π_i τ_i(S) が直積で掛け算になるなら、べきで破れるかの見積もり
from fractions import Fraction as Fr
from collections import defaultdict
import families as fk
def W(A_list,B_list,n):
    reps=defaultdict(list)
    for a in A_list:
        for b in B_list: reps[a|b].append((a,b))
    tot=Fr(0)
    for S,pr in reps.items():
        beta=1
        for i in range(n):
            if S>>i&1:
                types={((a>>i)&1,(b>>i)&1) for a,b in pr}; beta*=len(types)
        tot+=Fr(len(pr),beta)
    return tot,len(reps)
G,n=fk.pentagon(); G=list(G); x=0
G0=[a for a in G if not a>>x&1]; G1=[b for b in G if b>>x&1]
W1,D1=W(G0,G1,n); Wf,Df=W(G,G,n)
print('pentagon: g=',len(G0),'W_mixed=',W1,float(W1),'D=',D1,' W_full=',Wf,float(Wf),'D_full=',Df,'|F|=',len(G))
for m in range(1,6):
    g=len(G0)*len(G)**(m-1); Wm=W1*Wf**(m-1)
    print(m,'g=',g,'W(product)=',float(Wm),'pass' if Wm>g-1 else 'FAIL')
