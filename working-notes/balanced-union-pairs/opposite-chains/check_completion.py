"""Exact checks of the high-rank completion, its mixture, and tagged level sets."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial, lcm, log2, prod
from pathlib import Path
import sys

WORK = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(WORK / "projection-fibres"))
from check_projection import closed_families


def prefix(n, q, word, mirror=False):
    block = (1 << (q-1))-1
    out = 0
    for j,k in enumerate(word):
        run = block ^ ((1 << (q-1-k))-1) if mirror else (1 << k)-1
        out |= run << (j*(q-1))
    return out


def high_size(r,s,letters):
    return sum(comb(r,k)*(letters-1)**k for k in range(s+1))


def small_completions():
    for n,r,q in [(1,2,3),(1,3,3),(1,2,4),(2,1,3),(2,1,4),(3,1,3)]:
        counts = Counter()
        full = (1 << n)-1
        for a in closed_families(n):
            for b in closed_families(n):
                if full not in a or full not in b:
                    continue
                j0=len({x|y for x,y in product(a,b)})
                for s in range(r+1):
                    hi = [z for z in product(range(q),repeat=n*r)
                          if sum(min(z[t*n:(t+1)*n])<q-1 for t in range(r))<=s]
                    assert len(hi)==high_size(r,s,q**n)
                    arms=[]
                    for f,mirror in ((a,False),(b,True)):
                        words={tuple((q-1)*((x>>i)&1) for x in row for i in range(n))
                               for row in product(f,repeat=r)} | set(hi)
                        fam={prefix(n,q,z,mirror) for z in words}
                        assert {x|y for x,y in product(fam,repeat=2)}==fam
                        arms.append(fam)
                        for choice in combinations(range(n*r), min(s,n*r)):
                            for vals in product(range(q),repeat=len(choice)):
                                z=[q-1]*(n*r)
                                for i,k in zip(choice,vals):
                                    z[i]=k
                                assert prefix(n,q,z,mirror) in fam
                                counts['top-face words']+=1
                        for tvals in product(range(1,q),repeat=n*r):
                            observed=Counter(tuple(k>=t for k,t in zip(w,tvals)) for w in words)
                            assert max(observed.values())<=1+len(hi)
                            counts['transversals']+=1
                    actual=len({x|y for x,y in product(*arms)})
                    assert actual<=j0**r+high_size(r,s,(1+comb(q,2))**n)
                    counts['pairs and cutoffs']+=1
        print('completion',n,r,q,dict(counts),flush=True)


def weighted():
    n=8
    full=(1<<n)-1
    f=sorted(set(range(1<<(n//2)))|{full^(1<<i) for i in range(n)}|{full})
    mass={x:100+x.bit_count() for x in f}
    mass[full]+=sum(mass.values())-sum(v*((x&1!=0)+(x&16!=0)) for x,v in mass.items())
    den=sum(mass.values())
    nu={x:F(mass[x],den) for x in f}
    for i in range(4):
        assert sum(w*((x>>i&1)+(x>>(i+4)&1)) for x,w in nu.items())==1
    print('reference n, rows, masses, top',n,len(f),den,nu[full])
    check_type_layers(n,nu,8,3,1)
    for r,q,s in [(32,3,1),(64,4,2),(128,16,3)]:
        delta=F(1,10000*r)
        mu=dict(nu)
        mu[full]-=n*delta
        for i in range(n):
            mu[full^(1<<i)]+=delta
        assert all(mu[x]<mu[y] for x,y in combinations(f,2) if x|y==y)
        top=mu[full]
        def tail(slots, first=0):
            return 1-sum(comb(slots,k)*top**(slots-k)*(1-top)**k for k in range(s-first+1))
        bulk=tail(r)
        kappa=tail(r-1,1)/bulk
        alpha=2-(1+2*delta)*kappa
        tsize=high_size(r,s,q**n)
        # For a prescribed non-full coordinate value there are q**(n-1)
        # possible words in its slot, all necessarily non-full.
        beta=F(q**(n-1)*high_size(r-1,s-1,q**n), tsize)
        hi=2-q*beta
        lam=(1-alpha)/(hi-alpha)
        assert 0<lam<1 and lam/tsize>(1-lam)*top**r/bulk
        for i in range(n):
            other=(i+n//2)%n
            for threshold in range(1,q):
                combined=F()
                for bit,t in ((i,threshold),(other,q-threshold)):
                    # Direct conditioning on the first physical symbol.
                    pold=sum(w*(tail(r-1,int(x!=full)) if x>>bit&1 else 0)
                             for x,w in mu.items())/bulk
                    combined+=(1-lam)*pold + lam*(1-t*beta)
                assert combined==1
        print('weights r,q,s',r,q,s,'high rows',tsize,'lambda',float(lam),
              'log2(high atom / bulk upper bound)', round(log2(lam/tsize)-log2((1-lam)*top**r/bulk),4))


def check_type_layers(n,nu,r,q,s):
    """Build every superlevel-set size and point degree by multinomial type."""
    full=(1<<n)-1
    delta=F(1,10000*r)
    mu=dict(nu)
    mu[full]-=n*delta
    for i in range(n):
        mu[full^(1<<i)]+=delta
    # Group by both probability and whether a letter is the entire slot.
    letters={}
    for x,p in mu.items():
        letters.setdefault((p,x==full),[]).append(x)
    classes=list(letters)
    table={}
    base_arity=len(classes)
    def walk(k,left,multiplicities):
        if k==base_arity-1:
            yield multiplicities+(left,)
        else:
            for v in range(left+1):
                yield from walk(k+1,left-v,multiplicities+(v,))
    for typ in walk(0,r,()):
        if sum(t for t,(_,top) in zip(typ,classes) if not top)<=s:
            continue
        num=factorial(r)//prod(factorial(t) for t in typ)
        num*=prod(len(letters[key])**t for key,t in zip(classes,typ))
        w=prod(key[0]**t for key,t in zip(classes,typ))
        rec=table.setdefault(w,[0,0,0])
        rec[0]+=num
        for j,bit in enumerate((1,1<<(n//2)),1):
            degree=num*sum(F(t*sum(bool(x&bit) for x in letters[key]),r*len(letters[key]))
                           for t,key in zip(typ,classes))
            assert degree.denominator==1
            rec[j]+=int(degree)
    bulk=sum(w*row[0] for w,row in table.items())
    # Both group orbits are constant by coordinate symmetry within a half.
    bmass=sum(w*(row[1]+row[2]) for w,row in table.items())/bulk
    size=high_size(r,s,q**n)
    beta=F(q**(n-1)*high_size(r-1,s-1,q**n),size)
    lam=(1-bmass)/(2-q*beta-bmass)
    low={(1-lam)*w/bulk:rec for w,rec in table.items()}
    wh=lam/size
    assert wh>max(low)
    for cut in range(1,q):
        # cumulative size and two physical degrees of each actual U_l
        high=[size,int(size*(1-cut*beta)),int(size*(1-(q-cut)*beta))]
        complete=dict(low)
        complete[wh]=high
        scalars=sorted(complete)
        cum=[0,0,0]
        avg=[F(),F()]
        B=0.
        layer_weights=[]
        for k in range(len(scalars)-1,-1,-1):
            w=scalars[k]
            cum=[a+b for a,b in zip(cum,complete[w])]
            v=(w-(scalars[k-1] if k else 0))*cum[0]
            layer_weights.append(v)
            B+=float(v)*log2(cum[0])
            for side in (0,1):
                avg[side]+=v*F(cum[1+side],cum[0])
        assert sum(layer_weights)==1 and sum(avg)==1
        H=sum(float(w*rec[0])*log2(1/w) for w,rec in complete.items())
        assert B<=H+1e-9 and H<=B+log2(len(complete))+1e-9
    print('all type layers n,r,q,s',n,r,q,s,'support',cum[0],'levels',len(scalars),
          'log2 common denominator',round(log2(lcm(*(v.denominator for v in layer_weights))),3),
          'B,H',round(B,6),round(H,6),flush=True)

def tagged():
    counts=Counter()
    for n in (1,2):
        full=(1<<n)-1
        for f in closed_families(n):
            for raw in product((1,2),repeat=len(f)):
                weight=dict(zip(f,raw))
                if any(weight[x]>weight[y] for x,y in product(f,repeat=2) if x|y==y):
                    continue
                levels=sorted(set(raw))
                layers=[tuple(x for x in f if weight[x]>=k) for k in levels]
                total=sum(raw)
                mix=[F((k-prev)*len(u),total) for k,prev,u in zip(levels,[0]+levels,layers)]
                R=lcm(*(v.denominator for v in mix))
                if R>4 or n*R+R-1>7:
                    continue
                names=[u for u,prob in zip(layers,mix) for _ in range(int(R*prob))]
                out=set()
                for j in range(R):
                    for vals in product(*(names[(i+j)%R] for i in range(R))):
                        out.add(sum(v<<(n*i) for i,v in enumerate(vals)) |
                                (((1<<j)-1) <<(n*R)))
                assert len(out)==R*prod(map(len,names))
                assert all(x|y in out for x,y in product(out,repeat=2))
                for i in range(n*R):
                    assert F(sum(x>>i&1 for x in out),len(out))==F(sum(weight[v] for v in f if v>>(i%n)&1),total)
                for k in range(1,R):
                    p=F(sum(x>>(n*R+k-1)&1 for x in out),len(out))
                    assert p==F(R-k,R)
                core=layers[-1]
                for j in range(R):
                    assert all(sum(v<<(n*i) for i,v in enumerate(vals)) | (((1<<j)-1)<<(n*R)) in out
                               for vals in product(core, repeat=R))
                counts['laws']+=1
                counts['nonconstant laws']+=len(levels)>1
    print('cyclic frame, <=7 physical points',dict(counts))


if __name__=='__main__':
    small_completions()
    weighted()
    tagged()
