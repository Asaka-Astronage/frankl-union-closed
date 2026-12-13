"""Note 48. Cycle obstruction, image criterion, and finite checks of projection bounds."""
from itertools import combinations
from collections import Counter

def require(ok,*data):
    if not ok:raise ArithmeticError(data)

def cycle(n):
    full=(1<<n)-1
    S=[full ^ (1<<i | 1<<((i+1)%n)) for i in range(n)]
    H={0}
    for s in S:H|={r|s for r in H}
    ell=len(H)
    misses=[sum(not(r>>i&1) for r in H) for i in range(n)]
    require(ell==2*n+2 and set(misses)=={4})
    require((ell-4)**(ell-4)>=4**ell)
    if n==6:
        require(all(a&b and a&~b and b&~a for a,b in combinations(S,2)))
        require(7**7<2**20)
        print('six-cycle: 14 rows, 4 absences per point; obstruction ratio',7**7,'/',2**20)
        print('image test',10**10,'>=',4**14)
    return S,H

def simulations(S,H):
    # Every nonempty W contained in H and closed under adjoining every S_i.
    # Evaluate exact entropy/projection products for every x and every z.
    rows=sorted(H)
    m=len(S)
    ell=len(rows)
    closure=[sum(1<<rows.index(u) for u in {v|s for s in S}) for v in rows]
    tests=Counter()
    for choice in range(1,1<<ell):
        if any(choice>>i&1 and c&~choice for i,c in enumerate(closure)):continue
        W=[r for i,r in enumerate(rows) if choice>>i&1]
        tests['W']+=1
        for x in range(m):
            B=[r for r in rows if r>>x&1]
            bw=sum(r>>x&1 for r in W)
            N=len(B)
            for z in W:
                hist=Counter(r|z for r in B)
                require(set(hist)<=set(W))
                require(len(hist)<=bw and len(hist)*(1<<((z&~(1<<x)).bit_count()))>=N)
                # H(Y) >= sum of the surviving single-coordinate chain terms.
                # In natural units multiplied by N, this reads log of a rational.
                def counts(mask):
                    p=1
                    for a in Counter(r&mask for r in B).values():p*=a**a
                    return p
                numerator=denominator=1
                for i in range(m):
                    if z>>i&1:continue
                    numerator*=counts((1<<i)-1)
                    denominator*=counts((1<<(i+1))-1)
                p=1
                for a in hist.values():p*=a**a
                require(N**N*denominator>=p*numerator)
                tests['images']+=1
    print('cycle',m,'stable subfamilies and image checks',dict(tests))
for n in range(5,81):
    S,H=cycle(n)
    if n<=6:simulations(S,H)
print('PASS cycles 5..80; all-length argument is in Note 48')
