"""The sharp abundant-tag bound on literal subsemilattices of the logical tag projection."""
from fractions import Fraction
from random import Random

def run(t):
    full=(1<<t)-1
    opts=[full ^ (1<<i) for i in range(t)]+[full]
    def row(a,b,c,d):
        return a | (b<<t) | (c<<(2*t)) | (d<<(3*t))
    left={row(full,0,x,0) for x in opts}
    right={row(0,full,0,x) for x in opts}
    family=left|right|{row(x,0,full,full) for x in opts}|{row(0,x,full,full) for x in opts}
    family.update(row(full,full,x,y) for x in opts for y in opts)
    family.update(row(x,y,full,full) for x in opts for y in opts)
    def most(F):
        return max(sum(bool(x & (1<<i)) for x in F) for i in range(4*t))
    for x in left:
        for y in right:
            assert most({x,y,x|y})==2
    rng=Random(11302026)
    data=[sorted(left), sorted(right), sorted(family)]
    for _ in range(500):
        closed=set()
        for i in range(rng.randint(1,12)):
            x=rng.choice(rng.choice(data))
            closed.update({x}|{v|x for v in closed})
        assert closed<=family and 3*most(closed)>=2*len(closed)
    for a in range(1, t+2):
        for b in range(1, t+2):
            h=a*b
            if (a,b)!=(1,1):
                assert Fraction(h,h+a+b)>=Fraction(2,5)
                assert 3*(t-1)*(a+b+2*h)>=4*t*(a+b+h)
    print('labels per side, literal three-row equality families, random union-closed subfamilies',t,len(left)*len(right),500)

if __name__=='__main__':
    for t in (21,31,40):
        run(t)
