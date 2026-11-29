"""Exact checker for permutation-invariant disjoint boxes of set sizes."""
from functools import cache
from itertools import combinations
from math import comb, prod
from large_example import definition

def intersection_volume(a,b):
    v=1
    for (l,h),(s,t) in zip(a,b):
        d=min(h,t)-max(l,s)+1
        if d<=0: return 0
        v*=d
    return v

def verify(sizes,boxes):
    dims=tuple(sizes.values())
    assert all(len(b)==len(dims) and all(0<=l<=h<=n for (l,h),n in zip(b,dims)) for b in boxes)
    assert all(not intersection_volume(a,b) for a,b in combinations(boxes,2))
    # All possible sizes of a union in one block fill the interval below.
    products={tuple((max(l,s), min(n,h+t)) for (l,h),(s,t),n in zip(a,b,dims))
              for i,a in enumerate(boxes) for b in boxes[i:]}
    for p in products:
        assert sum(intersection_volume(p,b) for b in boxes)==prod(hi-lo+1 for lo,hi in p)
    corners={tuple(lo for lo,hi in b) for b in boxes}
    minima=[]
    for c in sorted(corners,key=sum):
        if not any(all(x<=y for x,y in zip(v,c)) for v in minima):
            minima.append(c)
    @cache
    def counts(n,lo,hi):
        return (sum(comb(n,j) for j in range(lo,hi+1)),
                sum(comb(n-1,j-1) for j in range(max(1,lo),hi+1)))
    def total(f):
        numbers=[0]*(len(dims)+1)
        for b in f:
            pieces=[counts(n,lo,hi) for n,(lo,hi) in zip(dims,b)]
            weight=prod(m for m,mx in pieces)
            numbers[0]+=weight
            for j,(m,mx) in enumerate(pieces,1): numbers[j]+=weight//m*mx
        return numbers
    full=total(boxes)
    removed=total([tuple((v,v) for v in c) for c in minima])
    derived=[f-m for f,m in zip(full,removed)]
    return full,derived,removed,(len(boxes),len(products),len(minima))

if __name__=='__main__':
    sizes,boxes=definition()
    f,d,m,stats=verify(sizes,boxes)
    print('disjoint boxes, distinct union boxes, minimal size vectors:',stats)
    print('sizes F, D, minima:',f[0],d[0],m[0])
    print('block, block size, count in F, count in D, count in minima, F surplus, D surplus')
    seen=set()
    for (label,width),a,b,c in zip(sizes.items(),f[1:],d[1:],m[1:]):
        record=(label[0],a,b,c)
        if record not in seen: print(label,width,a,b,c,2*a-f[0],2*b-d[0])
        seen.add(record)
    assert all(min(2*a-f[0],2*b-d[0])<0 for a,b in zip(f[1:],d[1:]))
    assert max(f[1:])*2>=f[0] and max(d[1:])*2>=d[0]
