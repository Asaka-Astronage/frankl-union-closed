# Independent check (written separately from the author's checkers) of the claimed 44-point counterexample to P3.
from pathlib import Path
from sys import argv

import numpy as np
a=np.array(sorted(int(x) for x in Path(argv[1]).read_text().splitlines()),dtype=np.uint64); m=len(a); N=44
assert m == 26586 and len(set(a.tolist())) == m and int(a[-1]) == (1 << N) - 1
# 1) union-closed: every pairwise union is a member
for i in range(m):
    u=a[i]|a
    assert np.isin(u,a,assume_unique=False).all(), "not union-closed"
# 2) height = longest chain of proper sub-members
pc=np.array([bin(int(x)).count('1') for x in a]); order=np.argsort(pc,kind='stable'); a=a[order]; pc=pc[order]
h=np.zeros(m,dtype=np.int64)
for i in range(m):
    sub=((a[:i]&a[i])==a[:i])
    if sub.any(): h[i]=h[:i][sub].max()+1
H=int(h.max()); bits=np.array([[(int(x)>>j)&1 for j in range(N)] for x in a],dtype=np.int64)
alive=np.ones(N,dtype=bool); first_dead=None
for k in range(H+1):
    sel=h>=k; sz=int(sel.sum())
    if sz<2: break
    fr=bits[sel].sum(axis=0); pop=2*fr>=sz
    alive&=pop
    if k in (0,1,14,15) or (first_dead is None and not alive.any()):
        print(f"段{k}: 成員 {sz}, 人気者 {int(pop.sum())} 人, 最初から残っている候補 {int(alive.sum())} 人")
    if first_dead is None and not alive.any(): first_dead=k
print("成員",m,"台",N,"深さ",H,"| 和で閉じている: はい | 候補が尽きた段:",first_dead)
assert H == 33 and first_dead == 15
