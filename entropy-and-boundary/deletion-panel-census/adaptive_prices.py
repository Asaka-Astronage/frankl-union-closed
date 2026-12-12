"""One explicit predictable completion of T(q), with exact cut-first prefix payments."""
from collections import Counter,defaultdict
from functools import cache
from itertools import permutations
from math import factorial
from calibrate_yz import (F,I,D,ilog,ent,sig,bits,masks,joined,exterior,marked,marked_path,
                          paths)

def audit(rows,V,hist):
    sites=bits(V); n=len(sites); N=len(rows); native=Counter(x&V for x in rows)
    g=F('.218'); nu=2*F('.609')*F(1,8)/g-1
    # Resolve the unspecified label between the two supplied rates at q=4/5.
    @cache
    def price(prior,b):
        law=sig(rows,prior,b); m=sum(p*q for q,p in law)
        if m==0: return F('.89')
        e=sum(I(p)*ent(q) for q,p in law)
        cmp=e-I(m/F('.8'))*ent(F('.8'))
        if cmp.hi < 0: return F(50)
        if cmp.lo > 0: return F('.89')
        # The exact boundary has the low price by convention.
        if all(q in (0,F('.8')) for q,_ in law): return F('.89')
        raise ArithmeticError('unresolved price threshold')

    G={x:F(w,N*N) for x,w in joined(native,2).items()}
    @cache
    def prefix(mask):
        table=Counter(x&mask for x in rows)
        return {x:-ilog(F(table[x&mask],N)) for x in native}
    def excess(out,mask):
        return sum((I(out.get(x,0)-F(w,N))*prefix(mask)[x] for x,w in native.items()),I(0))

    # Eliminate the base and common from a constant-price evaluation to isolate
    # the one ordinary return contrast plus its orientation.
    fixed=exterior(rows,V,hist,omission=F('.609'),multiplier=F(1),menu={3:F(1)},cut=F('.5'))[1]
    base={mask:excess(G,mask) for mask in masks(V)}
    ordinary=fixed+I(1+nu)*base[V]
    const_common=I(0); jump=I(0); terminal=I(0); direct=I(0); switched=F(0)
    for C in masks(V):
        cutweight=F(1,2**n)
        groups=defaultdict(Counter)
        for x in rows: groups[x&C][x&V]+=1
        W=Counter()
        for tab in groups.values():
            for x,v in joined(tab,2).items(): W[x]+=F(v,N*sum(tab.values()))
        cw={mask:excess(W,mask) for mask in masks(V)}
        const_common+=I(cutweight*g)*cw[V]
        def account(mask): return base[mask]+I(g)*cw[mask]
        # Sum correction at a prefix by the probabilities of the previous and next site.
        # Cache scalar prefix sums; integrating rational coefficients costs only one interval multiply.
        coeff=Counter(); finals=Counter(); edges=Counter()
        pathwt=cutweight/F(factorial(C.bit_count())*factorial((V^C).bit_count()))
        for early in permutations(bits(C)):
            for late in permutations(bits(V^C)):
                prior=0; last=None; changed=False
                for b in early+late:
                    cur=price(prior,b)
                    edges[prior,b]+=pathwt*cur
                    if last is not None and cur != last:
                        coeff[prior]+=pathwt*(last-cur)
                        changed=True
                    last=cur; prior|=b
                finals[last]+=pathwt
                if changed:switched+=pathwt
        direct+=sum((I(v)*(account(z|b)-account(z)) for (z,b),v in edges.items()),I(0))
        direct+=I(cutweight*nu)*base[V]
        jump+=sum((I(v)*account(z) for z,v in coeff.items()),I(0))
        terminal+=sum((I(v)*(I(t)*account(V)+I(nu)*base[V]) for t,v in finals.items()),I(0))
    assert max(direct.lo,(terminal+jump).lo)<=min(direct.hi,(terminal+jump).hi)
    ordinary+=const_common
    print('rows',N,'retained',V,'P(any price switch)',switched,'signed CE prefix term',jump,
          'paid exterior',ordinary-terminal-jump,flush=True)

# The final control realizes both price labels on a selected path.
def switch_control():
    d=32; top=(1<<d)-1
    core=[0]+[1<<i for i in range(d)]
    extras={(1<<i)|(1<<((i+j)%d)) for i in range(d) for j in range(1,7)}
    rare=[top^z for z in core+sorted(extras)]+[(1<<d)|(top^z) for z in core]
    rows=[x|(c<<(d+1)) for x in rare for c in (0,1,2,3,7)]
    members=set(rows)
    assert len(rows)==1290 and all(x|y in members for x in rows for y in rows)
    V,hist=next(paths(rows,first=True))
    assert V==(7<<32) and hist==((1<<35),*(1<<i for i in range(d)))
    hi=max(F(sum(bool(x&b) for x in rows),len(rows)) for b in bits((1<<36)-1))
    print('switch control max frequency',hi,'YZ same legal panel',exterior(rows,V,hist)[0])
    audit(rows,V,hist)

if __name__=='__main__':
    for rows in [(0,1,2,3,7),marked(4),marked(10),marked(11)]:
        V,history=marked_path(rows) if len(rows)==49 else next(paths(rows))
        audit(rows,V,history)
    switch_control()
