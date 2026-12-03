"""Exact positive product weights on every full-support-labelled UC table at n<=4."""
from collections import Counter
from itertools import combinations, product
from check_tables import block_cube
from check_trees import closed_families


def run(n):
    top=(1<<n)-1
    tables=[f for f in closed_families(n) if top in f]
    stats=Counter()
    witness=None
    for theta in product((-1,0,1),repeat=n):
        theta_sum=sum(theta)
        shift=-sum(t for t in theta if t<0)
        w=[1<<(shift+sum(t for i,t in enumerate(theta) if x>>i&1))
           for x in range(1<<n)]
        for f in tables:
            stats['tested']+=1
            mass=sum(w[x] for x in f)
            if mass%2 or any(2*sum(w[x] for x in f if x>>i&1)!=mass for i in range(n)):
                continue
            stats['centred']+=1
            assert sum(w[x]*(w[x].bit_length()-1) for x in f)*2 == mass*(2*shift+theta_sum)
            if min(theta)>=0:
                assert block_cube(f) and all(w[x]==w[top] for x in f)
            for i,j in combinations(range(n),2):
                h=sum(w[x] for x in f if x>>i&1 and x>>j&1)
                assert h>=w[top]
                if 0 in f:
                    assert h*h>=w[0]*w[top] and h*(1<<n)>=mass
                if 4*h<mass and not block_cube(f):
                    stats['negative pairs']+=1
                    if witness is None:
                        witness=(theta,f,h,mass)
    print(n,dict(stats),'negative witness',witness,flush=True)


if __name__=='__main__':
    for n in range(1,5):
        run(n)
