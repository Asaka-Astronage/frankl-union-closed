"""Exact histogram and certified log comparisons for projection of OR entropy loss."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from random import Random

SCALE = 10**13


@lru_cache(maxsize=None)
def ln_bounds(value):
    """Enclose natural log of a positive integer by scaled integers."""
    if value == 1:
        return 0, 0
    e = value.bit_length()-1
    def bounded(z):
        t = (z-1)/(z+1)
        total = sum((2*t**(2*j+1)/(2*j+1) for j in range(17)), F())
        return total, total + 2*t**35/(35*(1-t*t))
    l2,u2 = bounded(F(2))
    lo,hi = bounded(F(value, 1<<e))
    lo = (lo+e*l2)*SCALE
    hi = (hi+e*u2)*SCALE
    return lo.numerator//lo.denominator,-((-hi.numerator)//hi.denominator)


def entropy_linear(hist):
    """Shannon entropy times no scaling, represented as a rational linear form in ln integers."""
    total = sum(hist.values())
    form = Counter({total:F(1)})
    for k in hist.values():
        form[k]-=F(k,total)
    return form


def add(form, other, factor):
    for k,v in other.items():
        form[k]+=factor*v


def normalize(form):
    # ln(k)=sum multiplicities times ln(prime), including exact cancellations.
    result = Counter()
    for x,c in form.items():
        if not c:
            continue
        d=2
        while d*d<=x:
            while x%d==0:
                result[d]+=c
                x//=d
            d+=1
        if x>1:
            result[x]+=c
    return {k:c for k,c in result.items() if c}


def positive(form):
    reduced=normalize(form)
    return sum((c*ln_bounds(k)[c<0] for k,c in reduced.items()),F())>=0


def project(hist,mask):
    out=Counter()
    for x,c in hist.items():
        out[x&mask]+=c
    return out


def convolve(hist):
    out=Counter()
    for x,c in hist.items():
        for y,d in hist.items():
            out[x|y]+=c*d
    return out


def test(hist,n,prefix,stats):
    z=convolve(hist)
    inp=entropy_linear(hist)
    add(inp,entropy_linear(project(hist,prefix)),-1)
    out=entropy_linear(z)
    add(out,entropy_linear(project(z,prefix)),-1)
    if not normalize(inp):
        assert positive(out)
        return
    total=sum(hist.values())
    # Actual conditional missing probability after the prefix only.  The
    # expected variance of a finer conditional Bernoulli law can only drop.
    cells=project(hist,prefix)
    vars_q=[]
    for i in range(n):
        bit=1<<i
        if prefix&bit:
            continue
        hit=project(Counter({x:c for x,c in hist.items() if x&bit}),prefix)
        v=sum((F(hit[g]*(size-hit[g]),size*total) for g,size in cells.items()),F())
        q=1-F(sum(hit.values()),total)
        vars_q.append((v,q))
    best=F()
    for b in (3,4,5,6,8,10):
        eta=F(1,2**b)
        chi=1-F(8,5)/((1-eta)*b) # log_2(3)<8/5
        coeff=2*chi*max(F(),min(q-v/eta for v,q in vars_q))
        best=max(best,coeff)
        difference=out.copy()
        add(difference,inp,-coeff)
        assert positive(difference),(hist,n,prefix,coeff)
    stats[0]+=1
    stats[1]+=best>0
    stats[2]=max(stats[2],best)


def main():
    assert 2**8>3**5
    stats=[0,0,F()]
    for n in (1,2,3):
        for s in range(1,1<<(1<<n)):
            hist=Counter({x:1 for x in range(1<<n) if s>>x&1})
            for prefix in range(1<<n):
                test(hist,n,prefix,stats)
    print('all nonempty labeled supports n<=3, all coordinate prefixes; positive-entropy tests, nonzero coarse retained coefficients, largest:',*stats,flush=True)
    rng=Random(20261130)
    for _ in range(1800):
        n=rng.randrange(2,9)
        support=rng.sample(range(1<<n),rng.randrange(2,min(36,1<<n)+1))
        hist=Counter({x:rng.choice((1,1,1,2,4,20,80)) for x in support})
        test(hist,n,rng.randrange(1<<n),stats)
    for n in (4,5,6,7,8):
        # A known phase predicts the residual coordinates apart from rare changes.
        hist=Counter({0:2**(2*n),(1<<n)-1:2**(2*n)})
        for i in range(1,n):
            hist[1<<i]+=1
            hist[((1<<n)-1)^(1<<i)]+=1
        test(hist,n,1,stats)
    print('including weighted tests and five rare-error mixtures:',*stats)
    for b in (8,16,32):
        eta=F(1,2**b)
        loss=1-(1-2*eta)*(1-F(8,5)/((1-eta)*b))
        print('b, certified residual loss coefficient, coordinate budget in units of H_bits',b,loss,F(1,2*eta**2))
    print('PASS')


if __name__=='__main__':
    main()
