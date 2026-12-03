# 主任 12/03: n=8,k=4 の MILP の証人（20行）を厳密に検査。和閉・分離・台=8・第4次数=7 → 比 7/20 < 5/14（鎖の値）。
from fractions import Fraction as F
rows=['00000000','00100000','01000000','01100000','01101000','10000000','10100000','10110000','11000000','11000010',
      '11100000','11100010','11101000','11101010','11110000','11110010','11111000','11111010','11111110','11111111']
fam={sum(1<<i for i,c in enumerate(r) if c=='1') for r in rows}
assert len(fam)==20
assert all((a|b) in fam for a in fam for b in fam), "not union-closed"
n=8
cols=[frozenset(S for S in fam if S>>i&1) for i in range(n)]
assert all(cols), "support != 8"
assert len(set(cols))==n, "not separating"
degs=sorted((len(c) for c in cols),reverse=True)
print("degs",degs,"M",len(fam),"4th/M",F(degs[3],len(fam)),"chain 5/14",F(5,14),"less:",F(degs[3],len(fam))<F(5,14))
