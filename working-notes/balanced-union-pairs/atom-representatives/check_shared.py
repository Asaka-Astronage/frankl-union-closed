"""Conditional decoding after both retained traces and the sparse masks are revealed."""
from collections import Counter
from check_fibres import bits, entropy, marginal, submasks
from check_projection import closed_families


def check(a,b,n,total):
    ground=(1<<n)-1
    mx={i:marginal(a,i) for i in bits(ground)}
    my={i:marginal(b,i) for i in bits(ground)}
    for t in submasks(ground):
        for left_low in submasks(ground^t):
            right_low=ground^t^left_low
            eta=max([mx[i] for i in bits(left_low)]+[my[i] for i in bits(right_low)]+[0])
            ux,uy=t|left_low,t|right_low
            hidden=sum((entropy([1]*len(f))-entropy(Counter(s&u for s in f).values()))
                       for f,u in ((a,ux),(b,uy)))
            joint=Counter((x&ux,y&uy,x|y) for x in a for y in b)
            labels=Counter()
            for (s,v,z),mult in joint.items():
                labels[s,v]+=mult
            observed=entropy(joint.values())-entropy(labels.values())
            assert observed+1e-10 >= (1-eta)*hidden
            total['conditional tests']+=1
            if 0<eta<1 and hidden>1e-8 and left_low and right_low:
                total['two-sided nonconstant']+=1
    # OR on k coordinates compared to the product Bernoulli(3/4) reference.
    for p in submasks(ground):
        k=p.bit_count()
        mixed=Counter((x|y)&p for x in a for y in b)
        d=2*k-sum(entropy(Counter(x&p for x in f).values()) for f in (a,b))
        mass=sum(mixed.values())
        cross=sum(n*(2*k-z.bit_count()*LOG3) for z,n in mixed.items())/mass
        assert cross-entropy(mixed.values())<=d+1e-10
        total['KL tests']+=1


if __name__=='__main__':
    from math import log2
    LOG3=log2(3)
    for n in (1,2,3):
        fam=list(closed_families(n))
        total=Counter()
        for a in fam:
            for b in fam:
                check(a,b,n,total)
        print(n, 'ordered pairs', len(fam)**2,dict(total),flush=True)
