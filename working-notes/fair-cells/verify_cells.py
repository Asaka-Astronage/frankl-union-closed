"""Integer checks for the graph reduction, synchronized cells, and divisibility."""
from collections import Counter
from itertools import combinations, product
from math import isqrt
from random import Random
from fractions import Fraction
from play import phases, cells
from verify_rank import closure, all_full

def trees(nodes):
    for edges in combinations(combinations(nodes,2),len(nodes)-1):
        side={nodes[0]:0}
        for _ in nodes:
            for x,y in edges:
                if x in side:
                    side[y]=1-side[x]
                elif y in side:
                    side[x]=1-side[y]
        if len(side)==len(nodes) and all(side[x]!=side[y] for x,y in edges):
            yield edges,sum((1<<x) for x in nodes if side[x])

def graph_test():
    cases=fair=0
    for f in all_full(4):
        M=len(f)
        balanced=[i for i in range(4) if 2*sum(z>>i&1 for z in f)==M]
        for g in range(2,len(balanced)+1):
            for nodes in combinations(balanced,g):
                mask=sum(1<<i for i in nodes)
                for edges,part in trees(nodes):
                    bound=2*sum(sum((z>>x)&(z>>y)&1 for z in f) for x,y in edges)
                    a={z for z in f if z&mask==part}
                    b={z for z in f if z&mask==mask^part}
                    E=M-len(a)-len(b)
                    assert E<=bound and 0<=M//2-len(a)<=E and 0<=M//2-len(b)<=E
                    J={z for z in f if z&mask==mask}
                    assert all(x|y in J for x in a for y in b)
                    if len(balanced)==4:
                        fair+=1
                        for i in range(4):
                            assert M//2-E<=sum(z>>i&1 for z in a|b)<=M//2
                    cases+=1
    print('4-point tree tests, selected-fair / all-fair:',cases,fair)

def cells_test():
    count=0
    for q in range(1,5):
        l,r=phases(q)
        h={x|y for x in l for y in r}
        for g in range(2,6):
            f=cells(l,r,h,g)
            assert closure(f)==f
            assert all(2*sum(x>>i&1 for x in f)==len(f) for i in range(g))
            for j in range(1,g):
                freq=sum(x&1 and bool(x&(1<<j)) for x in f)
                assert freq==(1<<(g-2))*len(h)
                ab=[{x for x in f if x&1==i and bool(x&(1<<j))==b} for i,b in [(1,0),(0,1),(0,0)]]
                a,b,d=ab
                witnessed=sum(any(z&x&y==z for z in d) for x in a for y in b)
                assert witnessed<=freq**2
                count+=1
    print('exact opposing-pair cells and predecessor counts:',count)

def words_with_marks(letters,t,d,g):
    # Each row in one slot uses 4 bits (two data bits, two display bits).
    mult=1<<g
    size=len(letters)**d
    keep=size-size%mult
    order=sorted(product(letters,repeat=d),key=lambda x:sum(k.bit_count() for k in x),reverse=True)
    up=order[:keep]
    def encode(w):return sum(x<<(4*i) for i,x in enumerate(w))
    out={encode(w) for w in product(letters,repeat=t)}
    for j in range(t):
        available=[i for i in range(t) if i!=j]
        for u,v in product(up,repeat=2):
            w=[0]*t
            for ix,i in enumerate(available):
                w[i]=(u+v)[ix%(2*d)]
            out.add(encode(w))
    return out,keep

def trimming_test():
    for t in (5,6):
        p,n=words_with_marks([4,5,7],t,2,2)
        q,_=words_with_marks([8,10,11],t,2,2)
        assert closure(p)==p and closure(q)==q
        target=n*n
        s=len(p)
        assert s==len(q)==3**t+t*target
        deltas=[s-sum(z>>i&1 for z in p|q) for i in range(4*t)]
        assert all(x%4==0 for x in deltas)
        assert all(abs(x-target)<=2*t*(3**4-target) for x in deltas)
        mix={x|y for x in p for y in q}
        assert mix.isdisjoint(p|q) and all(any(((z>>(4*i))&12)==12 for i in range(t)) for z in mix)
        assert len(mix)<=(t+1)**2*7**2*4**t
        print('slots,N,D,rows per arm,range of deficits,mixed images:',t,n,target,s,(min(deltas),max(deltas)),len(mix))
    for d in range(2,18):
        for g in range(2,12):
            lam=2**g; N=(3**d//lam)*lam
            if N:
                assert (3**(2*d)-N*N)<2*3**d*lam and N*N%lam==0

def hole_list(b):
    ell=(isqrt(1+8*b)-1)//2
    e=b-ell*(ell+1)//2
    n=8*(ell+1)
    holes={sum(1<<((i+j)%n) for j in range(k)) for k in range(1,ell+1) for i in range(n)}
    for r in range(2,2+e//2):
        holes.update((1<<i)|(1<<((i+r)%n)) for i in range(n))
    if e%2:
        holes.update((1<<i)|(1<<(i+n//2)) for i in range(n//2))
    return n,holes

def repair_test():
    rng=Random(120108)
    for b in range(1,81):
        n,holes=hole_list(b)
        assert all(sum(x>>i&1 for x in holes)==b for i in range(n))
        if b<=16: assert all(x&y==0 or x&y in holes for x in holes for y in holes)
    for run in range(20):
        # Test the repair lemma independently of any conjectural compressed pair.
        p=6; full=(1<<p)-1
        mixed=closure({full}|{rng.randrange(1,full) for _ in range(3)})
        v=[sum(not (x>>i&1) for x in mixed) for i in range(p)]
        T=[900+2*rng.randrange(4) for i in range(p)]
        u=max(x+2*y for x,y in zip(T,v))+2
        need=[(u-x-2*y)//2 for x,y in zip(T,v)]
        pivot=need.index(1)
        masks=[0]*p
        pos=0; holes=set()
        for i in [i for i in range(p) if i!=pivot]+[pivot]:
            if i!=pivot:n,new=hole_list(need[i])
            else:
                n=u-len(mixed)-len(holes)
                assert n>1
                new={1<<j for j in range(n)}
            masks[i]=((1<<n)-1)<<pos
            holes.update(x<<pos for x in new)
            pos+=n
        full_new=(1<<pos)-1
        rows={sum(mask for i,mask in enumerate(masks) if x>>i&1) for x in mixed}|{full_new^x for x in holes}
        assert len(rows)==u
        assert all((x|y) in rows for x in rows for y in rows)
        for i,mask in enumerate(masks):
            while mask:
                bit=mask&-mask
                assert u-2*sum((x&bit)==0 for x in rows)==T[i]
                mask-=bit
        if run==0:print('repair first: seed rows,T-range,output rows,real points:',len(mixed),(min(T),max(T)),u,pos)
    print('different even targets, exact hole repair and closure: 20; individual degrees: 1..80')
if __name__=='__main__':
    graph_test()
    cells_test()
    trimming_test()
    repair_test()
