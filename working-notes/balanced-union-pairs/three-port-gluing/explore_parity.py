from itertools import product
from collections import Counter

def tables():
    for cells in product((1,2,3),repeat=8):
        rows=[u+8*z for u,c in enumerate(cells) for z in (0,1) if c>>z&1]
        if all(cells[(x|y)&7]>>((x|y)>>3)&1 for x in rows for y in rows): yield cells

def parity_law(cells,positive):
    # Any positive, coordinate-fair law with nonzero parity skew is a positive
    # mixture of four opposite pairs and the uniform heavier-parity tetrahedron.
    odds=(1,2,4,7)
    signs=[{1:-1,2:1,3:0}[c] for c in cells]
    entries=[signs[u]+signs[7-u] for u in odds]
    entries.append(sum(signs[u if positive else 7-u] for u in odds))
    return min(entries)<0<max(entries) or all(x==0 for x in entries)

if __name__=='__main__':
    counts=Counter(); examples={}
    for cs in tables():
        parity=sum((1 if u.bit_count()%2 else -1)*(c==3) for u,c in enumerate(cs))
        for s in [-1,1]:
            if not parity_law(cs,s==1): continue
            key=(s, (s*parity>0)-(s*parity<0),cs[0],cs[7])
            counts[key]+=1
            examples.setdefault(key,cs)
    for k in sorted(counts):
        print(k,counts[k],examples[k])
