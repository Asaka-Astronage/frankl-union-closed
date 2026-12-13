"""Independent finite checks of the limitations of two stronger equality guesses."""
from itertools import combinations
for rows in [
    [0,1,3,5,7,11,15,21,23,24,25,27,29,31],
    [0,1,14,15,17,21,31,33,41,47,49,51,53,55,57,59,61,63]
]:
    F=set(rows)
    assert all(r|s in F for r,s in combinations(rows,2))
    cols=[1<<i for i in range(max(rows).bit_length())]
    N=len(F)
    degree=[sum(bool(a&y) for a in F) for y in cols]
    assert max(degree)==degree[0]<=N-2
    L={r for r in F if not r&1};A=max(L)
    assert L=={0,A}
    values=[]
    for y,d in zip(cols[1:],degree[1:]):
        q=sum(not (a&(1|y)) for a in rows)
        s=N-4*q-2*abs(degree[0]-d)
        values.append((y,s,2*d==N and 2*q==len(L)))
        assert s+3==N-1-4*(q-1)-2*abs(degree[0]-d)
    assert max(q[1] for q in values)==0
    assert any(q[2] for q in values)
    assert all((a&~A) in F for a in F)
    if N==14: assert any(r^A not in F for r in F)
    if N==18: assert any(y&A and s<0 for y,s,_ in values)
    print(rows,'degrees',degree,'A',A,'(bit, score, fair)',values)
