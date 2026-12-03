from itertools import product, combinations

def mul(a,b,q,mod):
    value=0
    while b:
        if b&1:
            value^=a
        b>>=1
        a<<=1
        if a>>q:
            a^=mod
    return value

def check(q,t,mod):
    alphabet=range(1, 1<<q)
    words={sum(v<<(q*i) for i,v in enumerate(word)) for word in product(alphabet,repeat=t)}
    rem=words.copy()
    bound=0
    lines=0
    while rem:
        w=next(iter(rem))
        row={a:sum(mul((w>>(i*q))&((1<<q)-1),a,q,mod)<<(i*q) for i in range(t)) for a in alphabet}
        assert len(set(row.values()))==len(alphabet) and set(row.values())<=rem
        rem.difference_update(row.values())
        for a,b in combinations(alphabet,2):
            assert not row[a]&row[b]&row[a^b]
            lines+=1
        bound+=1<<(q-1)
    assert bound==sum(w&1 for w in words)
    if len(words)<=27:
        rows=sorted(words)
        best=0
        def search(index,chosen):
            nonlocal best
            if len(chosen)+len(rows)-index<=best:
                return
            if index==len(rows):
                best=len(chosen)
                return
            for_include=all(rows[index]&a for a in chosen) and all(rows[index]&a&b for a,b in combinations(chosen,2))
            if for_include:
                search(index+1,chosen+[rows[index]])
            search(index+1,chosen)
        search(0,[])
        assert best==bound
    else:
        best='orbit certificate'
    print(q,t,len(words),'orbit-bound=star',bound,'ordered-by-first-pair checks',lines,'independent optimum',best)


def injections(d,n):
    maps=[(0,)]
    for _ in range(d):
        maps=[v+tuple(x^a for x in v) for v in maps for a in range(1,1<<n) if a not in v]
    return maps

def mixed(dims):
    from collections import Counter
    d=min(dims)
    counts=Counter()
    slices=0
    bound=0
    for maps in product(*(injections(d,n) for n in dims)):
        w=[sum(f[a]<<sum(dims[:i]) for i,f in enumerate(maps)) for a in range(1<<d)]
        for a,b in combinations(range(1,1<<d),2):
            assert not (w[a]&w[b]&w[a^b])
        counts.update(w[1:])
        bound+=1<<(d-1)
        slices+=1
    assert len(set(counts.values()))==1
    v=next(iter(counts.values()))
    star=sum(1 for x in counts if x&1)
    assert bound==v*star
    print('unequal blocks, sizes,slices,uniform multiplicity,maximum',dims,len(counts),slices,v,star)

if __name__ == '__main__':
    for q,t,mod in [(2,1,7),(2,2,7),(2,3,7),(2,5,7),(3,1,11),(3,2,11),(3,3,11),(4,2,19)]:
        check(q,t,mod)
    mixed((2,3))
    mixed((2,3,3))
