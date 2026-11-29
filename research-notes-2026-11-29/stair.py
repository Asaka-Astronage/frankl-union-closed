"""Explicit stepped families. Mask order is W, B, Z, initial ladder, final ladder."""
from itertools import chain
from kalai24 import subsets
import sys

EXAMPLES={
    '26':(9,12,2,0,
          [0x810,0x40,0x102,0x204,0x20,0x102,0x408,0x81,0x81],
          [0x1c1,0x3c1,0x3c5,0x7c5,0xfc5,0xfd5,0xff5,0xffd,0xfff],
          [0x54,0x181,0x2a]),
    'compact':(8,12,6,0,
          [0x222,0x222,0x111,0x888,0x111,0x444,0x888,0x444],
          [0x6b5,0xeb5,0xeb7,0xfb7,0xff7,0xfff],
          [0xa4,0x49,0x32,0x8c,0x51,0xa2,0x4c,0x13,0xa4,0x49,0x32]),
    '29':(8,14,2,1,[0x11,0x880,0x44,0x1008,0x2020,0x500,0x2,0x200],
                 [0x3181,0x31c1,0x39c1,0x3bc1,0x3bc5,0x3bc7,0x3be7,0x3bef,0x3fef,0x3fff],[17<<j for j in range(4)]),
    '28':(8,13,3,0,[0x108,0x5,0x202,0x30,0xc0,0x800,0x1000,0x400],
                 [0x115,0x117,0x137,0x1b7,0x5b7,0x15b7,0x1db7,0x1dbf,0x1fbf,0x1fff],[3,12,48,192]),
    'members':(8,12,9,0,[0x840,0x208,0x101,0xa0,0x410,0x6],
                 [0xfeb,0xffb,0xfff],[3,12,48,192]*2)
}

def rows(name):
    w,b,st,ext,holes,prefixes,upper=EXAMPLES[name]
    W,B,Z=(1<<w)-1,(1<<b)-1,(1<<len(upper))-1
    ps=[W^(1<<i) for i in range(len(holes))]
    low={W|(x<<w) for x in range(B+1)}
    low.update(x<<w for x in prefixes)
    for coat,hole in zip(ps,holes):
        low.update(coat|((x|p)<<w) for x in subsets(B^hole) for p in [0,*prefixes])
    off=w+b+len(upper)
    for j in range(1,st+1):
        low.update(s|(B<<w)|(((1<<j)-1)<<off) for s in (0,W,*ps))
    for j in range(len(upper)+1):
        z=Z if j==len(upper) else Z^(1<<j)
        options=set(range(W+1)) if z==Z else set(subsets(W^upper[j]))|{W,*ps}
        for t in range(ext+1):
            low.update(s|(B<<w)|(z<<(w+b))|(((1<<(st+t))-1)<<off) for s in options)
    return low

if __name__=='__main__':
    for mask in sorted(rows(sys.argv[1] if len(sys.argv)>1 else '29')):print(mask)
