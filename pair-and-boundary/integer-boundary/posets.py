"""Isomorph-free catalog of candidate column-implication orders (small n)."""
import json
from pathlib import Path

def canonical(down):
    n=len(down)
    up=[sum(1<<j for j in range(n) if down[j]>>i&1) for i in range(n)]
    def enc(cells):
        while True:
            masks=[sum(1<<i for i in c) for c in cells]
            groups=[]
            for c in cells:
                parts={}
                for i in c:
                    sig=tuple(((down[i]&m).bit_count(),(up[i]&m).bit_count()) for m in masks)
                    parts.setdefault(sig,[]).append(i)
                groups.extend(parts[k] for k in sorted(parts))
            if len(groups)==len(cells):break
            cells=groups
        for j,c in enumerate(cells):
            reps=[]
            for x in c:
                if not any((up[y],down[y])==(up[x],down[x]) for y in reps):reps.append(x)
            if len(reps)>1:
                return min(enc(cells[:j]+[[x],[y for y in c if y!=x]]+cells[j+1:]) for x in reps)
        order=[x for c in cells for x in c]
        return tuple(sum(1<<i for i,y in enumerate(order) if down[x]>>y&1) for x in order)
    return enc([list(range(n))])

def ideals(pos):
    return [x for x in range(1<<len(pos)) if all(not x>>i&1 or not lower&~x for i,lower in enumerate(pos))]

def main():
    level=[()]
    for n in range(1,9):
        level=sorted({canonical(pos+(ideal,)) for pos in level for ideal in ideals(pos)})
        assert len(level)==[1,2,5,16,63,318,2045,16999][n-1]
        if n>=7:Path(f'posets{n}.txt').write_text(''.join(' '.join(map(str,p))+'\n' for p in level))
if __name__=='__main__': main()
