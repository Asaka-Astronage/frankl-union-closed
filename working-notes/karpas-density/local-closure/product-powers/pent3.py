from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
# 独立計数の独立検算：五角形16 の3乗（n=15）で、size 層の H_x が全ての距離条件で |G_0| に届かないか（点は対称なので x=0 の因子内の各点を見る）
import numpy as np
import families as fk
G,n=fk.pentagon()
G=sorted(G); P=[a|(b<<n)|(c<<2*n) for a in G for b in G for c in G]; N=3*n
P=np.array(P,dtype=np.int64)
pc=np.vectorize(lambda v: bin(int(v)).count('1'))
best=None
for x in range(n):
    G0=P[(P>>x)&1==0]; G1=P[(P>>x)&1==1]
    U=(G0[:,None]|G1[None,:]).ravel(); D=pc_fast=None
    X=(G0[:,None]^G1[None,:]).ravel()
    def popc(a):
        a=a.copy(); c=np.zeros_like(a)
        while a.any(): c+=a&1; a>>=1
        return c
    du=popc(X); su=popc(U)
    res=[]
    conds=[('all',np.ones_like(du,bool))]+[(f'>={t}',du>=t) for t in range(1,N+1)]+[(f'<={t}',du<=t) for t in range(1,N+1)]
    for name,m in conds:
        if not m.any(): continue
        u=U[m]; s=su[m]; H=0
        for k in np.unique(s):
            _,cnt=np.unique(u[s==k],return_counts=True); M=int(cnt.sum()); E=int((cnt.astype(np.int64)**2).sum()); H+=-(-M*M//E)
        res.append((H/len(G0),name,H))
    r=max(res); print('x=',x,'|G0|=',len(G0),'best ratio',round(r[0],4),r[1],r[2]); best=max(best or r,r)
print('overall best',best)
