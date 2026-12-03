"""Exact top-face, mixed-image, degree and deterministic auxiliary checks."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import prod


def bitword(word, stages, right=False):
    out = 0
    offset = 0
    for t, q in zip(word, stages):
        part = (1 << t) - 1
        if right:
            part <<= q - 1 - t
        out |= part << offset
        offset += q - 1
    return out


def census(stages, s):
    words = list(product(*(range(q) for q in stages)))
    index = {x: i for i, x in enumerate(words)}
    top = tuple(q - 1 for q in stages)
    near = {x for x in words if sum(i != j for i, j in zip(x, top)) <= s}
    left = [bitword(w, stages) for w in words]
    right = [bitword(w, stages, True) for w in words]
    union_indices = [[index[tuple(map(max, x, y))] for y in words] for x in words]
    dim = sum(q - 1 for q in stages)
    scopes = []
    for cols in combinations(range(len(stages)), min(len(stages), s)):
        mask = bitword(tuple(top[i] if i in cols else 0 for i in range(len(stages))), stages)
        expected = {p & mask for p in left}
        scopes.append((mask, expected))
    by_degrees = defaultdict(list)
    selected = []

    def visit(i, selected_mask):
        if i < 0:
            for mask, expected in scopes:
                assert {left[j] & mask for j in selected} == expected
            degree = tuple(sum((left[j] >> k) & 1 for j in selected) for k in range(dim))
            by_degrees[(len(selected), degree)].append(selected_mask)
            return
        if words[i] not in near:
            visit(i - 1, selected_mask)
        if all(union_indices[i][j] == j or selected_mask >> union_indices[i][j] & 1 for j in selected):
            selected.append(i)
            visit(i - 1, selected_mask | (1 << i))
            selected.pop()

    visit(len(words) - 1, 0)
    # Direction reversal interchanges the physical degrees inside each block.
    def reverse(d):
        out = []
        offset = 0
        for q in stages:
            out.extend(reversed(d[offset:offset+q-1]))
            offset += q-1
        return tuple(out)
    totals = Counter()
    for (a, degree), group in list(by_degrees.items()):
        target = tuple(a-e for e in reverse(degree))
        for f, g in product(group, by_degrees.get((a,target), [])):
            A = [left[j] for j in range(len(words)) if f >> j & 1]
            B = [right[j] for j in range(len(words)) if g >> j & 1]
            J = {x | y for x in A for y in B}
            assert all(sum((x>>k)&1 for x in A+B) == a for k in range(dim))
            for scope, _ in scopes:
                assert {z & scope for z in J} == {((x | y) & scope) for x in left for y in right}
            totals['balanced ordered pairs']+=1
            totals['proper pairs']+=a<len(words)
            totals['mixed full product']+=len(J)==prod(1+q*(q-1)//2 for q in stages)
    print('grid census',stages,'s',s,'closed top-face supports',sum(map(len,by_degrees.values())),dict(totals),flush=True)


def gadget(d):
    full = (d-1,)*d
    S = [w for w in product(range(d),repeat=d) if w.count(d-1)!=1]
    assert len(S)==d**d-d*(d-1)**(d-1)
    for i in range(d):
        assert len(set(Counter(w[i] for w in S).values()))==1
    for w in product(range(d),repeat=d):
        if sum(x!=d-1 for x in w)<=d-2:
            assert w.count(d-1)!=1
    if d==3:
        A=[bitword(w, (d,)*d) for w in S]
        B=[bitword(w, (d,)*d,True) for w in S]
        c=Counter(sum(((x>>(2*j))&1)<<j for j in range(3)) for x in A+B)
        out={x|y for x in A for y in B}
        assert len(out)==64 and tuple(c[i] for i in range(8))==(9,1,1,4,1,4,4,6)
        print('three-block gadget',len(S),len(out),'fair triple',tuple(c[i] for i in range(8)))
    # Independent box counts by direct integration for every principal ideal.
    size=[0]*(d**d)
    for w in S:
        idx=0
        for x in w:idx=d*idx+x
        size[idx]=1
    for i in range(d):
        stride=d**i
        for j in range(d**d):
            if j//stride%d:
                size[j]+=size[j-stride]
    arities=defaultdict(set)
    for w in S:
        idx=0
        for x in w:idx=d*idx+x
        k=w.count(d-1)
        h=d**k-k*(d-1)**(k-1) if k else 1
        assert size[idx]==h*prod(x+1 for x in w if x<d-1)
        arities[size[idx]].add(d-k)
    good={n:arities[n] for n in arities if len(S)-n in arities}
    assert len(good)==d-1 and all(s=={1} for s in good.values())
    print('principal ideals direct',d,'rows',len(S),'proper complementary sizes',sorted(good))


def degree_spectrum(d):
    sets=[{1}]
    for _ in range(d):
        sets.append({x*y for x in sets[-1] for y in range(1,d)})
    a=d**d-d*(d-1)**(d-1)
    levels=defaultdict(set)
    for m,products in enumerate(sets):
        k=d-m
        if k==1:continue
        h=d**k-k*(d-1)**(k-1) if k else 1
        for size in products:
            levels[h*size].add(m)
    good={n:levels[n] for n in levels if a-n in levels}
    max_arity=max(max(arity) for arity in good.values())
    print('ideal spectrum',d,'rows',a,'nonempty ideal sizes',len(levels),
          'proper complementary sizes',len(good),'max arity',max_arity,flush=True)
    assert len(good)==d-1 and max_arity==1


if __name__=='__main__':
    for stages in ((3,),(3,3),(3,4),(3,5),(3,3,3),(3,3,4)):
        for s in range(1,len(stages)+1):
            # The seven-point grid with s=1 already has 28 optional words.
            if stages==(3,3,4) and s==1: continue
            census(stages,s)
    for d in (3,4,5,6):gadget(d)
    for d in range(3,15):degree_spectrum(d)
