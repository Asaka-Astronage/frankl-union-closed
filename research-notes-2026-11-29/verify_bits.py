"""Verify a family via its union generators and ranks of strict predecessors.

The other checker tries every pair of members. This algorithm uses one bit per
member and intersects coordinate columns to find all predecessors of a row.
"""
import bisect
import sys
from pathlib import Path

def verify(raw):
    rows=sorted(raw)
    known=set(rows)
    assert rows and len(rows)==len(known)
    top=rows[-1]
    n=top.bit_length()
    assert top==(1<<n)-1
    width=(len(rows)+7)//8
    packed=[bytearray(width) for _ in range(n)]
    for j,a in enumerate(rows):
        for x in range(n):
            if a>>x&1:packed[x][j//8]|=1<<(j%8)
    columns=[int.from_bytes(col,'little') for col in packed]
    all_rows=(1<<len(rows))-1
    rank_masks=[]
    generators=[]
    levels=[]
    for j,a in enumerate(rows):
        below=all_rows
        missing=top^a
        while missing:
            bit=missing&-missing
            below&=~columns[bit.bit_length()-1]
            missing^=bit
        below^=1<<j
        if not below or any(a>>x&1 and not (below&col) for x,col in enumerate(columns)):
            generators.append(a)
        h=len(rank_masks)
        while h and not (below & rank_masks[h-1]):h-=1
        if h==len(rank_masks):rank_masks.append(0)
        rank_masks[h]|=1<<j
        levels.append(h)
    for g in generators:
        assert all((a|g) in known for a in rows)
    print('points',n,'rows',len(rows),'generators',len(generators))
    for mode,degrees in [('size',[a.bit_count() for a in rows]),('height',levels)]:
        group=[bytearray(width) for _ in range(max(degrees)+1)]
        for j,h in enumerate(degrees):group[h][j//8]|=1<<(j%8)
        tail=all_rows
        candidates=set(range(n))
        for t,part in enumerate(group):
            counts=[(tail&col).bit_count() for col in columns]
            m=tail.bit_count()
            keep={i for i in candidates if 2*counts[i]>=m}
            if keep!=candidates or t==0:print(mode,t,m,counts)
            candidates=keep
            tail^=int.from_bytes(part,'little')
        print(mode,'common',sorted(candidates))

if __name__=='__main__':verify([int(x) for x in Path(sys.argv[1]).read_text().split()])
