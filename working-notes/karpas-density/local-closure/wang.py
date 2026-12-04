"""Wang (4.1), (5.1), (2.1). Marked ordinary generating functions, r=2."""
from fractions import Fraction as Q
from functools import lru_cache


def chain(stages, t):
    dims = [1]
    for _ in range(1, stages):
        dims.append(2*t*(2*dims[-1]+1))

    @lru_cache(None)
    def evaluate(stage, z):
        # P(z)=sum z^|A|. Each marked polynomial sums over members containing
        # one specified coordinate of a generation. Clones share a polynomial.
        if stage == 0:
            return z, [z]
        n = dims[stage-1]
        s = (n+1)*t
        ratio = z/(1+z)
        old, marked_old = evaluate(stage-1, z**(2*t))
        tilted, marked_tilted = evaluate(stage-1,z**(2*t)/(1+z)**t)
        free = (1+z)**(n*t)
        full = z**s
        proper = (1+z)**s-full
        marked_proper = z*(1+z)**(s-1)-full
        one = full*proper*free
        both = full**2*free**2
        total = old+2*one*(1+tilted)+both
        marked = [a+one*(2*b+ratio*(1+tilted-b))+both*ratio
                  for a,b in zip(marked_old,marked_tilted)]
        marked.append(full*(proper+marked_proper)*free*(1+tilted)+both)
        return total, marked

    probs = [Q(0)]*stages
    for j,n in enumerate(dims):
        count, marked = evaluate(j,Q(1))
        assert count.denominator == 1
        for i,q in enumerate(marked):
            probs[i] += q/count/stages
        print("stage",j+1,"coordinates",n,"members",count)
    for j,p in enumerate(probs):
        print("generation",j+1,"1/10000 bracket",int(10000*p),int(10000*p)+1)
    return probs


if __name__=='__main__':
    assert max(chain(4,2)) < Q(1,2)
