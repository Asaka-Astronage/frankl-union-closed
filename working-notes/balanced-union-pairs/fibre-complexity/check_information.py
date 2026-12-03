"""Enumerate the entropy and shattering steps separately; logarithms in bits."""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, product
from math import log, log2, sqrt
from check_seeds import bits, closed_families, submasks

TOL = 3e-9


def entropy(counts):
    mass=sum(counts)
    return sum(n*log2(mass/n) for n in counts if n)/mass


def e(p):
    return -p*log2(p)-(1-p)*log2(1-p) if 0<p<1 else 0.


@cache
def trace(f,mask):
    return entropy(tuple(Counter(x&mask for x in f).values()))


@cache
def groups(f,mask,marked=0):
    g=defaultdict(list)
    for i,x in enumerate(f):
        g[x&mask,x if marked>>i&1 else -1].append(x)
    return tuple(tuple(v) for v in g.values())


@cache
def or_trace(a,b,mask):
    ct=Counter((x|y)&mask for x,y in product(a,b))
    return entropy(tuple(ct.values()))


@cache
def or_cond(a,b,mask,ma=0,mb=0):
    return sum(len(aa)*len(bb)*or_trace(aa,bb,-1)
               for aa in groups(a,mask,ma) for bb in groups(b,mask,mb))/(len(a)*len(b))


@cache
def marginal(f,i):
    return sum(bool(x&i) for x in f)/len(f)


@cache
def shattered(f,s):
    return len({x&s for x in f})==1<<s.bit_count()


@cache
def dimension(f,free):
    return max(s.bit_count() for s in submasks(free) if shattered(f,s))


def avg_or(a,b,fn):
    return (fn(a,a)+2*fn(a,b)+fn(b,b))/4


@cache
def cone_dimension(target,z,p,full):
    cone=tuple(w for w in target if z&w==z)
    return max(dimension(g,full^p) for g in groups(cone,p))


def capacity(a,b,full,counts):
    """Conditioning on each projected pair (u,v), using every shattered set."""
    target={x|y for x,y in product(a,b)}
    for p in submasks(full):
        nout=Counter(x&p for x in target)
        sorted_j=tuple(sorted(target))
        nu=sum(cone_dimension(sorted_j,x|y,p,full) for x,y in product(a,b))/(len(a)*len(b))
        for t in (.25,.5):
            medium=sum(i for i in bits(full^p) if max(marginal(a,i),marginal(b,i))<=1-t)
            rho=min(((1-marginal(a,i))*(1-marginal(b,i)) for i in bits(medium)),default=0.)
            observed=full^medium
            mean_d=sum(sum(len(g)*dimension(g,medium)/len(f) for g in groups(f,observed)) for f in (a,b))/2
            assert nu+TOL>=rho*mean_d
            counts["mean cone dimensions tested"]+=1
            counts["positive transferred mean dimension"]+=rho*mean_d>1e-9
        for side,other in ((a,b),(b,a)):
            for group in groups(side,p):
                for s in submasks(full^p):
                    if not shattered(group,s):
                        continue
                    for y in other:
                        m=s&~y
                        upto={x|y for x in group}
                        assert {v&m for v in upto}==set(submasks(m))
                        assert 1<<m.bit_count()<=nout[(group[0]|y)&p]
                        counts["fixed-fibre seed tests"]+=1
                        counts["positive rank"]+=bool(m)
                        counts["rank ≥ 2"]+=m.bit_count()>=2


def entropy_steps(a,b,full,n,counts):
    mean_log=(log2(len(a))+log2(len(b)))/2
    raw=mean_log-avg_or(a,b,lambda c,d:or_trace(c,d,-1))
    for p in submasks(full):
        dp=(trace(a,p)+trace(b,p))/2-avg_or(a,b,lambda c,d:or_trace(c,d,p))
        k=p.bit_count()
        dk=k-(trace(a,p)+trace(b,p))/2
        excess=max([0.]+[marginal(a,i)+marginal(b,i)-1 for i in bits(full)])
        coefficient=1-(1-excess)*(1+sqrt(5))/4
        assert dp<=coefficient*(k-dk)+TOL
        counts["two-sample projected bounds"]+=1
        counts["positive projected deficit"]+=dp>1e-8
        assert dp<=k*(1-e(.75))+dk+k*excess*log2(3)/2+TOL
        for ua in submasks(full^p):
            for ub in submasks(full^p^ua):
                polarized=ua|ub
                mask=p|polarized
                s=max([0.]+[marginal(a,i) for i in bits(ub)]+[marginal(b,i) for i in bits(ua)])
                low=trace(a,p|ub)-trace(a,p)+trace(b,p|ua)-trace(b,p)
                hi=(trace(a,mask)-trace(a,p|ub)+trace(b,mask)-trace(b,p|ua))
                mixed=or_trace(a,b,mask)-or_trace(a,b,p)
                assert mixed+TOL>=(1-s)*hi
                counts["polarized partitions"]+=1
                counts["positive high information transported"]+=(1-s)*hi>1e-8
                marked=[(0,0)]
                if n<=2:
                    marked=product(range(1<<len(a)),range(1<<len(b)))
                for ma,mb in marked:
                    gg=(groups(a,mask,ma),groups(b,mask,mb))
                    hc=sum(sum(len(g)*log2(len(g))/len(f) for g in gs)
                           for f,gs in zip((a,b),gg))/2
                    vc=sum(sum(len(g)*dimension(g,full^mask)/len(f) for g in gs)
                           for f,gs in zip((a,b),gg))/2
                    hout=(or_cond(a,a,mask,ma,ma)+2*or_cond(a,b,mask,ma,mb)
                          +or_cond(b,b,mask,mb,mb))/4
                    markcost=mean_log-(trace(a,mask)+trace(b,mask))/2-hc
                    assert hc-hout+TOL>=raw-dp-(low+s*hi)/2-markcost
                    assert hc-hout<=excess*hc+16*sqrt(vc*hc)+TOL
                    counts["conditional deficits"]+=1
                    counts["gap on residual positive"]+=hc>hout+1e-8


def verify_thresholds():
    # Bernoulli powers, e(1/4096)<14/4096, e(1/4)>1/2.
    r=4096
    assert 4*(r-1)**r>=r**r and 2*(r-1)**r<=r**r
    assert (r-1)**r>=r**(r-1) and 128*14/r<1/2
    assert 3**5<2**8
    from fractions import Fraction as F
    assert F(1,6)-F(2,15)-F(1,128)-F(1,4096)-F(1,128)>F(1,64)
    print("thresholds verified",flush=True)


if __name__=="__main__":
    verify_thresholds()
    for n in (1,2,3):
        f=list(closed_families(n)); full=(1<<n)-1; counts=Counter()
        for a,b in product(f,repeat=2):
            capacity(a,b,full,counts)
            if len(a)==len(b) and len(a)>=2:
                entropy_steps(a,b,full,n,counts)
                counts["equal-sized pairs ≥ 2"]+=1
        print("data",n,"arm pairs",len(f)**2,dict(counts),flush=True)
