"""Extend the 0.22 correction from H>=500 down to smaller sizes."""
from pathlib import Path
from runpy import run_path
from fractions import Fraction as Q
g=run_path(str(Path(__file__).with_name('quadratic.py')))
par=g['prepare']()
def cover(l,r):
    count=0
    intervals=[(Q(l),Q(r))]
    boxes=0
    gap=10**30
    while intervals:
        l,r=intervals.pop()
        P=g['c']+Q(22,100)*g['U'](l)/l
        P=Q(-(-P*10**9//1),10**9)
        try:
            n,b=g['verify'](l,r,P,par)
        except ArithmeticError:
            if r-l<Q(1,200):
                print('failed',l,r,flush=True)
                raise
            mid=(l+r)/2
            intervals.extend([(l,mid),(mid,r)])
        else:
            count+=1
            boxes+=n
            gap=min(gap,b)
    return count,boxes,gap
if __name__=='__main__':
    edges=[500,400,300,230,180,150,120,100,90,80,70,60,55,50,45]
    for r,l in zip(edges,edges[1:]):
        print(l,r,'H intervals, z intervals, min floor margin (1e-12)',cover(l,r),flush=True)
