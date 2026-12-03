# note.tex の L 層ブロック構成の δ と点の数・台の大きさを厳密分数で計算（主任、12/02）
from fractions import Fraction as Fr
from itertools import combinations
import math
for L in range(2,10):
    D={1:0}; m={}
    for k in range(2,L+1):
        for i in range(1,k): m[(i,k)]=D[i]+k-i
        D[k]=sum(m[(i,k)] for i in range(1,k))
    n=L+sum(m.values())
    def C(I):  # log2 of count
        return sum(D[k] for k in I)-sum(m[(i,k)] for i in I for k in I if i<k)
    classes={j:[] for j in range(1,L+1)}
    for r in range(1,L+1):
        for I in combinations(range(1,L+1),r): classes[max(I)].append(I)
    N={j:sum(2**C(I) for I in classes[j]) for j in classes}
    def freq_tag(t):
        return sum(Fr(sum(2**C(I) for I in classes[j] if t in I),N[j]) for j in classes)/L
    def freq_block(i,k):
        s=0
        for j in classes:
            num=0
            for I in classes[j]:
                if i in I: num+=2**C(I)
                elif k in I: num+=Fr(2**C(I),2)
            s+=Fr(num,N[j])
        return s/L
    d=max([freq_tag(t) for t in range(1,L+1)]+[freq_block(i,k) for (i,k) in m])
    supp=sum(N.values())
    print(L,"n=",n,"delta=",float(d),"3/L=",round(3/L,4),"delta*ln n=",round(float(d)*math.log(n),3),"lnln supp=",round(math.log(math.log(supp)),2) if supp>2 else '-')
