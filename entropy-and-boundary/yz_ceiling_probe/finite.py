"""Independent small-cube evaluator. Integers store words, low bits are retained."""
from collections import defaultdict
from itertools import product
from math import fsum, log, prod
from intercept import LN2


def push(law, fn):
    out = defaultdict(float)
    for key, mass in law.items():
        if mass:
            out[fn(key)] += mass
    return dict(out)


def H(law):
    return -fsum(v*log(v) for v in law.values() if v)


def conditional(law, bit, pre):
    return H(push(law, lambda z:(bit(z), pre(z)))) - H(push(law, pre))


def binary(p):
    return H({0:p,1:1-p}) if 0<p<1 else 0.


def ce(law, ref):
    return -fsum(v*log(ref[z]) for z,v in law.items() if v)


def bit(x,i):
    return (x>>i)&1


def cells(law, fn):
    groups = defaultdict(dict)
    for x,v in law.items():
        groups[fn(x)][x]=v
    for group in groups.values():
        mass = fsum(group.values())
        yield mass,{x:v/mass for x,v in group.items()}


def add(out, law, mass):
    for x,v in law.items():
        out[x]+=mass*v


def power_union(law, j):
    out={0:1.}
    for _ in range(j):
        nxt=defaultdict(float)
        for x,p in out.items():
            for y,q in law.items():
                nxt[x|y]+=p*q
        out=nxt
    return out


def independent_union(xs):
    u=0
    for x in xs:
        u|=x
    return u


def masked(n, fractions):
    for colors in product(range(len(fractions)),repeat=n):
        yield colors,prod(fractions[c] for c in colors)


def trace_law(px, colors, k):
    first=sum(1<<i for i,c in enumerate(colors) if c==0)
    second=sum(1<<i for i,c in enumerate(colors) if c<=1)
    result=defaultdict(float)
    for mass,law in cells(px,lambda x:x&first):
        if k=="nested":
            branch=defaultdict(float)
            for pm,cell in cells(law,lambda x:x&second):
                add(branch,power_union(cell,2),pm)
            joined=power_union(branch,2)
        else:
            joined=power_union(law,k)
        add(result,joined,mass)
    return dict(result)


def channels(family, keep, base):
    vmask=(1<<keep)-1
    tuples={xs:1/len(family)**base for xs in product(family,repeat=base)}
    def counts(xs):
        return tuple(sum(bit(x,i) for x in xs) for i in range(keep))
    full=push(tuples,lambda xs:(counts(xs),independent_union(xs),xs[0]&vmask))
    G=push(full,lambda z:z[1]&vmask)
    rec=push(full,lambda z:(z[0],z[1]&~vmask,z[2]))
    return full,rec,G


def pooled(rec,keep,j,mode,theta):
    out=defaultdict(float)
    for mass,cell in cells(rec,lambda z:z[:2]):
        K=next(iter(cell))[0]
        arm=push(cell,lambda z:z[2])
        if mode=="both":
            out[K,sum(1<<i for i,k in enumerate(K) if k)]+=mass
        elif mode=="copy":
            for mask,pr in masked(keep,(theta,1-theta)):
                add(out,{(K,w):v for w,v in trace_law(arm,mask,j).items()},mass*pr)
        else:
            add(out,{(K,w):v for w,v in power_union(arm,j).items()},mass)
    return dict(out)


def one(family,keep,base,j,k,mode,cache,prices=(2.37,1.14),theta=.53):
    """Check a signed split with nonzero base, trace and orientation prices."""
    vmask=(1<<keep)-1
    V=tuple(range(keep))
    law={x:1/len(family) for x in family}
    px=push(law,lambda x:x&vmask)
    base_cache=cache.setdefault("base",{})
    if base not in base_cache:
        base_cache[base]=channels(family,keep,base)
    full,rec,G=base_cache[base]
    def fibre(out):
        return fsum(v*log(sum((x&vmask)==w for x in family)) for w,v in out.items())
    HE=log(len(family))-H(px)
    counts=push(full,lambda z:z[0])
    tcx=sum(binary(sum(v for x,v in px.items() if not bit(x,i))) for i in V)-H(px)
    tck=sum(H(push(counts,lambda K:K[i])) for i in V)-H(counts)
    pools=cache.setdefault("pools",{})
    if (base,j,mode) not in pools:
        pools[base,j,mode]=pooled(rec,keep,j,mode,theta)
    tab=pools[base,j,mode]
    U=push(tab,lambda z:z[1])
    ctu=sum(conditional(tab,lambda z:bit(z[1],i),lambda z:z[0]) for i in V)-H(tab)+H(counts)
    # Independent coefficient choice for b=3 and the hybrid. The identity allows any.
    eta=binary(2**-j)/LN2
    B,L=prices
    ext=B*(fibre(G)-HE)+fibre(U)-HE+eta*(base*tcx-tck)-ctu
    traces=cache.setdefault("traces",{})
    if k not in traces:
        fractions=(.25,.35,.40) if k=="nested" else (theta,1-theta)
        traces[k]=[(colors,pr,trace_law(px,colors,k)) for colors,pr in masked(keep,fractions)]
    cuts=traces[k]
    W=defaultdict(float)
    for _,pr,word in cuts:
        add(W,word,pr)
    ext+=L*(fibre(W)-HE)
    total=leak=0.
    for i in V:
        pre=(1<<i)-1
        def hist(z):return z[1]&pre
        def kh(z):return z[0][:i]
        def fine(z):return kh(z),hist(z)
        def ui(z):return bit(z[1],i)
        def ki(z):return z[0][i]
        e=conditional(px,lambda x:bit(x,i),lambda x:x&pre)
        marginal=push(px,lambda x:x&pre)
        binaryjoint=push(px,lambda x:(x&pre,bit(x,i)))
        def crossbit(out):
            return -fsum(p*log(binaryjoint[x&pre,bit(x,i)]/marginal[x&pre]) for x,p in out.items())
        # Base entropy on the count prefix plus its receiving divergence.
        hbase=conditional(full,ui,kh)
        recbase=crossbit(G)-hbase
        total+=B*(hbase+recbase-e)
        hcoarse=conditional(tab,ui,kh)
        divergence=crossbit(U)-conditional(tab,ui,fine)
        price=conditional(tab,ki,lambda z:(kh(z),ui(z)))-conditional(tab,ki,lambda z:(fine(z),ui(z)))
        infoK=H(push(counts,lambda K:K[i]))-conditional(counts,lambda K:K[i],lambda K:K[:i])
        infoX=H(push(px,lambda x:bit(x,i)))-e
        total+=hcoarse+divergence+price-e-eta*(base*infoX-infoK)
        leak+=conditional(tab,ui,lambda z:z[0][:i+1])-conditional(tab,ui,lambda z:z[0])
    ext-=leak
    # Separate rank (single-site mask information) and whole-mask residue.
    info=H(W)-sum(pr*H(word) for colors,pr,word in cuts)
    rank=0.
    for i in V:
        table=defaultdict(float)
        for colors,pr,word in cuts:
            add(table,{(colors[i],v):p for v,p in push(word,lambda x:bit(x,i)).items()},pr)
        rank+=H(push(table,lambda z:z[1]))-conditional(table,lambda z:z[1],lambda z:z[0])
    common=0.
    for colors,pr,word in cuts:
        order=sorted(V,key=lambda i:(colors[i],i))
        pre=0
        for i in order:
            common+=pr*(conditional(word,lambda x:bit(x,i),lambda x:x&pre)-
                        conditional(px,lambda x:bit(x,i),lambda x:x&pre))
            pre|=1<<i
    total+=L*(common+rank+(info-rank)+ce(W,px)-H(W))
    return ext+total,ext,leak


CONFIGS=((2,4,2,"iid"),(2,20,2,"iid"),(2,3,3,"iid"),(2,3,4,"iid"),
         (2,3,"nested","iid"),(3,2,2,"iid"),(3,3,2,"iid"),
         (2,3,2,"copy"),(2,3,2,"both"))


def families():
    for mask in range(1,256):
        f=[i for i in range(8) if bit(mask,i)]
        if all((x|y) in f for x in f for y in f):
            yield f


def main():
    results={cfg:[0,0.,float("inf"),0.] for cfg in CONFIGS}
    for fam in families():
        for keep in (1,2,3):
            cache={"base":{}}
            for cfg,row in results.items():
                res,ext,leak=one(fam,keep,*cfg,cache)
                row[0]+=1
                row[1]=max(row[1],abs(res))
                row[2]=min(row[2],ext)
                row[3]=max(row[3],abs(leak))
    for cfg,row in results.items():
        print(cfg,"runs, max residual, min exterior (unfiltered), max leak",*row)
        assert row[0]==363 and row[1]<1e-13
        if cfg[-1]!="copy":
            assert row[3]<1e-13


if __name__=="__main__":
    main()
