"""Literal cyclic joins, one-interface tables and a three-interface control."""
from collections import Counter
from fractions import Fraction
from itertools import product
from check_tables import block_cube, degree
from check_trees import closed_families


def unary(k):
    stats=Counter()
    for f in closed_families(k+1):
        if (1<<(k+1))-1 not in f: continue
        d=tuple(x for x in f if not x&1)
        h=tuple(x for x in f if x&1)
        if not d: continue
        means=[(Fraction(degree(d,1<<i),len(d)),Fraction(degree(h,1<<i),len(h)))
               for i in range(1,k+1)]
        if all(x+y==1 for x,y in means):
            stats['fair']+=1
            assert len(d)<=len(h)
            if len(d)==len(h):
                assert block_cube(f)
        if all((x==0 or x+y<1) for x,y in means):
            stats['below half, privates <= terminal']+=1
            assert len(d)<=len(h)
    print('unary private',k,dict(stats),flush=True)


def triangle():
    # Three shared points 0,1,2; one extra physical point per edge.
    tables=[]
    for f in closed_families(3):
        if 7 not in f: continue
        c=tuple(tuple(x>>2 for x in f if x&3==s) for s in range(4))
        if {i for i,cell in enumerate(c) if cell} in ({0,3},{0,1,2,3}):
            tables.append(c)
    stats=Counter()
    for local in product(tables,repeat=3):
        f=[]
        trace=Counter()
        for word in range(8):
            choices=[c[((word>>i)&1)+2*((word>>((i+1)%3))&1)] for i,c in enumerate(local)]
            for tail in product(*choices):
                f.append(word | sum(value<<(i+3) for i,value in enumerate(tail)))
                trace[word]+=1
        mass=len(f)
        deg=[degree(f,1<<i) for i in range(6)]
        stats['assignments of local tables']+=1
        if not deg[0]==deg[1]==deg[2]: continue
        stats['equal terminal frequencies']+=1
        # If an equality follows from other edges, discard unsupported local states.
        if 2*deg[0]==mass:
            stats['fair terminals']+=1
            assert all(trace[x]==trace[x^7] for x in range(8))
            if len(set(deg))==1:
                assert block_cube(f)
                stats['all fair']+=1
        elif 2*deg[0]<mass:
            assert trace[0]>trace[7]
            assert max(deg[3:])>deg[0]
            stats['common terminal frequency below half']+=1
    print('six physical points, triangle',len(tables),dict(stats),flush=True)


def ternary():
    f={0,63,127}
    for i in range(3):
        f.update((56|(1<<i),(56|(1<<i))^(1<<(i+3)),56|(7^(1<<i))))
    assert all(x|y in f for x in f for y in f)
    counts=Counter(x&7 for x in f)
    assert all(degree(f,1<<i)*2==len(f) for i in range(3))
    assert all(counts[x]==1+(x.bit_count()%2) for x in range(8))
    odd=sum((1 if (x&7).bit_count()%2 else -1) for x in f)
    print('ternary',sorted(counts.items()),'mass',len(f),'signed triple sum',odd,
          'degrees',[degree(f,1<<i) for i in range(7)])


if __name__=='__main__':
    for k in range(4):
        unary(k)
    triangle()
    ternary()
