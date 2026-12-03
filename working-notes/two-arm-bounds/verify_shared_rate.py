"""Exact images of finite Cartesian blocks for the shared-point extension."""
from functools import lru_cache
from itertools import combinations, product
from verify_rate_transfer import subsets

ZERO = frozenset([0])
D = 8
NW = D+1


def box(replacements=()):
    row = [ZERO]*NW
    for i, options in replacements:
        row[i] = frozenset(options)
    return tuple(row)


@lru_cache(maxsize=8192)
def meet(xs,ys):
    if xs == ZERO or ys == ZERO: return ZERO
    return frozenset(x & y for x in xs for y in ys)


def covered(query, targets):
    """Exact coverage of a box by a union of boxes, with a fast sufficient test."""
    @lru_cache(maxsize=None)
    def step(i,indices):
        if not indices: return False
        if i==NW: return True
        if any(all(query[j]<=targets[k][j] for j in range(i,NW)) for k in indices):
            return True
        signatures={tuple(k for k in indices if value in targets[k][i]) for value in query[i]}
        return all(step(i+1,cand) for cand in signatures)
    return step(0,tuple(range(len(targets))))


def cards(fibre):
    """Counts distinct physical rows in the union, even for overlapping boxes."""
    boxes=tuple(fibre)
    @lru_cache(maxsize=None)
    def count(i,indices):
        if i==NW: return int(bool(indices))
        candidates=set().union(*(boxes[k][i] for k in indices))
        return sum(count(i+1,tuple(k for k in indices if v in boxes[k][i]))
                   for v in candidates)
    return count(0,tuple(range(len(boxes))))


def build(t=2, u=3, b=2, target_colours=17, slider_degree=2, shade=False):
    # Old coordinates are arranged in exchanged pairs (j, k, r, p').
    # Options throughout are physical hole masks inside each type.
    frames=[((1<<(2*u))-1) << (f*2*u) for f in range(b)]
    halves=[sum(((1<<u)-1) << (f*2*u+z*u) for f in range(b)) for z in (0,1)]
    def Z(width):
        masks=[]
        for shift in range(u):
            a=sum(1<<((shift+i)%u) for i in range(width//2))
            mask=sum((a+(a<<u)) << (f*2*u) for f in range(b))
            masks.extend(subsets(mask))
        return set(masks)
    @lru_cache(maxsize=None)
    def transform(x,shift,rotate,flip):
        ans=0
        for f,z,j in product(range(b),range(2),range(u)):
            if x & (1<<(2*u*f+z*u+j)):
                ans|=1<<(2*u*((f+shift)%b)+(z^flip)*u+(j+rotate)%u)
        return ans
    def select(candidates,target,twins=False):
        # For twin disjoint types the zero is shared and other rows are paired.
        chosen=set()
        for seed in sorted(candidates,key=lambda a:(a.bit_count(),a)):
            if seed in chosen: continue
            orbit={transform(seed,f,j,z) for f,j,z in product(range(b),range(u),range(2))}
            assert orbit<=candidates
            projected=len(chosen)+len(orbit)
            if (2*projected-1 if twins else projected)>target: break
            chosen|=orbit
        assert chosen
        return chosen
    one_frame=[(1<<a)|(1<<(u+c)) for a,c in product(range(u),repeat=2)]
    all_colours={sum(c << (f*2*u) for f,c in enumerate(choices))
                 for choices in product(one_frame,repeat=b)}
    colours=sorted(select(all_colours,target_colours))
    S=len(colours)
    s=2*(S//8)
    assert s>=2
    W=(1<<S)-1
    sig=set(colours)
    down=set().union(*(set(subsets(v)) for v in sig))
    neutral=down-sig
    # Rows on ordinary arms, closed under actual union on physical bits.
    # Low coordinates miss up to one full frame; high coordinates miss none.
    low=(0,2,3,4,6,5) if shade else (0,2,3,4,6)
    ordinary=[[0]*D]
    for f in range(b):
        masks=[0]*D
        for i in low: masks[i]=frames[(f+(i==3))%b]
        ordinary.append(masks)
    orig0={tuple(v) for v in ordinary}
    orig1={tuple(x[i^1] for i in range(D)) for x in orig0}
    assert all(tuple(a&b for a,b in zip(x,y)) in orig0 for x in orig0 for y in orig0)
    original_cross={tuple(a&b for a,b in zip(x,y)) for x in orig0 for y in orig1}
    X,Y=Z(2),Z(4)
    B=len(X)
    def bounded(options,lim,half=False):
        return frozenset(x for x in options if sum(bool(x&f) for f in frames)<=lim or
                         (half and any(x&~h==0 for h in halves)))
    def single(i,options): return box([(i,options)])
    fast=bounded(X,0)
    slow=bounded(X,1,True)
    fair=bounded(Y,1,True)
    fh=bounded(set().union(*(set(subsets(h)) for h in halves)),1)
    cell=[((1<<t)-1)<<(t*i) for i in range(4)]
    rows=[cell[0]|cell[1],cell[2]|cell[3]]
    cols=[cell[0]|cell[2],cell[1]|cell[3]]
    tags=rows[0]|rows[1]
    # Begin with high fibres, using physical W holes as an additional factor.
    F={tags:{box([(i,[x[i]]) for i in range(D)]) for x in original_cross}}
    for i in range(D): F[tags].add(single(i,fh))
    for i in (0,1):
        e={single(i,slow),single(1-i,fast)}
        F[rows[i]|cols[0]]=e
        F[tags]|=e
        F[rows[i]|cols[1]]={single(2,fair),single(3,fair)}
        F[tags]|=F[rows[i]|cols[1]]
    # In these examples the opposite ordinary row contains the marked type in
    # every frame, so the only surviving signature or payload hole is zero.
    vispat=bounded(down,1 if shade else 0)
    vis=2*len(vispat)-1
    for i in (4,5):
        F[tags].add(box([(i,vispat),(D,[0]+[1<<x for x in range(S)])]))
    for j in range(4*t):
        bit=1<<j
        if bit&cols[0]:
            i=int(bool(bit&rows[1]))
            F[tags^bit]={box()}
            F[(rows[1-i]|cols[0])^bit]={single(i,fast)}
    H=sum(cards(v) for v in F.values())
    G,L,w=cards(F[rows[0]|cols[0]]),len(fast),cards(F[rows[0]|cols[1]])
    up,um=1+L+w,G+t*L
    for j in range(4*t):
        bit=1<<j
        assert sum(cards(f) for key,f in F.items() if not key&bit)==(up if bit&cols[0] else um)
    for j in range(4*t):
        bit=1<<j
        if bit&cols[0]:
            i=int(bool(bit&rows[1]))
            F[cols[0]^bit]={single(i,X)}
    F[cols[0]]={single(0,X),single(1,X)}
    np=(2*t+2)*B-1
    zgoal=np-B+um-up
    zhalf=select(Y,zgoal,True)
    z=2*len(zhalf)-1
    F[cols[1]]={single(2,zhalf),single(3,zhalf)}
    V=np+z
    deficit=(z-np+2*B+2*up-H,np-z+2*um-H)
    target=max(deficit)
    ygoal=(target+1+V-2*vis+H)//2-2
    payload=select(Y,ygoal)
    assert 0<=ygoal-len(payload)<2*u*b
    for i,orig in enumerate((orig0,orig1)):
        common=0 if i==0 else W
        F[rows[i]]={box([(j,[x[j]]) for j in range(D)]+[(D,[common])]) for x in orig}
        for j in range(i,D,2):
            sq={x for h in halves for x in subsets(h) if x.bit_count()<=slider_degree}
            F[rows[i]].add(box([(j,sq),(D,[common])]))
    F[rows[1]].add(box())  # rare right top containing all W
    F[rows[0]].add(single(D,[1]))  # equalizing left member
    F[rows[1]].add(box([(5,down),(7,payload),(D,[W])]))
    F[rows[0]].add(box([(4,neutral),(6,payload)]))
    for x,c in enumerate(colours):
        F[rows[0]].add(box([(4,[c]),(6,payload),(D,[1<<x])]))
    populations={key:cards(v) for key,v in F.items()}
    assert populations[rows[0]]==populations[rows[1]]
    total=sum(populations.values())
    # Every pair of boxes has its exact coordinatewise meet covered by target.
    images=0
    keys=list(F)
    for pos,k in enumerate(keys):
        for l in keys[:pos+1]:
            allowed=tuple(F[k|l])
            for h in F[k]:
                for g in F[l]:
                    query=tuple(meet(a,b) for a,b in zip(h,g))
                    assert covered(query,allowed), (k,l,k|l,query)
                    images+=1
    for j in range(4*t):
        bit=1<<j
        excluded=sum(c for key,c in populations.items() if not key&bit)
        assert 2*excluded-total==deficit[0 if bit&cols[0] else 1]
    def num_missing(key,i,bit):
        sub=[]
        for record in F[key]:
            opts=frozenset(h for h in record[i] if h&bit)
            if opts: sub.append(record[:i]+(opts,)+record[i+1:])
        return cards(sub)
    predicted=2*len(payload)-1-V+2*vis-H
    for x in range(S):
        actual=2*sum(num_missing(key,D,1<<x) for key in F)-total
        assert actual==predicted+(1 if x==0 else -1)
        assert 0<=target-actual<=4*u*b+8
    for i in range(D):
        degs={sum(num_missing(key,i,1<<j) for key in F) for j in range(2*u*b)}
        assert len(degs)==1
        if i%2: assert degs==lastdegs
        lastdegs=degs
    physical=[]
    for block in range(4):
        physical.extend([s//2 if block<2 else 3*s//2]*2+[s]*(t-2))
    sizes=[sum(n for j,n in enumerate(physical) if key&(1<<j)) for key in rows+cols]
    assert sizes==[2*t*s-2*s,2*t*s+2*s,2*t*s,2*t*s]
    print('shared model t,b,S,s,down,payload',t,b,S,s,len(down),len(payload),
          'z/target,ygoal',z,zgoal,ygoal,'rows,H,tested exact box pairs',total,H,images,
          'visible old patterns',vis,'tag deficits',deficit,'W deficits',(predicted+1,predicted-1))


if __name__=='__main__':
    build()
    build(t=3,target_colours=24,slider_degree=1)
    build(t=4,target_colours=46,slider_degree=2,shade=True)
