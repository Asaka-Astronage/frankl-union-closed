"""Construct the two unequal arms, then verify the swapped product bounds.

The row masks are built directly from the coordinate table in PROOF.md.
Running with -B prevents bytecode writes in the input directories.
"""
from collections import Counter, defaultdict


def construction(k):
    d = 1 << k
    p = d//2 + 2
    # I, V, M, H denote first lower cube, lower fork, middle, upper cube.
    left = ([('I',0,x) for x in range(2*d)] +
            [('V',s,x) for s in range(3) for x in range(d)] +
            [('M',0,x) for x in range(d*d)] +
            [('H',0,x) for x in range(2*d)])
    right = [(s,x) for s in range(2) for x in range(p)] + [(2,i) for i in range(3)]
    f,g = len(left),len(right)
    assert (f,g)==(d*(d+7),d+7)
    a,b=[0]*f,[0]*g
    n=0

    def coordinate(left_absent, right_absent):
        nonlocal n
        la = [j for j,row in enumerate(left) if left_absent(*row)]
        rb = [j for j,row in enumerate(right) if right_absent(*row)]
        assert len(la) + d*len(rb) == f
        assert len(la) not in (0,f)
        # Set membership, using absence lists (principal ideals).
        lset, rset = set(la),set(rb)
        for j in range(f):
            if j not in lset:
                a[j] |= 1<<n
        for j in range(g):
            if j not in rset:
                b[j] |= 1<<n
        n += 1

    # Put the 2k core data bits first.
    for i in range(2*k):
        coordinate(lambda kind,s,x: kind in ('I','V') or (kind=='M' and not (x>>i & 1)),
                   lambda s,x: s==int(i>=k))
    # First lower component and the two sheets of the second component.
    def cap(index):
        return lambda s,x: s<2 or x<=index
    for i in range(k+1):
        coordinate(lambda kind,s,x: kind=='I' and not (x>>i & 1),cap(1))
    coordinate(lambda kind,s,x: kind=='I',cap(0))
    for sheet in (1,2):
        for i in range(k):
            coordinate(lambda kind,s,x: kind=='V' and s in (0,sheet) and not (x>>i & 1),
                       cap(1))
        coordinate(lambda kind,s,x: kind=='V' and s in (0,sheet),cap(0))
    # Two chain elements of ideal size two, one in each lower group of G.
    for group in range(2):
        coordinate(lambda kind,s,x: kind!='H',lambda s,x: s==group and x in (0,1))
    # Each minimal G row gets a private absence. Use all high cube bits.
    minima = [(s,x) for s in range(2) for x in range(p-1) if x!=1]
    assert len(minima)==d
    for j,leaf in enumerate(minima):
        i=j%(k+1)
        coordinate(lambda kind,s,x: kind!='H' or not (x>>i & 1),
                   lambda s,x: (s,x)==leaf)
    assert len(set(a))==f and len(set(b))==g
    return d,n,tuple(a),tuple(b),tuple(x for x,t in zip(a,left) if t[0]=='M'),minima,right


def floor_count(arm, outputs):
    floors = set()
    for z in outputs:
        h = 0
        for x in arm:
            if x|z==z:
                h |= x
        assert h in arm
        floors.add(h)
    return len(floors)


def verify_block(k):
    d,n,f,g,core,minima,labels = construction(k)
    # Union closure with no reliance on the abstract shape.
    for arm in (f,g):
        pool=set(arm)
        assert all(x|y in pool for x in arm for y in arm)
    assert all(sum(x>>i&1 for x in f)+d*sum(y>>i&1 for y in g)==len(f)
               for i in range(n))
    outputs={x|y for x in f for y in g}
    rf,rg=floor_count(f,outputs),floor_count(g,outputs)
    assert rf<=9*d-1 and rg<=len(g)
    # On core rows, 0/1/2 records G's group or cap.
    from_group=[{x|y for x in core for y,(group,j) in zip(g,labels) if group==s}
                for s in range(3)]
    exceptional=from_group[0]&from_group[1]
    assert len(exceptional)==1 and from_group[2]==exceptional
    assert all(len({x|y for x in core})==d for y,leaf in zip(g,labels) if leaf in minima)
    leaf_outputs=[{x|y for x in core} for y,leaf in zip(g,labels) if leaf in minima]
    assert len(set.union(*leaf_outputs))==d*d
    good_pairs=Counter(x|y for x in core for y,leaf in zip(g,labels) if leaf in minima)
    assert len(good_pairs)==d*d and set(good_pairs.values())=={d}
    assert d*d<=len(outputs)<=8*d*len(g)
    # Verify on every nonexceptional output that the full partner SET factors
    # through one of the halves. This tests arbitrary functions of the fiber.
    patterns=defaultdict(dict)
    for j,x in enumerate(core):
        for i,y in enumerate(g):
            fibers=patterns[x|y]
            fibers[j]=fibers.get(j,0)|(1<<i)
    for z,observed in patterns.items():
        if z in exceptional:
            continue
        projection = (lambda j:j%d) if z in from_group[0] else (lambda j:j//d)
        ref={}
        for j in range(d*d):
            v=observed.get(j,0)
            assert ref.setdefault(projection(j),v)==v
    a=len(f)*len(g)
    print('block',k,'points',n,'F,G',len(f),len(g),'J',len(outputs),'rF,rG',rf,rg,
          'swapped a,R,J',a,rf*rg,len(outputs)**2,'exceptional',len(exceptional),flush=True)
    if k==1:
        # Direct enumeration of the equal-size balanced pair independently of tensor formulas.
        aa=tuple(x|(v<<n) for x in f for v in g)
        bb=tuple(y|(u<<n) for y in g for u in f)
        assert len(set(aa))==len(set(bb))==a
        assert all(sum(x>>i&1 for x in aa)+sum(y>>i&1 for y in bb)==a for i in range(2*n))
        jj=sorted({x|y for x in aa for y in bb})
        assert len(jj)==len(outputs)**2
        assert floor_count(aa,jj)==floor_count(bb,jj)==rf*rg
        for arm in (aa,bb):
            full=set(arm)
            assert all(x|y in full for x in arm for y in arm)
        print('direct swapped enumeration passed',len(jj),flush=True)


if __name__=='__main__':
    for k in range(1,6):
        verify_block(k)
