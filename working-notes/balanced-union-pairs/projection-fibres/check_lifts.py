"""Integer type lifts and local witnesses. All integers are masks unless noted."""
from collections import Counter
from functools import reduce
from itertools import combinations, permutations, product
from math import prod
from operator import or_
from check_projection import closed_families, entropy, monotone


def type_upset(rows, counts):
    base=tuple(x for x,c in zip(rows,counts) for _ in range(c))
    crit=set(permutations(base))
    return [u for u in product(rows,repeat=len(base)) if
            any(all(not (s & ~t) for s,t in zip(v,u)) for v in crit)]


def type_tests():
    # One cut-tag; two remaining data coordinates. Each parent has integer mass t.
    for t in (2,3,4):
        cn=Counter()
        for shape in closed_families(3):
            p=[s for s in shape if not s & 4]
            q=[s^4 for s in shape if s & 4]
            if not (p and q) or max(len(p),len(q))>t: continue
            def comps(k):
                for cuts in combinations(range(1,t),k-1):
                    yield tuple(b-a for a,b in zip((0,)+cuts,cuts+(t,)))
            for a,b in product(comps(len(p)),comps(len(q))):
                w=dict(zip(p,a))
                w.update({s|4:n for s,n in zip(q,b)})
                if not monotone(w): continue
                aa,bb=type_upset(p,a),type_upset(q,b)
                za={tuple(x|y for x,y in zip(s,u)) for s in aa for u in bb}
                assert all(z in q for u in za for z in u)
                pwr=max(prod(v**v for v in a),prod(v**v for v in b))
                assert all(prod(w[z|4] for z in u)>=pwr for u in za)
                # Any individual increasing bit, selected to define a binomial tail.
                for bit in (1,2):
                    k=max(sum(v for s,v in zip(p,a) if s&bit),sum(v for s,v in zip(q,b) if s&bit))
                    assert all(sum(bool(s&bit) for s in u)>=k for u in za)
                    num=sum(prod(w[z|4] for z in u) for u in za)
                    tail=sum(prod(w[z|4] for z in u) for u in product(q,repeat=t)
                             if sum(bool(s&bit) for s in u)>=k)
                    assert len(za)*pwr<=num<=tail
                cn['weighted cuts']+=1
                cn['unequal entropy']+=prod(v**v for v in a)!=prod(v**v for v in b)
                cn['mixed words']+=len(za)
                cn['balanced data']+=all(sum(v for s,v in zip(p,a) if s&bit)+
                                         sum(v for s,v in zip(q,b) if s&bit)<=t for bit in (1,2))
        print('exact product type, t',t,dict(cn))


def min_table():
    gens={7,11,13}
    def score(s):
        return 2*(bool(s&1)+3*s.bit_count())-13
    neg=[s for s in range(16) if score(s)<0]
    groups={}
    for flags in product((0,1),repeat=len(neg)):
        f={s for flag,s in zip(flags,neg) if flag}
        if not f:
            continue
        while True:
            new=f|{s|v for s in f for v in f|gens}
            if f==new: break
            f=new
        key=(int(0 in f),int(1 in f),sum((1<<i) in f for i in (1,2,3)))
        val=sum(map(score,f))
        groups[key]=min(groups.get(key,val),val)
        assert val>=0 and (val or len(f)==16)
    print('three-triple paper table order (#empty, #central singleton) then 0..3 leaf singletons')
    for key in product((0,1),repeat=2):
        print(key,[groups.get((*key,n)) for n in range(4)])


def entropy_constants():
    # kappa_5(1/8)>9/5 after clearing the integer entropy denominators.
    d=8**5
    u=7**5
    assert 8*u>d
    assert d**(5*8*d)*7**(9*7*d) > u**(5*8*u)*(d-u)**(5*8*(d-u))*8**(9*8*d)
    assert 49*32**22 < 100*31**22 < 51*32**22
    print('scalar constants: kappa5 > 9/5, 0.49 < (31/32)^22 < 0.51')


def contrast(bits,p):
    # Exactly fair outside the union of 00, and at the two tags.
    h=1<<bits
    n=(p+h//2-1).bit_length()
    full=(1<<n)-1
    outside=(1<<bits)-1
    topdata=full|(full<<n)
    tpos=2*n
    epos=tpos+bits
    d={topdata|(u<<tpos) for u in range(h)}
    high={topdata|(outside<<tpos)|(u<<epos) for u in range(h)}
    a,b=set(),set()
    for s in range(h):
        size=p+(h//2 if s==outside else 0)
        for v in range(full-size+1,full+1):
            fixed=(outside<<tpos)|(s<<epos)
            a.add(fixed|full|(v<<n))
            b.add(fixed|v|(full<<n))
    cells=(d,a,b,high)
    for i,f in enumerate(cells):
        for j,g in enumerate(cells[:i+1]):
            assert all(x|y in cells[i|j] for x in f for y in g)
    assert len(a)==len(b)==p*h+h//2
    total=len(a)+h
    assert all(sum(bool(s&(1<<(epos+k))) for f in cells for s in f)==total for k in range(bits))
    assert len({(x|y)>>epos for x in a for y in b})==h
    # Each mixed output contains all private 00 bits, and has a unique 11 lift.
    mixed={x|y for x in a for y in b}
    private=outside<<tpos
    assert all(z & private == private for z in mixed)
    assert len(mixed)==h and len({z>>epos for z in mixed})==h
    assert all(sum(t>>epos == z>>epos for t in high)==1 for z in mixed)
    print('contrast: q,h,a, largest arm fibre, top fibre',h,h,len(a),p+h//2,1)
    assert max(h,p+h//2)**95*h**4>=len(a)**4


def duplicate_blocks():
    # Realize the local-degree obstruction on d triple blocks.
    # Repeated labels stand for separate coatoms of an auxiliary set.
    for d in (1,2,3):
        blocks=[7<<(3*i) for i in range(d)]
        u=8**d-1
        bottom={reduce(or_,t,0) for t in product(*[(0,k) for k in blocks])}
        bad={u}
        lows=[{reduce(or_,t,0) for t in product(*[(0,1<<(3*i+j),k) for i,k in enumerate(blocks)])}
              for j in range(3)]
        copies=3**(d-1)
        top=set(range(u+1))
        types=[(bottom,1),(top,1),(bad,copies)]+[(f,1) for f in lows]
        for f,_ in types:
            assert all(x|y in f for x in f for y in bottom|f)
        total=sum(len(f)*c for f,c in types)
        assert all(2*sum(c*sum(bool(x&(1<<i)) for x in f) for f,c in types)==total for i in range(3*d))
        print('triple blocks: d, total rows, stuck rows, repeatable packet',d,total,copies,10*copies)


if __name__=='__main__':
    type_tests()
    min_table()
    entropy_constants()
    for args in ((1,128),(3,128)): contrast(*args)
    duplicate_blocks()
