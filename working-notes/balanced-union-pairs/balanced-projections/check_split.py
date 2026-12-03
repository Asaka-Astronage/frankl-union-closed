"""Independent four-phase checks for a window shared by the two exchanged types."""
from fractions import Fraction as F
from itertools import combinations, product
from operator import and_
from functools import reduce


def subsets(mask):
    current = mask
    while True:
        yield current
        if current == 0:
            return
        current = (current-1) & mask


def check_projected_scores(table, main, frame, u, b, t):
    # Six old positions, including both halves of the first logical bit.
    # Keep one representative for each observed frame/type pair in its score.
    offsets = [(0,0,0), (0,0,u), (1,0,0), (2,b-1,1), (3,b-1,u), (1,b-1,u+1)]
    candidates = sum(1 << ((i*b+f)*2*u+j) for i,f,j in offsets)
    tag_bits = (1, 1 << (3*t))
    pure = [set(), set()]
    for tag, words in table.items():
        contains = tuple(bool(tag & bit) for bit in tag_bits)
        if sum(contains) == 1:
            pure[contains.index(True)].update(words)
    unequal = nonzero = cases = 0
    for keep in subsets(candidates):
        supports = [{x & keep for x in arm} for arm in pure]
        cores = [{x & keep for x in arm} for arm in main]
        sizes = [len(s) for s in supports]
        assert all(core <= support for core, support in zip(cores, supports))
        weights = sizes[::-1]  # common denominator sizes[0]*sizes[1]
        unequal += sizes[0] != sizes[1]
        for pair in (frame[:2],frame[2:]):
            choices = [tuple(1 << j for j in range(mask.bit_length()) if (mask & keep) >> j & 1)
                       for group in pair for mask in group if mask & keep]
            for selected in product(*choices):
                reps, n = sum(selected), len(selected)
                D = V = W = deviation = 0
                for support, core, weight in zip(supports, cores, weights):
                    rest = support-core
                    D -= weight*sum(2*(x & reps).bit_count()-n for x in core)
                    V += weight*len(rest)
                    W += weight*sum(n-(x & reps).bit_count() for x in rest)
                for bit in selected:
                    total = sum(w*sum(bool(x & bit) for x in arm) for arm,w in zip(supports,weights))
                    deviation += total-sizes[0]*sizes[1]
                assert 2*W == n*V-D-2*deviation
                nonzero += deviation != 0
                cases += 1
    print('projected degree identities b',b,'projections',1 << candidates.bit_count(),
          'unequal supports',unequal,'representative choices/pairs',cases,'nonzero deviations',nonzero)


def test_assembly(b, u=3, t=3):
    v, wide = 4, 2*u
    frame = [[((1 << (2*u))-1) << ((i*b+f)*2*u) for f in range(b)] for i in range(4)]
    full = sum(map(sum,frame))
    halves = [[sum(((1<<u)-1) << ((i*b+f)*2*u+side*u) for f in range(b))
               for side in range(2)] for i in range(4)]
    def window(types, each, shift):
        pat = sum(1 << ((shift+j)%u) for j in range(each))
        return sum((pat | pat<<u) << ((i*b+f)*2*u) for i in types for f in range(b))
    split = [window((0,1),v//4,shift) for shift in range(u)]
    assert set(w.bit_count() for w in split)=={v*b}
    zp = set().union(*(set(subsets(w)) for w in split))
    zm = set().union(*(set(subsets(window((i,),wide//2,shift))) for i in (2,3) for shift in range(u)))
    B = 1 << (v*b)
    def used(h,i):
        return sum(bool(h & fw) for fw in frame[i])
    def in_half(h):
        return any((h & ~side)==0 for group in halves for side in group)
    holes_plus = {h for h in zp if used(h,0)+used(h,1)<=b or in_half(h)}
    holes_minus = {h for h in zm if used(h,2)+used(h,3)<=b//2 or in_half(h)}
    pos = lambda family:{full ^ h for h in family}
    main = []
    add = []
    for arm in (0,1):
        lower = [b//2,(b+1)//2,(b+1)//2,(b+1)//2]
        if arm: lower[0],lower[1]=lower[1],lower[0]
        main.append({sum(sum(xs) for xs in tuple_) for tuple_ in product(
            *[[c for k in range(low,b+1) for c in combinations(fs,k)] for fs,low in zip(frame,lower)])})
        add.append({h for i in (arm,2+arm) for side in halves[i] for h in subsets(side) if h.bit_count()<=2})
    mixed = {x|y for x,y in product(*main)}
    short = {h for group in halves for side in group for h in subsets(side) if
             any(h & ~sum(frame[i])==0 and used(h,i)<=b//2 for i in range(4))}
    high = mixed | pos(short|holes_minus|holes_plus)
    tags=[((1<<t)-1)<<(j*t) for j in range(4)]
    left,right=tags[0]|tags[1],tags[2]|tags[3]
    vp,vm=tags[0]|tags[2],tags[1]|tags[3]
    tag_full=vp|vm
    table={tag_full:high}
    for arm,tag in enumerate((left,right)):
        table[tag|vp]=pos(holes_plus)
        table[tag|vm]=pos(holes_minus)
    for i in range(4*t):
        bit=1<<i
        if bit&vp:
            other=right if bit&left else left
            table[tag_full^bit]={full}
            table[(other|vp)^bit]=pos(holes_plus)
    L,W=len(holes_plus),len(holes_minus)
    height=sum(map(len,table.values()))
    for i in range(4*t):
        misses=sum(len(S) for tag,S in table.items() if not tag & (1<<i))
        assert misses==(1+L+W if vp & (1<<i) else L+t*L)
    for i in range(4*t):
        bit=1<<i
        if bit&vp:table[vp^bit]=pos(subsets(split[(i%t)%u]))
    table[vp]=pos(zp)
    np=2*t*B+len(zp)
    target=np-B+(L+t*L)-(1+L+W)
    # Test the counting identity also outside the asymptotically small-height
    # regime. The finite selector needs only a downset here.
    assert 0<target<=len(zm), (target,len(zm))
    holes=set(sorted(zm,key=lambda x:(x.bit_count(),x))[:target])
    table[vm]=pos(holes)
    for arm,tag in enumerate((left,right)):
        table[tag]=main[arm]|pos(add[arm])
    for tag,S in table.items():
        for tag2,T in table.items():
            if tag2>tag:continue
            # Each row already contains the bitwise AND of its entire table.
            mustS=reduce(and_,S)
            mustT=reduce(and_,T)
            assert all(x|y in table[tag|tag2] for x in {r|mustT for r in S}
                       for y in {r|mustS for r in T})
    m=sum(map(len,table.values()))
    delta=target-np+2*B+2*(1+L+W)-height
    assert len(table[left])==len(table[right])
    assert all(m-2*sum(len(S) for tag,S in table.items() if tag & (1<<i))==delta for i in range(4*t))
    for i in range(t):
        for j in range(3*t,4*t):
            D=[S for tag,S in table.items() if not tag&((1<<i)|(1<<j))]
            assert len(D)==1 and len(D[0])==B and D[0]==pos(subsets(split[i%u]))
    # All subsets inside each half: count independent observed window bits.
    w=split[0]
    for i,side in product((0,1),range(2)):
        half=halves[i][side]
        for read in subsets(half):
            projection={x & read for x in table[vp^1]}
            assert len(projection)==1 << ((w & read).bit_count())
            assert (w&read).bit_count()>=read.bit_count()-(u-v//4)*b
    print('split-window table b,u,t',b,u,t,'cells',len(table),'rows',m,'cell joins checked',
          len(table)*(len(table)+1)//2,'L,W,height',L,W,height,'B,Nplus,z',B,np,target,
          'tag deficit',delta,'diagonal windows',t*t)
    check_projected_scores(table, main, frame, u, b, t)


def constants():
    # Illustrative parameter arithmetic; Q and the entropy are numeric inputs,
    # not an example of a compressed alphabet.
    for p, u, v, tau, vp, e, eta in [(1024,1025,688,4,704,F(1,128),F(1,64)),
                                     (4096,4097,2720,8,2760,F(1,256),F(1,128))]:
        assert 2+tau+(1+e)*v/2<v and 1+(F(1,2)+e)*u<v
        assert v+tau<vp<2*u and 1+(F(1,2)+e)*vp<v and v+tau<p
        assert 0<u-p<eta*v/2
        print('parameter margins P,u,v,tau,split upper gap, visible exponent',p,u,v,tau,
              v-(2+tau+(1+e)*v/2),F(1,4)-F(u-p,v))

if __name__=='__main__':
    test_assembly(1,4,4)
    test_assembly(2)
    constants()
