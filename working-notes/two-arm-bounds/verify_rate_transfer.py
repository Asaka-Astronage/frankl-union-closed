"""Exact finite checks for the rate-preserving private-trace construction."""
from fractions import Fraction
from functools import reduce
from itertools import combinations, product
from math import comb
from operator import and_


def subsets(mask):
    part = mask
    while True:
        yield part
        if part == 0:
            return
        part = (part - 1) & mask


def compressed_image(xs, ys):
    a = reduce(and_, xs)
    b = reduce(and_, ys)
    return {x | y for x in {v | b for v in xs} for y in {w | a for w in ys}}


def tag_model(t, b, u, window_width, wide_width, saturation, single_window=False):
    # Four logical coordinates: a low/high pair, and a second near-fair pair.
    d = 4
    olddim = 2*u*d*b
    oldfull = (1 << olddim)-1
    width = window_width
    frame = [[((1 << (2*u))-1) << (2*u*(i*b+f)) for f in range(b)]
             for i in range(d)]
    type_masks = [sum(row) for row in frame]
    half_masks = [[sum(((1<<u)-1) << (2*u*(i*b+f)+j*u) for f in range(b))
                   for j in (0,1)] for i in range(d)]
    def windows(i, w):
        for shift in range(u):
            bits = sum(1<<((shift+j)%u) for j in range(w//2))
            yield sum((bits | bits<<u) << (2*u*(i*b+f)) for f in range(b))
    def window_holes(i,w):
        return set().union(*(set(subsets(W)) for W in windows(i,w)))
    def cut(holes,i,limit,half):
        return {h for h in holes if sum(bool(h&v) for v in frame[i])<=limit or
                (half and any(h&~mask == 0 for mask in half_masks[i]))}
    def oldpos(holes):
        return {oldfull ^ h for h in holes}
    def ordinary(mins):
        options = [[sum(cols) for z in range(low,b+1) for cols in combinations(row,z)]
                   for row,low in zip(frame,mins)]
        return {sum(v) for v in product(*options)}
    lo,hi,fair = b//2, b//2+1, (b+1)//2
    first = ordinary([lo,hi,fair,fair])
    second = ordinary([hi,lo,fair,fair])
    cross = compressed_image(first,second)
    X = [window_holes(i,width) for i in (0,1)]
    Y = [window_holes(i,wide_width) for i in (2,3)]
    assert len(X[0])==len(X[1])
    B = (1 << (width*b)) if single_window else len(X[0])
    if single_window:
        assert t%u==0
    fast = [cut(X[i],i,b-hi,False) for i in (0,1)]
    slow = [cut(X[i],i,b-lo,True) for i in (0,1)]
    wide = cut(Y[0],2,b-fair,True)|cut(Y[1],3,b-fair,True)
    elbows = [slow[i]|fast[1-i] for i in (0,1)]
    G,L,W = len(elbows[0]),len(fast[0]),len(wide)
    assert G==len(elbows[1]) and L==len(fast[1])
    # Input horizontal slider holes are chosen independently of all high tables.
    extra_old = set().union(*(set(subsets(h)) for pair in half_masks for h in pair))
    short_old = {h for h in extra_old if any(h&~type_masks[i] == 0 and
                  sum(bool(h&f) for f in frame[i])<=b-min(hi,fair) for i in range(d))}
    full_high = cross|oldpos(short_old|wide|elbows[0]|elbows[1])
    cell=[((1<<t)-1)<<(t*i) for i in range(4)]
    htag=[cell[0]|cell[1],cell[2]|cell[3]]
    vtag=[cell[0]|cell[2],cell[1]|cell[3]]
    alltags=vtag[0]|vtag[1]
    pop = {}
    pop[alltags] = full_high
    for i in (0,1):
        pop[htag[i]|vtag[0]]=oldpos(elbows[i])
        pop[htag[i]|vtag[1]]=oldpos(wide)
    for tag in range(4*t):
        bit=1<<tag
        if bit&vtag[0]:
            i=int(bool(bit&htag[1]))
            pop[alltags^bit]={oldfull}
            pop[(htag[1-i]|vtag[0])^bit]=oldpos(fast[i])
    height = sum(map(len,pop.values()))
    assert height == len(full_high)+2*t+2*G+2*t*L+2*W
    up,um=1+L+W,G+t*L
    for tag in range(4*t):
        bit=1<<tag
        assert sum(len(rows) for k,rows in pop.items() if not k&bit)==(up if vtag[0]&bit else um)
    for tag in range(4*t):
        bit=1<<tag
        if bit&vtag[0]:
            i=int(bool(bit&htag[1]))
            holes=X[i]
            if single_window:
                selected=list(windows(i,width))[(tag%t)%u]
                holes=set(subsets(selected))
            pop[vtag[0]^bit]=oldpos(holes)
    pop[vtag[0]]=oldpos(X[0]|X[1])
    Nplus=2*t*B+2*len(X[0])-1
    z0=Nplus-B+um-up
    # Pick the whole small symmetry orbit that fits, in increasing size.
    def transform(h,which):
        img=0
        for i,f,side,j in product(range(d),range(b),range(2),range(u)):
            pos=2*u*(i*b+f)+u*side+j
            if h & (1<<pos):
                ni,nf,ns,nj=i,f,side,j
                if which==0: nf=(f+1)%b
                if which==1: nj=(j+1)%u
                if which==2: ns=1-side
                if which==3: ni=i^1
                img |= 1<<(2*u*(ni*b+nf)+u*ns+nj)
        return img
    remaining=Y[0]|Y[1]
    assert 1<=z0<=len(remaining), (z0,len(remaining))
    selection=set()
    for h in sorted(remaining,key=lambda s:(s.bit_count(),s)):
        if h in selection: continue
        orbit={h}
        frontier=[h]
        while frontier:
            now=frontier.pop()
            for gen in range(4):
                nxt=transform(now,gen)
                if nxt not in orbit:
                    orbit.add(nxt)
                    frontier.append(nxt)
        assert len(orbit)<=4*u*b and orbit<=remaining
        if len(selection)+len(orbit)>z0: break
        selection |= orbit
    z=len(selection)
    assert 0<=z0-z<4*u*b
    pop[vtag[1]]=oldpos(selection)
    for i,ordinary_rows in enumerate((first,second)):
        aux={h for j in (i,i+2) for side in (0,1) for h in subsets(half_masks[j][side])
             if h.bit_count()<=saturation}
        pop[htag[i]]=ordinary_rows|oldpos(aux)
    assert len(pop[htag[0]])==len(pop[htag[1]])
    # Every pair of tag fibres, all OR outputs on the physical old bits.
    keys=list(pop)
    for ix,k in enumerate(keys):
        for l in keys[:ix+1]:
            image=compressed_image(pop[k],pop[l])
            assert image <= pop[k|l], (k,l,k|l,len(image-pop[k|l]))
    count=sum(map(len,pop.values()))
    ds=[z-Nplus+2*B+2*up-height,Nplus-z+2*um-height]
    for k in range(4*t):
        bit=1<<k
        assert count-2*sum(len(rows) for s,rows in pop.items() if s&bit)==ds[0 if vtag[0]&bit else 1]
    assert ds[0]-ds[1]==2*(z-z0)
    deg=[sum(sum(bool(x & (1<<p)) for x in v) for v in pop.values()) for p in range(olddim)]
    for row in frame:
        bits=[p for p in range(olddim) if type_masks[frame.index(row)] & (1<<p)]
        assert len({deg[p] for p in bits})==1
    assert deg[0]==deg[2*u*b] and deg[2*u*2*b]==deg[2*u*3*b]
    print('exact fibres: t,b,u,v,vprime,slider-cap',t,b,u,width,wide_width,saturation,
          'm,B,z/target,H,M,deficits',len(first),B,(z,z0),height,count,ds)
    if single_window:
        diagonals=0
        for i in range(4*t):
            for j in range(i+1,4*t):
                if (i//t) ^ (j//t) != 3:
                    continue
                coords=(1<<i)|(1<<j)
                zero=[(tag,rows) for tag,rows in pop.items() if not tag&coords]
                assert len(zero)==1
                _,rows=zero[0]
                holes={oldfull^x for x in rows}
                maximum=max(holes,key=int.bit_count)
                assert maximum.bit_count()==width*b and holes==set(subsets(maximum))
                diagonals+=1
        assert diagonals==2*t*t
        print('opposite diagonal zero fibres are full cubes: pairs / cube dimension / rows',
              diagonals,width*b,B)
    # Partition each vertical phase by the type of its missing old block.
    # Each arm receives all high fibres and the two empty-hole vertical rows.
    arms=[{},{}]
    for tag,rows in pop.items():
        if tag in htag:
            arms[htag.index(tag)][tag]=rows
        elif tag in vtag:
            phase=vtag.index(tag)
            for side in (0,1):
                selector=type_masks[2*phase+side]
                arms[side][tag]={v for v in rows if (oldfull^v)&~selector==0}
        elif (tag & ~vtag[0])==0:
            missing=vtag[0]^tag
            assert missing.bit_count()==1
            side=int(bool(missing&htag[1]))
            arms[side][tag]=rows
        else:
            for side in (0,1):arms[side][tag]=rows
    mside=[sum(map(len,a.values())) for a in arms]
    overlap={k:arms[0][k]&arms[1][k] for k in arms[0].keys()&arms[1].keys()}
    csize=sum(map(len,overlap.values()))
    assert mside[0]==mside[1] and csize==height+2 and count+csize==sum(mside)
    for i,j in ((0,0),(1,1),(0,1)):
        target=arms[i] if i==j else overlap
        for a,aa in arms[i].items():
            for b_,bb in arms[j].items():
                assert compressed_image(aa,bb)<=target[a|b_]
    print('mutually absorbing halves: common m, intersection, original union',
          mside[0],csize,count)


def pooled(F,A,B,d):
    full=(1<<d)-1
    assert A<=F and B<=F
    overlap=A&B
    symbols=[A,B]+[{x} for x in F-(A|B)]+[{full^x} for x in overlap]
    S=sum(map(len,symbols))
    assert S==len(F)+2*len(overlap)
    for i in range(d):
        deg=sum(bool(x&(1<<i)) for x in F)
        raw=sum(sum(bool(x&(1<<i)) for x in s) for s in symbols)
        assert raw==deg+len(overlap)
    # Independently split one of the auxiliary pools into two UC letter families.
    split=[{x for x in F if bool(x&1)==side} for side in (0,1)]
    split+=[{x} for z in overlap for x in (z,full^z)]
    assert sum(map(len,split))==S
    assert all(sum(sum(bool(x&(1<<i)) for x in s) for s in split)==
               sum(sum(bool(x&(1<<i)) for x in s) for s in symbols) for i in range(d))


def side_checks():
    subsets4=set(range(16))
    cases=0
    for filt in (subsets4,{x for x in subsets4 if x or False}, {0,1,2,3,7,15}):
        for i,j in combinations(range(4),2):
            A={x for x in filt if x&(1<<i)}
            B={x for x in filt if x&(1<<j)}
            pooled(filt,A,B,4)
            cases+=1
    print('row-pooling multiplicities and helper blocks',cases)
    # Exact coatom corrections for rational near-uniform input vectors.
    for dim in (4,10,100,200):
        target=Fraction(1,2)
        v=[Fraction(49,100)+Fraction(i,10**8*dim) for i in range(dim)]
        h=(target-min(v))/(1-min(v))
        gamma=[(1-h)*p+h-target for p in v]
        top=h-sum(gamma)
        assert top>=max(gamma) and min(gamma)>=0
        assert all((1-h)*p+top+sum(gamma)-g==target for p,g in zip(v,gamma))
    print('rational coatom-law repair: 4 dimensions')
    LB=Fraction(2750002,1000000)
    assert LB*Fraction(12,11)>3
    print('critical exponent test',LB*Fraction(12,11),'excess',LB*Fraction(12,11)-3)


if __name__=='__main__':
    side_checks()
    for t,b,cap in ((2,2,0),(3,2,1),(2,2,4),(2,3,2)):
        tag_model(t,b,2,2,4,cap)
    for t,b,cap in ((2,2,0),(4,2,1),(2,3,2)):
        tag_model(t,b,2,2,4,cap,single_window=True)
