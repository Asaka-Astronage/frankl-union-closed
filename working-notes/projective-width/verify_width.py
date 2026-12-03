"""Finite exact checks for projective positions, type sections and hole operations."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import factorial
from verify_projective import projective


def sections(q,r):
    planes=projective(q,r)
    v=len(planes); w=planes[0].bit_count(); ground=(1<<v)-1
    masks=range(1<<v)
    avoid=[any(z&p==0 for p in planes) for z in masks]
    for z in masks:
        if avoid[z]:
            assert all(avoid[z^(1<<i)] for i in range(v) if z>>i&1)
        if z.bit_count()<=2: assert avoid[z]
    families=[]
    for cutoff in range(v-w+1):
        mult=Counter()
        for p in planes:
            for z in masks:
                if z&p==p and z.bit_count()>=w+cutoff:
                    mult[z]+=1
        f=set(mult)
        assert all(z.bit_count()>=w+cutoff for z in f)
        assert len({sum(z>>j&1 for z in f) for j in range(v)})==1
        if families:assert f<=families[-1]
        families.append(f)
        for z in f:
            assert all(z|(1<<j) in f for j in range(v))
    print('projective binary nested types q,r, counts',q,r,[len(f) for f in families])
    return [sum(avoid[z] and z.bit_count()==j for z in masks) for j in range(v+1)]


def unit_switch():
    single={1<<i for i in range(42)}
    base=set(single); choices=[]
    for k in range(6):
        for v in range(7):
            line=[1<<(7*a+(v+k*a)%7) for a in range(6)]
            for tri in (line[:3],line[3:]):
                base.update(x|y for x,y in combinations(tri,2))
            choices.append(({sum(line[:3]),sum(line[3:])},{line[i]|line[i+3] for i in range(3)}))
    for steps in range(43):
        holes=base|set.union(*(y if j<steps else x for j,(x,y) in enumerate(choices)))
        deg={sum(z>>i&1 for z in holes) for i in range(42)}
        assert deg=={19} and len(holes)==378+steps
        assert all((z^(1<<i) in holes or z==(1<<i)) for z in holes for i in range(42) if z>>i&1)
    print('42-point switch: all 43 cardinalities, all degrees 19, downward closure')


def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in compositions(n-i,k-1):
                yield (i,)+rest


def coefficient(x):
    from math import prod
    return factorial(sum(x))//prod(factorial(v) for v in x)


def check_types():
    # Alphabet {}, {0}, {1}, {0,1}; stipulate an actual upward flow on each trial.
    pairs=[(x,y) for x in range(4) for y in range(4) if x!=y and x|y==y]
    trials=0
    for b in ((3,6,7,12),(5,12,9,16)):
        for k in range(7):
            for flow in compositions(k,len(pairs)):
                a=list(b); bound=Fraction(1)
                for (x,y),m in zip(pairs,flow):
                    a[x]-=m; a[y]+=m; bound*=Fraction(b[x],b[y])**m
                if min(a)<0:continue
                assert coefficient(a)<=bound*coefficient(b)
                trials+=1
    print('multinomial ratio exact integer checks',trials)


if __name__=='__main__':
    for q,r in ((2,2),(3,2),(2,3)):
        print('hole counts by size',sections(q,r))
    unit_switch()
    check_types()


def physical_stop():
    from math import comb, isqrt
    for n in (100003, 200003, 300007):
        assert all(n%i for i in range(2,isqrt(n)+1))
        for margin in (1,3,7):
            M=2*n**3; delta=2*n**2
            g,h=20,41; dh=(h-margin)//2
            cap=1+9*42*n
            miss=19
            gap=(delta+1)*g//2-cap*(h-dh)+h*miss
            assert gap>0
            for j in (2,3,4,5):
                gain=42*n*(h-dh)-h*j
                count=comb(n,j)//n
                use=min(count,gap//gain)
                gap-=gain*use;cap+=42*n*use;miss+=j*use
                if use<count:break
            steps,gap=divmod(gap,h-dh)
            cap+=steps
            assert steps<=42*n
            raw=(M-1)*g+cap*h
            dz=(M-1)*g//2+cap*dh
            do=((M-delta)//2-1)*g+(cap-miss)*h
            assert dz-do==gap and raw-2*dz==cap*margin
            N=168*n;s=12
            use=gap+s
            extra=N+s+use*s+(N-use)*s//2
            dz+=extra-(1+use);do+=extra-(1+s)
            assert dz==do and 2*dz<raw+extra
    print('physical 42-layer stopping, final exact common degrees and strictness: 9 formal inputs')


if __name__=='__main__':
    physical_stop()
