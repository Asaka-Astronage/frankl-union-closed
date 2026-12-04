"""Certify the projection sums by rational enclosure of each root."""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import comb, prod
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]))
import families

def sums(F,n,x,size,scale=100000):
    A=[a for a in F if not a>>x&1]; B=[b for b in F if b>>x&1]
    rows=defaultdict(list)
    for a in A:
        for b in B: rows[a|b].append((a,b))
    low=high=Fraction(0)
    for z,pairs in rows.items():
        points=[i for i in range(n) if i!=x and z>>i&1]
        if len(points)<size:
            low+=1; high+=1; continue
        cover=comb(len(points)-1,size-1)
        masks=[sum(1<<i for i in J) for J in combinations(points,size)]
        product=prod(len({(a&m,b&m) for a,b in pairs}) for m in masks)
        r=len(pairs)
        assert r**cover<=product
        if cover==1:
            val=Fraction(r,product); low+=val; high+=val; continue
        l,h=0,scale+1
        target=(scale*r)**cover
        while h-l>1:
            mid=(l+h)//2
            if mid**cover*product<=target: l=mid
            else: h=mid
        low+=Fraction(l,scale); high+=Fraction(h,scale)
    return low,high,len(A)

for key,x in [('pentagon',0),('eight27',0),('eight27',7),('z11_343',0)]:
    F,n=getattr(families,key)()
    for k in (1,2,3):
        a,b,g=sums(F,n,x,k)
        assert a>g-1
        print(key,x,k,'exact' if a==b else 'interval',a,b,'G0',g,flush=True)
