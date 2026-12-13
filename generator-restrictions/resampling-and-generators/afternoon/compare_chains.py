"""Notes 62-64. Independent checks of tree potentials and two constructions."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from fractions import Fraction as Q
from math import prod
from collections import Counter
from glue import excess,families
from cross import exact

def tree_test(N):
    # Exact powers of two of f, delta, and B_r(k). B is nonpositive.
    f=[i**i for i in range(2*N+4)]
    delta=[1]+[Q(f[i],f[i-1]) for i in range(1,len(f))]
    B=[]
    for r in range(N+2):
        vals=[Q(1)]
        for k in range(1,N+1):
            vals.append(vals[-1]*Q(f[k]*f[r+1],f[k+r]))
            assert 0<vals[k]<=1
        B.append(vals)
    assert all(x==1 for x in B[0])
    checks=0
    for r in range(N+1):
        for k in range(1,N+1):
            assert f[k]*B[r+1][k-1]==B[r][k]*delta[r+2]**(k-1)
            assert f[k]*B[r+1][k]>=B[r][k]
            for i in range(1,k):
                assert B[r][i]*B[r][k-i]>=B[r][k-1]
                checks+=1
    print('Potential identities, one child and merging checks through',N,'merge cases',checks)
    # Optimize over all ordered partitions. Include a single child.
    # Each tuple contains exactly one distinguished child.
    for m in range(1,N+1):
        V=[Q(1)]*(N+1)
        for j in range(1,m+1):
            r=m-j
            best=[Q(1)]
            for k in range(1,N+1):
                best.append(min(V[i]*best[k-i] for i in range(1,k+1)))
            W=[Q(1)]
            for k in range(1,N+1):
                W.append(f[k]*min(V[i]*best[k-i]/delta[r+2]**(k-i) for i in range(1,k+1)))
                assert W[k]>=B[r][k]
            V=W
        assert all(z>=1 for z in V)
        assert all(V[k]==1 for k in range(1,min(m+1,N)+1))
    print('Sharp minima over trees checked for all depths and sizes 1 to',N)

def row_checks():
    # Standard chains. No assumption that U itself is union-closed.
    count=eq=0
    for m in range(1,5):
        d=[(1<<j)-1 for j in range(1,m+1)]
        for mask in range(1,1<<(1<<m)):
            U=[x for x in range(1<<m) if mask>>x&1]
            if not all(mask>>(x|y)&1 for x in U for y in d):continue
            lhs=rhs=Q(1)
            for j,t in enumerate(d):
                lhs*=prod(k**k for k in Counter(x&~t for x in U).values())
                v=m+1-j
                rhs*=Q(v**v,(v-1)**(v-1))**sum(not(x>>j&1) for x in U)
            assert lhs>=rhs
            count+=1;eq+=int(lhs==rhs)
    print('Stable U for standard chains up to four increments:',count,'equalities:',eq)

def products():
    D=tuple(x|(y<<2) for x in (0,1,3) for y in (0,1,3))
    count=0
    for mask in range(1,1<<16):
        U=[x for x in range(16) if mask>>x&1]
        if not all(mask>>(x|y)&1 for x in U for y in D):continue
        order=sorted(range(4),key=lambda j:(-sum(x>>j&1 for x in U),sum(y>>j&1 for y in D)))
        assert exact(D,U,order)>=1
        count+=1
    print('Two three-row chains, arbitrary stable U:',count)

def gate_checks():
    # Note 64: D is any nonempty union-closed family on three bits.
    first=second=0
    fs=list(families())
    cube=tuple(range(8));b=len(cube)
    for D in fs:
        a=len(D);n=a+b
        C=tuple(sorted(set(D)|{x|8 for x in cube}))
        correction=Q(n**n,a**a*b**b)**(b-a)*Q(a,b)**(a*b)
        assert excess(C,4)>=excess(D,3)*correction
        assert (correction>1)==(a<b)
        first+=1
        for B in fs:
            if 0 not in B or len(B)<2:continue
            k=len(B)-1
            # At least half a log unit for the derivative criterion:
            # 2*s_min*ln(k+1) >= k follows from ln(2) > 69/100.
            sm=k-max(sum(x>>i&1 for x in B) for i in range(3))
            if (k+1)**(138*sm) < 2**(100*k):continue
            C=tuple(sorted(set(D)|{x|(y<<3) for x in cube for y in B if y}))
            assert excess(C,6)>=excess(D,3)*excess(B,3)**(b*b)
            second+=1
    print('Full upper cube checks:',first,'many-branch checks:',second)
    assert second>0

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    tree_test(22)
    row_checks()
    products()
    gate_checks()
    print('PASS. All comparisons with exact integer powers or fractions.')
