"""Build the four public cells and verify both the public joins and the private realization."""
from collections import Counter
from itertools import combinations_with_replacement, product


def masks(n):
    return range(1 << n)


def words(n, block, t):
    return {sum(x << (n*i) for i,x in enumerate(w)) for w in product(block,repeat=t)}


def build(n, A, B, small_A, small_B):
    top = (1 << n) - 1
    assert top in small_A <= A and top in small_B <= B
    assert len(A)==len(B) and len(small_A)==len(small_B)
    J = {x|y for x in A for y in B}
    deficits = [sum(not z & (1 << i) for z in J) for i in range(n)]
    E = max(deficits) + 1
    counts = Counter({z:1 for z in J if z != top})
    for i,v in enumerate(deficits):
        counts[top ^ (1 << i)] += E-v
    # Smaller h than the coarse bound in the paper whenever possible.
    h = 1
    while h < 8 or h <= 2 * (sum(counts.values())+1):
        h *= 2
    k = h.bit_length()-1
    counts[top] = h-sum(counts.values())
    W = h-1
    def key(z,w):
        return z | (w << n)
    D = Counter({key(top,w):1 for w in masks(k)})
    H = Counter({key(z,W ^ hole):1 for z,num in counts.items() for hole in range(num)})
    left = Counter({key(z,0):1 for z in A})
    right = Counter({key(z,W):1 for z in B})
    for w in range(1,h):
        left[key(top,w)] += 1
    N = []
    for i in range(k):
        bit = 1 << i
        N.append(sum(bool(p & (bit << n)) for p in H))
        right[key(top,W ^ bit)] += N[-1]
    T = max(h-1,sum(N)+max(N))
    if T > h-1:
        left[key(top,0)] += T-h+1
    if T > sum(N):
        right[key(top,W)] += T-sum(N)
    L = T+h-E
    for arm,small,w in ((left,small_A,0),(right,small_B,W)):
        for z in small-{top}:
            arm[key(z,w)] += L
    cells = [D,left,right,H]
    a = len(A)+T+(len(small_A)-1)*L
    assert [sum(c.values()) for c in cells] == [h,a,a,h]
    for i in range(n+k):
        assert sum(m for c in cells for p,m in c.items() if p & (1 << i)) == h+a
    for p in (A,B,small_A,small_B):
        assert all((x|y) in p for x in p for y in p)
    assert all(sum(bool(x & (1<<i)) for x in A)+sum(bool(x & (1<<i)) for x in B)==len(A) for i in range(n))
    assert all(sum(bool(x & (1<<i)) for x in small_A)+sum(bool(x & (1<<i)) for x in small_B)==len(small_A) for i in range(n))
    for l,r in combinations_with_replacement(range(4),2):
        target = cells[l|r]
        assert all((x|y) in target for x in cells[l] for y in cells[r])
    mixed = {x|y for x in left for y in right}
    assert mixed == {key(z,W) for z in J} | {key(top,W ^ (1<<i)) for i in range(k)}
    assert set(x & top for x in left)==A and set(x & top for x in right)==B
    assert max(H.values()) == 1 and sum(1 for z in H if z & top == top and z >> n == W) == 1
    assert all(sum(not (z & (1<<i)) for z in H)==E for i in range(n))
    assert min(N) >= h//2  # checked below analytically only where needed
    assert L+1>h
    return cells, (n,k,len(A),len(small_A),len(J),h,a,L+1,len(mixed))


def physical(cells, dimensions):
    n,k,_,_,j,h,a,longest_low,mixed_count = dimensions
    head = n+k+2
    depthsum = sum(m-1 for c in cells for m in c.values())
    full = (1 << depthsum)-1
    used = 0
    groups = []
    for tag,c in enumerate(cells):
        group = []
        for p,m in c.items():
            public = (p << 2) | tag
            for depth in range(m):
                holes = ((1 << depth)-1) << used
                group.append(public | ((full ^ holes) << head))
            used += m-1
        groups.append(group)
    f = set(x for group in groups for x in group)
    assert used==depthsum and len(f)==2*(a+h)
    assert all(x|y in f for x,y in combinations_with_replacement(sorted(f),2))
    for i in range(head+depthsum):
        d = sum(bool(x & (1<<i)) for x in f)
        assert (d == a+h) if i < head else (d > a+h)
    M = {x|y for x in groups[1] for y in groups[2]}
    assert len(M)==mixed_count
    return head+depthsum,len(f),len(f)*(len(f)+1)//2


def binary_physical(cells, dimensions):
    n,k,_,b,j,h,a,_,mixed_count=dimensions
    top=(1<<n)-1
    wid=(1<<k)-1
    share=('B', 'top')
    def group(tag,p):
        # All top-visible B rows share a bit pool. A collision of two different
        # non-full W words goes to the full W word, which has the largest budget.
        return share if tag==2 and (p&top)==top else (tag,p)
    sizes={}
    for tag,c in enumerate(cells):
        for p,m in c.items():
            key=group(tag,p)
            sizes[key]=max(sizes.get(key,0),(m-1).bit_length())
    offsets={}
    private=0
    for key,width in sizes.items():
        offsets[key]=private
        private+=width
    head=n+k+2
    ones=(1<<private)-1
    groups=[]
    for tag,c in enumerate(cells):
        group_rows=[]
        for p,m in c.items():
            public=(p<<2)|tag
            off=offsets[group(tag,p)]
            group_rows.extend(public|((ones^(x<<off))<<head) for x in range(m))
        groups.append(group_rows)
    f=set(x for g in groups for x in g)
    assert len(f)==2*(a+h)
    assert all(x|y in f for x,y in combinations_with_replacement(sorted(f),2))
    degrees=[sum(bool(x & (1<<i)) for x in f) for i in range(head+private)]
    assert degrees[:head]==[a+h]*head and min(degrees[head:])>a+h
    assert len({x|y for x in groups[1] for y in groups[2]})==mixed_count
    assert all(len({x & ((1<<head)-1) for x in groups[i]})==len(groups[i]) for i in (0,3))
    return private,len(f),min(degrees[head:]),max(degrees[head:])



def compact_examples():
    for t in (1,2,3):
        n = 2
        A,B = {0,1,3},{0,2,3}
        sa = {sum(x << (n*i) for i in range(t)) for x in A}
        sb = {sum(x << (n*i) for i in range(t)) for x in B}
        cells,d = build(n*t,words(n,A,t),words(n,B,t),sa,sb)
        print('reverse chain power', t, d,flush=True)
        if t<=2:
            print('binary private points,rows,min/max private degree',binary_physical(cells,d),flush=True)
        if t==1:
            print('physical points,rows,unordered joins incl diagonal',physical(cells,d),flush=True)


def census_base():
    for n in (1,2,3):
        top=(1<<n)-1
        families=[]
        for mask in range(1<<top):
            f={top}|{x for x in range(top) if mask & (1<<x)}
            if len(f)>1 and all((x|y) in f for x in f for y in f):
                families.append(f)
        stats=Counter()
        for A,B in product(families,repeat=2):
            if len(A)!=len(B) or any(sum(bool(x & (1<<i)) for x in A)+sum(bool(x & (1<<i)) for x in B)!=len(A) for i in range(n)):
                continue
            _,d=build(n,A,B,A,B)
            stats['pairs']+=1
            stats['max_h']=max(stats['max_h'],d[5])
            stats['max_real_arm']=max(stats['max_real_arm'],d[6])
        print('all labelled balanced pairs containing common top',n,dict(stats),flush=True)


if __name__ == '__main__':
    census_base()
    compact_examples()
