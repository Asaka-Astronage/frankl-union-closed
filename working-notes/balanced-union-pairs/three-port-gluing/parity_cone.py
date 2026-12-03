from fractions import Fraction as Q
from itertools import combinations
from explore_parity import tables

ODD=(1,2,4,7)
EVEN=(0,3,5,6)
def signature(c):
    f=[int(v==3) for v in c]
    return (sum(f[i] for i in (1,2,4))-3*f[7],sum(f[i] for i in (3,5,6))-3*f[0],f[7]-f[0])

def circuits(cs):
    # Positive dependencies of the first two columns; last column tracks the sign of the parity skew.
    for v in cs:
        if v[:2]==(0,0):yield (v,),(1,),v[2]
    for a,b in combinations(cs,2):
        i=0 if a[0] else 1
        if a[i]*b[i]<0 and a[0]*b[1]==a[1]*b[0]:
            w=(abs(b[i]),abs(a[i]))
            yield (a,b),w,w[0]*a[2]+w[1]*b[2]
    def det(a,b):return a[0]*b[1]-a[1]*b[0]
    for a,b,c in combinations(cs,3):
        w=(det(b,c),det(c,a),det(a,b))
        if max(w)<0:w=tuple(-v for v in w)
        if min(w)>0:
            yield (a,b,c),w,sum(x[2]*y for x,y in zip((a,b,c),w))

def scores(c):
    return tuple(sum({1:0,2:2,3:1}[c[i]] for i in pool) for pool in (EVEN,ODD))
def solve(q):
    sig={}
    for c in tables():
        e,o=scores(c)
        val=(e+q*o)/(8*(1+q))
        v=signature(c)
        if v not in sig or (val,c)<sig[v]: sig[v]=val,c
    s=1 if q>1 else -1
    items=[(max(sig[x][0] for x in vs), vs,w,d) for vs,w,d in circuits(sig) if s*d>0]
    v,vs,w,d=min(items)
    return v,[sig[x][1] for x in vs],w,d
if __name__=='__main__':
    for exp in (-12,-4,-3,-2,-1,1,2,3,4,12):
        q=Q(2)**exp
        print(exp,solve(q))
