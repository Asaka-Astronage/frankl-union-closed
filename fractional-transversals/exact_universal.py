# 全称版 (H*) の反例 mask 65108（台4）の厳密検査
from fractions import Fraction as Fr
from itertools import combinations
n=4; fam=65108; mem=[s for s in range(16) if fam>>s&1]; assert 0 not in mem
assert all((a|b) in mem for a in mem for b in mem), 'not union-closed'
allm=mem+[0]; M=len(allm); ne=mem
p=[Fr(sum(1 for s in allm if s>>i&1),M) for i in range(n)]
print('members',[bin(s)[2:].zfill(4)[::-1] for s in mem],'M',M,'p',p)
pi=[Fr(1,3)]*3+[Fr(0)]
# 上界 τ*≤3: w=3π。下界 τ*≥3: 双対の分数マッチング y(A)≥0, 各点で Σ_{A∋x} y ≤1, Σy=3 を探す
assert all(sum(pi[i] for i in range(n) if s>>i&1)>=Fr(1,3) for s in ne)
from scipy.optimize import linprog
import numpy as np
A=np.array([[ (s>>i&1) for s in ne] for i in range(n)],float)
r=linprog(-np.ones(len(ne)),A_ub=A,b_ub=np.ones(n),bounds=(0,None),method='highs')
y=[Fr(v).limit_denominator(12) for v in r.x]
assert all(sum(y[j] for j,s in enumerate(ne) if s>>i&1)<=1 for i in range(n)) and all(v>=0 for v in y)
print('dual value',sum(y))
assert sum(y)==3
val=sum(pi[i]*p[i] for i in range(n)); print('Σπp =',val, val<Fr(1,2))
