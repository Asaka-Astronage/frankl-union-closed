"""Definition of the finite P1/P2/P3 counterexample as disjoint boxes.

In a box, a coordinate range [l,h] means that EVERY subset having between
l and h points in that named block is admitted, independently across blocks.
"""
from itertools import product

def definition(r=450_000_000, s=1_200, q=12, t=3):
    assert r%3==0 and r//3>q*t+2 and s>=3 and q>=2 and t>=1
    sizes=({f'C{i}':t for i in range(q)} |
           {'R0':r//3-q*t,'R1':r//3,'R2':r//3} |
           {f'A{i}':s for i in range(3)} | {f'Z{i}':1 for i in range(q)})
    w=[f'C{i}' for i in range(q)]+['R0','R1','R2']
    ws={k:sizes[k] for k in w}
    aa={f'A{i}':s for i in range(3)}
    zz={f'Z{i}':1 for i in range(q)}
    boxes=[]
    def add(spec):
        box=[]
        for k in sizes:
            v=spec.get(k,0)
            box.append(v if isinstance(v,tuple) else (v,v))
        boxes.append(tuple(box))
    # Lower rows with a single missing w; all C's are assigned to A0.
    for k in w:
        i=int(k[1:]) if k.startswith('R') else 0
        add(ws | {k:sizes[k]-1, f'A{i}':(s-1,s)})
    # Lower rows with all of W.
    for values in product((0,(s-1,s)),repeat=3):
        add(ws | dict(zip(aa,values)))
    # Upper rows. An out-of-C point remains missing in every small-W row.
    for missing in [None,*range(q)]:
        anchors=aa|zz
        small={f'C{i}':(0,t) for i in range(q) if i!=missing}
        if missing is not None: anchors[f'Z{missing}']=0
        add(anchors|small)
        add(anchors|ws)
        for k in w: add(anchors|ws|{k:sizes[k]-1})
    return sizes,boxes
