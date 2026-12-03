"""Independent labelled census through four points; direct checks on grids and ranks."""
from collections import defaultdict, Counter
from itertools import combinations
from math import sqrt
from check_channels import channel, degrees, floors, rank


def full_arm_sets(n):
    u = 1 << n
    result=defaultdict(list)
    for code in range(1,1<<u):
        arm=tuple(x for x in range(u) if code>>x&1)
        if len(arm)<2 or not all((code>>(x|y))&1 for x,y in combinations(arm,2)):
            continue
        deg=degrees(arm,n)
        if min(deg)>0 and max(deg)<len(arm):
            result[len(arm),deg].append(arm)
    return result


def audit_grids(a,b,zs,n):
    masks=[[sum(1<<j for j,y in enumerate(b) if x|y==z) for z in zs] for x in a]
    matrix=[[v.bit_count()**2 for v in row] for row in masks]
    r=rank(matrix)
    counts=Counter()
    for x in a:
        for i,j in combinations(range(n),2):
            u,v=1<<i,1<<j
            face=[x,x|u,x|v,x|u|v]
            if x&(u|v) or not set(face)<=set(a):
                continue
            ex=0
            for c0,c1,c2,c3 in zip(*(masks[a.index(y)] for y in face)):
                if not ((c0==c1 and c2==c3) or (c0==c2 and c1==c3)):
                    ex+=1
            assert r<=len(a)-1+ex
            counts['grids']+=1
            counts['no_exception']+=ex==0
            counts['one_exception']+=ex==1
    return counts


def census(n):
    lookup=full_arm_sets(n)
    counts=Counter()
    for (m,deg),arms in lookup.items():
        for a in arms:
            for b in lookup.get((m,tuple(m-i for i in deg)),()):
                counts['pairs']+=1
                zs=sorted({x|y for x in a for y in b})
                mat=channel(a,b,zs)
                assert rank(mat)==floors(a,zs)
                counts.update(audit_grids(a,b,zs,n))
                # Purity comparison from a numerical evaluation of the Hellinger matrix.
                # Separate integer checks above carry the rank and grid claims.
                row_vecs=[[sqrt(v/m) for v in row] for row in mat]
                purity=sum(sum(x*y for x,y in zip(u,v))**2 for u in row_vecs
                           for v in row_vecs)/(m*m)
                collision=sum(sum(col)**2 for col in zip(*mat))/m**4
                assert purity+1e-12>=collision and purity>0
    print('all nonconstant labelled pairs',n,dict(counts))


def gain():
    f=(0,8,16,24,27,28,31)
    g=(3,4,5,6,7,27,31)
    for name,c,e in [('chain',(0,1,3),(0,2,3)),('swapped',g,f)]:
        a=tuple(x|(v<<5) for x in f for v in c)
        b=tuple(y|(u<<5) for y in g for u in e)
        n=max(a+b).bit_length()
        assert all(x+y==len(a) for x,y in zip(degrees(a,n),degrees(b,n)))
        assert all({x|y for x in h for y in h}==set(h) for h in (a,b))
        zs=sorted({x|y for x in a for y in b})
        for boost in (0,1):
            weights=[1]*len(b)
            weights[0]+=boost
            mat=channel(a,b,zs,weights)
            r1,r2=rank(mat),rank([[v*v for v in row] for row in mat])
            assert r1==floors(a,zs)
            assert (r1,r2)==((18,18+boost) if name=='chain' else (42,42+5*boost))
            print('gain',name,n,len(a),len(zs),'extra weight at',b[0],boost,'ranks',r1,r2)


if __name__=='__main__':
    for n in range(1,5):
        census(n)
    gain()
