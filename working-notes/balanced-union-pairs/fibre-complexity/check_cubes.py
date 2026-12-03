"""Directly form Boolean subsemilattices and test adversarial deletions of generators."""
from check_information import Counter, bits, closed_families, groups, product, shattered, submasks
from functools import cache


@cache
def kits(f,central,d):
    available=set(f)
    found=[]
    for _ in range(len(f)//d):
        s=next((s for s in submasks(central) if s.bit_count()==d and shattered(tuple(sorted(available)),s)),None)
        if s is None:
            break
        chosen=tuple((i,min(x for x in available if x&s==i)) for i in bits(s))
        found.append(chosen)
        available.difference_update(x for _,x in chosen)
    return tuple(found)


@cache
def verify_one(f,central,d,z):
    systems=kits(f,central,d)
    if not systems:
        return None
    rows=[]; active=[]
    for kit in systems:
        visible=[(i,x) for i,x in kit if not z&i]
        alive=0
        for i,x in kit:
            index=len(rows)
            assert x not in rows
            rows.append(x)
            if not z&i:
                alive|=1<<index
        active.append(alive)
        cube={0:z}
        for i,x in visible:
            cube.update({pattern|i:w|x for pattern,w in list(cube.items())})
        assert len(set(cube.values()))==1<<len(visible)
        assert all(x in {z}|{z|u for u in f} for x in cube.values())
        assert all(cube[i|j]==u|v for i,u in cube.items() for j,v in cube.items())
    best=max(m.bit_count() for m in active)
    # Enumerate every subset of reserved rows deleted, even when several kits occur.
    costs=[len(rows)+1]*(best+1)
    for erased in range(1<<len(rows)):
        result=max((m&~erased).bit_count() for m in active)
        costs[result]=min(costs[result],erased.bit_count())
    for r in range(1,best+1):
        assert min(costs[:r])==sum(max(0,m.bit_count()-r+1) for m in active)
    return len(systems),best,(best>=1 and min(costs[:1])>=2),1<<len(rows)


def small(n):
    fam=list(closed_families(n)); full=(1<<n)-1; out=Counter()
    for a,b in product(fam,repeat=2):
        for threshold in (0,1,2): # q_A,q_B respectively >= 0, 1/4, 1/2
            central=sum(i for i in bits(full) if all(4*sum(not x&i for x in side)>=threshold*len(side)
                                                     for side in (a,b)))
            j={x|y for x,y in product(a,b)}
            for d in (1,2,3):
                for side in (a,b):
                    for z in j:
                        result=verify_one(side,central,d,z)
                        if result:
                            count,best,resilient,tests=result
                            out["root and system checks"]+=1
                            out["at least two disjoint systems"]+=count>=2
                            out["rank ≥ 2 at root"]+=best>=2
                            out["positive rank after every one-row deletion"]+=resilient
                            out["deletion masks with multiplicity"]+=tests
    print("cubes",n,len(fam)**2,dict(out),flush=True)


@cache
def transfer_group(group,z,p,full):
    s=max((m for m in submasks(full^p) if shattered(group,m)),
          key=lambda m:(m.bit_count(),m))
    survivors=s&~z
    generators={i:min(x for x in group if x&s==i) for i in bits(survivors)}
    for i,x in generators.items():
        w=z|x
        reachable={w}
        for j,y in generators.items():
            if i!=j:
                reachable|={v|y for v in reachable}
        assert len(reachable)==1<<(survivors.bit_count()-1)
        assert {v&p for v in reachable}=={w&p}
        assert reachable<={z|x for x in group}
    return len(generators)


def triple(n):
    full=(1<<n)-1
    fam=list(closed_families(n))
    out=Counter()
    for a,b in product(fam,repeat=2):
        for x,y in product(a,b):
            z=x|y
            for p in bits(full):
                for g in groups(a,p):
                    num=transfer_group(g,z,p,full)
                    out["fibre and independent root"]+=1
                    out["eligible third rows"]+=num
                    out["third rows with further positive rank"]+=num*(num>=2)
    print("three inputs",n,dict(out),flush=True)


def barrier():
    a=(5,6,7,11,15,127); b=(56,80,96,112,120,127); tag=8
    j={x|y for x,y in product(a,b)}
    print("balanced witness",len(a),len(b),len(j),
          [sum(bool(x&i) for x in (*a,*b)) for i in bits(127)])
    minimal={x for x in j if not any(y!=x and y&x==y for y in j)}
    special=(61,91,59)
    assert set(special)<=minimal
    class_of={s:{(x&tag,y&tag) for x,y in product(a,b) if x|y==s} for s in special}
    assert list(class_of.values())==[{(0,8)},{(8,0)},{(8,8)}]
    for r in (1,2,3):
        seeds=set(product(special,repeat=r))
        classes={tuple(next(iter(class_of[s])) for s in z) for z in seeds}
        assert len(classes)==len(seeds)==3**r
        print("all-on trace",r,"necessary and sufficient classes",len(classes))
    # The earlier two chains: a seed 0 alone generates the full mixed support.
    a0=(0,1,3,7); b0=(0,4,6,7)
    target={x|y for x,y in product(a0,b0)}
    classes={}
    for x,y in product(a0,b0):
        classes.setdefault((x&2,y&2),set()).add(x|y)
    assert sum(max(len(g) for (u,v),g in classes.items() if u|v==z) for z in (0,2))==6
    assert len(target)==7 and 0 in classes[0,0]
    print("round 13 pair: largest classes 6, after arm additions 7")
    # A different exactly balanced pair. The free point switches when bit 4 changes.
    ca=(2,3,5,7,27,31)
    cb=(0,12,16,24,28,31)
    assert all(sum(bool(x&i) for x in (*ca,*cb))==6 for i in bits(31))
    assert all({x|y for x,y in product(f,repeat=2)}==set(f) for f in (ca,cb))
    aa0=[x for x in ca if not x&4]; aa1=[x for x in ca if x&4]
    assert {x&3 for x in aa0}=={2,3} and {x&3 for x in aa1}=={1,3}
    assert {(x|y)&3 for x,y in product(aa0,aa1)}=={3}
    j0={x|y for x,y in product(ca,cb)}
    assert len(j0)==16
    matched=[]
    for word,group,axis in ((0,aa0,1),(4,aa1,2)):
        other=[y for y in cb if y&4==word]
        miss=sum(not y&axis for y in other)
        matched.append((len(other),miss,len({x|y for x,y in product(group,other)})))
    assert matched==[(3,3,6),(3,2,4)]
    print("switching witness: all degrees 6, mixed size",len(j0),
          "(right fibre size, missing free axis, mixed size) by word",matched)
    # R12's first model. Explicit physical translated arms at the base values u=1,2,3.
    for u in (1,2,3):
        pp=(1<<(2*u))-1
        l=((1<<u)-1)<<(2*u); r=l<<u; k=l|r
        aa=[p|l|v for p,v in product(submasks(pp),submasks(r))]
        bb=[p|r|v for p,v in product(submasks(pp),submasks(l))]
        hh=set(p|k for p in submasks(pp))
        assert {x|y for x,y in product(aa,bb)}==hh
        pairs=Counter(x|y for x,y in product(aa,bb))
        for z in hh:
            cap=1<<(pp&~z).bit_count()
            for side in (aa,bb):
                ct=Counter(z|x for x in side)
                assert set(ct)=={s for s in hh if s&z==z}
                assert len(ct)==cap and set(ct.values())=={len(side)//cap}
        mean=sum(v*(pp&~z).bit_count() for z,v in pairs.items())/len(aa)**2
        assert mean==u/2
        print("R12 model",u,"a",len(aa),"h",len(hh),"mean exposed rank",mean)


if __name__=="__main__":
    for n in (1,2,3):
        small(n)
        triple(n)
    barrier()
