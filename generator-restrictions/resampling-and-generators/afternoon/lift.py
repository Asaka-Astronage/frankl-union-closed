"""Note 60. Extend a residual x-slice G by adding a chain of three rows.
Uses exact integer arithmetic. Imported by ramp.py.
"""
from math import prod
from collections import Counter
from itertools import combinations,groupby

def bits(x):
    while x:
        i=x&-x
        yield i.bit_length()-1
        x-=i

def filters(G,alt):
    b=len(G)
    full=(1<<b)-1
    pairs=[((1<<i)|(1<<j),G[i]&G[j]) for i,j in combinations(range(b),2)
           if G[i]&G[j] and not (G[j]>>i&1)]
    if alt:
        # Direct filter test over all subsets containing the maximum.
        for s in range(1<<(b-1),1<<b):
            if any(G[i]&s for i in bits(full^s)):continue
            if all(s&t!=t or (s&meet) for t,meet in pairs):yield s
    else:
        # Append in reverse order, forcing each lower value to zero
        # if a value above it is zero.
        def step(j,s,excluded):
            if j<0:
                if all(s&t!=t or (s&meet) for t,meet in pairs):yield s
            else:
                if not (excluded>>j&1):yield from step(j-1,s|(1<<j),excluded)
                yield from step(j-1,s,excluded|G[j])
        yield from step(b-2,1<<(b-1),0)

def extensions(G,alt):
    F=list(filters(G,alt))
    for a in F:
        for c in F:
            if c&~a:continue
            yield (1,3,7)+tuple((p<<3)|1|((a>>i&1)<<1)|((c>>i&1)<<2)
                                for i,p in enumerate(G))

def validate(G):
    b=len(G)
    assert G[-1]==(1<<b)-1
    principal=set(G)|{0}
    for i,v in enumerate(G):
        assert v.bit_length()==i+1
        for j in range(i):
            assert (v&G[j]) in principal
            if (v>>j)&1:assert not G[j]&~v

def joins(H):
    # All nonempty rows with exactly one lower cover.
    for i in range(1,len(H)):
        d=H[i]^(1<<i)
        if d==H[d.bit_length()-1]:yield i

def mandatory(H,alt):
    l=len(H)
    if alt:
        # An ideal not obtained as the intersection of two larger
        # ideals gives a mandatory coordinate, except for the top row.
        noncritical={H[i]&H[j] for i,j in combinations(range(l),2)
                     if H[i]&~H[j]}
        return {i for i in range(l-1) if H[i] not in noncritical}
    p=set()
    for i in range(l-1):
        j=i+1
        while not (H[j]>>i&1):j+=1
        if all(not (H[k]>>i&1) or (H[k]>>j&1) for k in range(j+1,l)):
            p.add(i)
    return p

def score(H,cols,x,alt):
    l=len(H)
    n=H[x].bit_count()
    m=l-n
    if m<=n:return False
    A=((1<<l)-1)^H[x]
    columns=sorted(cols,key=lambda y:(H[y].bit_count(),-y if alt else y))
    cells=[A]
    if alt:
        num=1
        den=n**(l*m)
        for y in columns:
            nextcells=[]
            d=H[y]
            for a in cells:
                p=a&d
                q=a^p
                if not p or not q:
                    nextcells.append(a)
                    continue
                u,v=p.bit_count(),q.bit_count()
                w=l-d.bit_count()
                num*=(u+v)**(w*(u+v))
                den*=u**(u*w)*v**(v*w)
                nextcells.extend((p,q))
            cells=nextcells
        assert len(cells)==m
        return num>=den
    # Telescope over frequency levels. Each final cell must be singleton.
    num=1
    den=n**(l*m)
    last=0
    rem=m**m
    for k,grp in groupby(columns,key=lambda y:H[y].bit_count()):
        if last:den*=rem**(k-last)
        else:num=rem**(l-k)
        last=k
        for y in grp:
            d=H[y]
            for i in range(len(cells)):
                v=cells[i]&d
                if v and v!=cells[i]:
                    cells[i]^=v
                    cells.append(v)
        if len(cells)==m:break
        rem=prod(z**z for a in cells for z in (a.bit_count(),))
    assert len(cells)==m
    return num>=den

def verify_columns(H,cols,J,alt,counts):
    l=len(H)
    rows=[frozenset(i for i in cols if not (H[i]>>j&1)) for j in range(l)]
    assert len(set(rows))==l
    S=[rows[j] for j in J]
    q={x:H[x].bit_count() for x in cols}
    if alt:
        generated={frozenset()}
        for s in S:generated|={s|t for t in generated}
        assert generated==set(rows)
        assert q=={x:sum(x not in r for r in rows) for x in cols}
        for s in S:assert frozenset().union(*(r for r in rows if r<s))!=s
    counts['expanded']+=1
    reached={S[0]}
    while True:
        new={t for t in S if any(t&u for u in reached)}
        if new==reached:break
        reached=new
    if len(reached)<len(S):
        counts['disconnected']+=1
        return
    for x in sorted(cols,key=lambda i:q[i]):
        if score(H,cols,x,alt):
            counts['expanded_score']+=1
            return
    # Note 49 (1). Choose disjoint blocks in H and use the best
    # point in each block. All comparisons are exact rational ones.
    choices=[]
    for T in rows[1:]:
        A=max(q[y] for y in T)
        options=[]
        for x in T:
            count=sum(x in r and r<=T for r in rows)
            options.append((l**l * count**(l-A),q[x]**l))
        u,v=options[0]
        for a,b in options[1:]:
            if a*v>u*b:u,v=a,b
        choices.append((T,u,v))
    if alt:choices.reverse()
    def covers(start,used,num,den):
        for i in range(start,len(choices)):
            t,u,v=choices[i]
            if used&t:continue
            a,b=num*u,den*v
            if a>=b*l**l or covers(i+1,used|t,a,b):return True
        return False
    if covers(0,frozenset(),1,1):
        counts['blocks']+=1
        return
    raise AssertionError((H,cols,J))

def finish_orders(b,buf,alt):
    C=Counter()
    for line in buf.splitlines():
        G=tuple(int(s,16) for s in line.split())+((1<<b)-1,)
        assert len(G)==b
        validate(G)
        for H in extensions(G,alt):
            C['extensions']+=1
            if alt:validate(H)
            J=list(joins(H))
            if len(J)<7:continue
            C['large']+=1
            cols=mandatory(H,alt)|{2}
            if any(H[i].bit_count()<3 for i in cols):continue
            C['eligible']+=1
            if score(H,cols,2,alt):continue
            C['fixed_fail']+=1
            if any(score(H,cols,x,alt) for x in sorted(cols-{2})):continue
            C['other_fail']+=1
            optional=[i for i in range(len(H)-1)
                      if i not in cols and H[i].bit_count()>=3]
            for k in range(len(optional)+1):
                for extra in combinations(optional,k):
                    verify_columns(H,cols|set(extra),J,alt,C)
    assert C['expanded']==C['disconnected']+C['expanded_score']+C['blocks']
    keys='extensions large eligible fixed_fail other_fail expanded disconnected expanded_score blocks'
    print('lift',b,' '.join(f'{k}={C[k]}' for k in keys.split()),flush=True)
