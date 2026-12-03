"""Exact score balances and dyadic interval checks for theorem 2."""
from fractions import Fraction as F
from functools import lru_cache, reduce
from math import isqrt, lcm
from operator import and_
from random import Random


def close(family):
    out = set()
    for x in family:
        out |= {x} | {x|y for y in out}
    return frozenset(out)


@lru_cache(None)
def log_bounds(x, precision=12):
    if x & (x-1)==0:
        t=F(x.bit_length()-1)
        return t,t
    den=1<<precision
    floor=(x**den).bit_length()-1
    return F(floor,den),F(floor+1,den)


def linlower(terms):
    return sum(w*(q[0] if w>=0 else q[1]) for w,q in terms)


def chain_bounds(rows, order, prec):
    hist={0:len(rows)}
    mask=0
    ans={}
    for i in order:
        mask |= 1<<i
        new={}
        for x in rows:
            key=x&mask
            new[key]=new.get(key,0)+1
        terms=[(F(k,len(rows)),log_bounds(k,prec)) for k in hist.values()]
        terms.extend((-F(k,len(rows)),log_bounds(k,prec)) for k in new.values())
        ans[i]=linlower(terms)
        hist=new
    return ans


def signed_entropy(n, pop, a, b, c, freqs, order, prec):
    # Compare both sides in bits. Every use of log and sqrt is enclosed.
    m=F(len(a)+len(b),len(pop))
    rootlo=F(isqrt(5*10**32),10**16)
    invphi_lo=(rootlo-1)/2
    score=linlower([(m*invphi_lo,log_bounds(len(pop),prec)), (m,log_bounds(c,prec)),
                    (F(1,2)-m,log_bounds(len(a),prec)),(F(1,2)-m,log_bounds(len(b),prec))])
    if any(f>F(1,2) for f in freqs):
        ea=chain_bounds(a,order,prec)
        eb=chain_bounds(b,order[::-1],prec)
        score += sum(max(F(0),f-F(1,2))*(ea[i]+eb[i]) for i,f in enumerate(freqs))
    return score


def check(n,pop,g,h,entropy=False,weights=None):
    full=(1<<n)-1
    G,H=g.bit_count(),h.bit_count()
    base=lcm(G,H)
    a=frozenset(x for x in pop if x&g==g and x&h==0)
    b=frozenset(x for x in pop if x&h==h and x&g==0)
    if not a or not b:
        return None
    force_a, force_b = reduce(and_, a), reduce(and_, b)
    ar = {x|force_b for x in a}
    br = {x|force_a for x in b}
    joins = {x|y for x in ar for y in br}
    coat={full^(1<<i) for i in range(n) if (g|h)>>i&1}
    assert coat<=pop and joins<=pop and not(coat&joins)
    def s(x):
        return (x&g).bit_count()*(base//G)+(x&h).bit_count()*(base//H)
    total=sum(s(x)-base for x in pop)
    d=max(0, base-min(map(s,pop)))
    u=n-G-H
    width=max(F(0),F(n,2)-min(x.bit_count() for x in pop))
    assert F(d,base)<=min(1,(2*width+u+abs(G-H))/(n-u+abs(G-H)))
    assert sum(s(x)-base for x in coat)==(G+H-2)*base
    free=len(pop)-len(a)-len(b)
    slack=d*free+2*base+total-(d+base)*(len(joins)+G+H)
    assert slack>=0
    # Strongest exact accounting retains the global signed total.
    remainder=pop-(a|b|coat|joins)
    assert slack==sum(d+s(x)-base for x in remainder)
    if entropy:
        freq=[F(sum(bool(x&(1<<i)) for x in pop),len(pop)) for i in range(n)]
        order=list(range(n))
        if weights:
            order.sort(key=weights.__getitem__)
        margin=signed_entropy(n,pop,a,b,len(joins),freq,order,12)
        if margin<0:
            margin=signed_entropy(n,pop,a,b,len(joins),freq,order,18)
        assert margin>=0,(n,pop,g,h,margin)
    return int(total<=0),int(slack==0),int(2*(len(a)+len(b))>len(pop))


def catalogues():
    rng=Random(39066)
    out=[]
    for n in (4,5,6,7):
        full=(1<<n)-1
        forced={full}|{full^(1<<i) for i in range(n)}
        if n==4:
            rest=sorted(set(range(1<<n))-forced)
            pops=set()
            for idx in range(1<<len(rest)):
                f=forced|{x for i,x in enumerate(rest) if idx>>i&1}
                if close(f)==f:
                    pops.add(frozenset(f))
            candidates=sorted(pops,key=lambda f:tuple(sorted(f)))
        else:
            # Choose pure fibres plus independent generators, allowing equal or unequal tag sizes.
            candidates=[]
            for _ in range(1600):
                g,h=3,12 if n==5 or rng.randrange(2) else 28
                core=full^(g|h)
                old=[i for i in range(1<<n) if i&~core==0]
                rows={g|x for x in rng.sample(old,rng.randint(1,len(old)))}
                rows|={h|x for x in rng.sample(old,rng.randint(1,len(old)))}
                rows.update(rng.sample(range(1<<n),rng.randrange(1,12)))
                candidates.append(close(forced|rows))
        count=good=tight=major=ent=0
        pairs=[(g,full^g) for g in range(1<<n) if g.bit_count()==2 and g<full^g] if n==4 else [(3,12),(3,28)]
        for j,pop in enumerate(candidates):
            for g,h in pairs:
                if h>full: continue
                testentropy= n==4 or j%11==0
                ans=check(n,pop,g,h,testentropy)
                if ans is not None:
                    count+=1
                    good+=ans[0];tight+=ans[1];major+=ans[2]
                    ent+=testentropy
        out.append((n,len(candidates),count,good,tight,major,ent))
    print('n, families, nonempty fibre pairs, nonpositive total score, tight signed, majority, entropy certificates')
    for line in out: print(*line)


def numeric():
    from verify_one_sided import build
    # Evaluate the score directly on 70617 distinct original rows. Entropy of the
    # exceptional fibres uses an order grouping their independent coordinates.
    pop,stats=build(7,22,32000)
    ans=check(198,pop,(1<<14)-1,((1<<14)-1)<<14,False)
    assert ans and ans[0] and ans[2]
    M=stats[1]
    f=F(32000,M)
    print('198-point example: physical rows, group mass per side, tag deficit, signed tests',M,f,1,ans)
    # 2 - 3/phi - 6/50 > 0, with an outward rational sqrt enclosure.
    upper=F(isqrt(5*10**40)+1,10**20)
    val=2-3*(upper-1)/2-F(6,50)
    assert val>0
    print('lower certificate for high-frequency count at 0.52',val)


if __name__=='__main__':
    catalogues()
    numeric()
