# 主任の独立検算（Codex のコードは読まない）: (H*) 存在版の台8反例
from fractions import Fraction as Fr
import itertools, numpy as np
from scipy.optimize import linprog
P=['a','b','c','p','d1','d2','e1','e2']; ix={x:i for i,x in enumerate(P)}
def S(*xs): return sum(1<<ix[x] for x in xs)
D1=S('d1','d2'); D2=S('e1','e2'); abc=S('a','b','c')
def ok(A):
    if not A&abc: return False
    if A&S('b') and not (A&S('p') or (A&(D1|D2))==D1|D2): return False
    if A&S('c') and not ((A&D1)==D1 or (A&D2)==D2): return False
    return True
ne=[A for A in range(1,256) if ok(A)]; F=ne+[0]; M=len(F); Fs=set(F)
assert all((x|y) in Fs for x in F for y in F)
d=[sum(1 for A in F if A>>i&1) for i in range(8)]
print('M',M,'deg',dict(zip(P,d)))
y={S('a'):Fr(1),S('b','p'):Fr(2,3),S('b')|D1|D2:Fr(1,3),S('c')|D1:Fr(1,2),S('c')|D2:Fr(1,2)}
assert all(A in Fs for A in y)
load=[sum(v for A,v in y.items() if A>>i&1) for i in range(8)]
print('dual loads',dict(zip(P,load)),'dual value',sum(y.values()))
assert max(load)<=1 and sum(y.values())==3
w=[1 if x in 'abc' else 0 for x in P]; assert all(sum(w[i] for i in range(8) if A>>i&1)>=1 for A in ne)
# 一意性: 双対荷重<1の点は w=0、y>0 の成員で等号 → w_a=w_b=w_c=1
assert [load[i]<1 for i in range(8)]==[False,False,False,True,True,True,True,True]
e=Fr(d[0]+d[1]+d[2],3*M); print('e =',e, e<Fr(1,2))
# 数値の交差検査: Π* 上の最大
p=np.array(d)/M; A=np.array([[-(s>>i&1) for i in range(8)] for s in ne],float)
r=linprog(-p,A_ub=A,b_ub=-np.ones(len(ne))/3*(1-1e-12),A_eq=np.ones((1,8)),b_eq=[1],bounds=(0,None),method='highs')
print('LP max over Pi*',-r.fun, float(e))
r2=linprog(np.ones(8),A_ub=A,b_ub=-np.ones(len(ne)),bounds=(0,None),method='highs'); print('tau* LP',r2.fun)
