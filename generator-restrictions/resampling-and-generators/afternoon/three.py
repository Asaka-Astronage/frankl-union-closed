"""Three mixed certificates. The load is computed on the restored masks."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from six import get,Counter,prod
from math import lcm
certs={
 '2004008008':([],[([3,15,37],37,1),([26],26,1)]),
 '10100024000008':([(0,1),(0,2),(1,3),(1,4)],[([44,52],44,3)]),
 '12400040000008':([(0,5),(3,4)],[([3,49],49,1),([3,30,46,52],30,2)])}
def verify(code):
 S,H=get(int(code,16));X=frozenset.union(*S)
 q={x:sum(x not in row for row in H) for x in X}
 l=len(H)
 def low(t):return min([l]+[q[x] for x in t])
 pairs,images=certs[code]
 load=Counter();data=[]
 for i,j in pairs:
    a,b=S[i],S[j]
    assert i!=j and a&b
    e=2*l-low(a-b)-low(b-a)
    data.append((l**(2*l)<<e,low(a&b)**(2*l),l))
    load.update(a);load.update(b)
 for T,x,k in images:
    T=frozenset(T)
    assert T<=X and x in T
    R=[t for t in H if x in t<=T]
    b=len(R)
    assert b>0 and k>0
    u=l**(l*b);v=q[x]**(l*b);last=b**b
    for c in sorted(set(q.values())):
        pts={y for y in q if q[y]<=c}
        current=prod(t**t for t in Counter(a&pts for a in R).values())
        u*=last**(l-c);v*=current**(l-c)
        last=current
    assert last==1
    data.append((u**k,v**k,b*l))
    for _ in range(k):load.update(T)
 d=max(load.values())
 L=lcm(*(r for _,_,r in data))
 left=prod(u**(L//r) for u,v,r in data)
 right=l**(d*L)*prod(v**(L//r) for u,v,r in data)
 assert left>=right
 return d,L
if __name__=='__main__':
 for a in certs:print(a,verify(a))
