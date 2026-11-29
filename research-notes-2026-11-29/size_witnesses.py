"""Smaller witnesses described by W-mask/lower-hole pairs and upper holes."""
from kalai24 import subsets
import sys
# width of W, width of B, number of free upper-only fixed points, low pairs, upper holes
EXAMPLES={
 '23':(6,10,1,[(63,0),(59,0x340),(61,0x340),(31,0x83),(47,0x83),(62,0xc),(55,0x30)],[0x21,0xc,0x12]*2),
 'members':(6,10,5,[(63,0),(31,0x382),(62,0x382),(59,0x25),(55,0x58)],[0xa,0x11,0x24]),
}

def make(name):
    w,b,pad,low,holes=EXAMPLES[name]
    W,B=(1<<w)-1,(1<<b)-1
    q=len(holes)
    f={s|(x<<w) for s,h in low for x in subsets(B^h)}
    dense={s for s,_ in low}
    tag=(1<<q)-1
    fixed=(B<<w)|(((1<<pad)-1)<<(w+b+q))
    f.update(fixed|(tag<<(w+b))|s for s in range(W+1))
    for j,h in enumerate(holes):
        f.update(fixed|((tag^(1<<j))<<(w+b))|s for s in dense|set(subsets(W^h)))
    return f

if __name__=='__main__':
    for s in sorted(make(sys.argv[1])):print(s)
