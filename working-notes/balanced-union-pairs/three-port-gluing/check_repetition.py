"""Check the finite moment certificate and the extra hidden fair bit construction."""
from collections import Counter
from fractions import Fraction
from itertools import product


def grouped(base, step, coefficient):
    sums=Counter()
    for c,d,b in zip(base,step,coefficient):
        sums[d]+=c*b
    return all(v==0 for v in sums.values())


def moments(base,step,b):
    return [sum(c*(d**r)*s for c,d,s in zip(base,step,b)) for r in range(len(set(step)))]


def truncated_checks():
    totals=Counter()
    for step in product((1,2,3),repeat=4):
        for base in product((1,2),repeat=4):
            for b in product((-1,0,1),repeat=4):
                m=moments(base,step,b)
                exact=grouped(base,step,b)
                assert exact==(not any(m))
                totals['integer comparisons']+=1
                totals['valid at every power']+=exact
                totals['last moment needed']+=not any(m[:-1]) and bool(m[-1]) and len(m)>1
    print(dict(totals))
    print('three moment levels',moments((1,2,1),(1,2,3),(1,-1,1)))


def check_gates():
    # full physical row on this one private bit is allowed at all tags.
    # An additional zero at exactly one designated word preserves OR closure.
    low={1,2,12,15}
    high={9,6}
    assert not low & high
    for u in low|high:
        local=[w+16 for w in range(16)]+[u]
        assert all(x|y in local for x in local for y in local)
    for r in (0,1,2,4,12,60):
        gates=sorted(low)+sorted(high)*r
        c=[2**gates.count(u) for u in range(16)]
        n=sum(c)
        assert n==18+2**(r+1)
        for j in range(4):
            b=[2*(u>>j&1)-1 for u in range(16)]
            assert sum(v*w for v,w in zip(c,b))==0
            assert grouped([1+int(u in low) for u in range(16)],
                           [1+int(u in high) for u in range(16)],b)
        observed=[c[u]+c[u+8] for u in range(8)]
        a,h=observed[1]+observed[5],observed[3]+observed[7]
        assert (a,h)==(4+2**r,5) and all(observed[u]-observed[7-u]==1 for u in (1,2,4,7))
        if r<=4:
            top=(1<<len(gates))-1
            rows=set()
            for u in range(16):
                variable=sum(1<<z for z,v in enumerate(gates) if v==u)
                s=variable
                while True:
                    rows.add(u|((top^s)<<4))
                    if s==0:break
                    s=(s-1)&variable
            assert len(rows)==n and all(x|y in rows for x in rows for y in rows)
            degrees=[sum(x>>i&1 for x in rows) for i in range(4+len(gates))]
            assert degrees[:4]==[n//2]*4
            assert max(degrees[4:])==n-1
        print('four common gates',r,'h,a',h,a,'observed counts',observed,'largest private frequency',Fraction(n-1,n))


def symmetric_critical():
    # 10 private points per component; two five-point halves.
    full=1023
    H={full}|{full^(1<<j) for j in range(10)}
    A=H|{31|(v<<5) for v in range(32)}
    B=H|{(31<<5)|v for v in range(32)}
    cells=[H,A,B,H]
    assert all(x|y in cells[u|v] for u in range(4) for v in range(4) for x in cells[u] for y in cells[v])
    assert list(map(len,cells))==[11,37,37,11]
    assert 11**3<37**2
    for r in (1,3,12):
        sizes=[len(c)**r for c in cells]
        ds=[sum(sum(z>>i&1 for z in c)*len(c)**(r-1) for c in cells) for i in range(10)]
        assert len(set(ds))==1 and 2*ds[0]>sum(sizes)
        print('zero skew after independent third bit',r,'h,a',2*sizes[3],2*sizes[1],
              'each original private frequency',Fraction(ds[0],sum(sizes)))


def several_leading_words():
    # One private bit. A row is (first tag, second tag, w, t, private).
    a=[{0,1} if v&1 else {0} for v in range(4)]
    b=[{int(v!=0)} for v in range(4)]
    f={0}
    for v in range(4):
        for arm,c in ((1,a[v]),(2,b[v]),(3,{0,1})):
            f.update(arm+4*v+16*z for z in c)
    assert all(x|y in f for x in f for y in f)
    # Equal weight for the eight high words, uniform inside their local cells.
    high={arm+4*v+16*z:Fraction(1,8*len(c)) for v in range(4)
          for arm,c in ((1,a[v]),(2,b[v])) for z in c}
    assert all(sum(p for row,p in high.items() if row>>j&1)==Fraction(1,2) for j in range(5))
    mixed=[len({x|y for x in u for y in v}) for u in a for v in b]
    mixed_bits=Fraction(mixed.count(2),len(mixed))
    input_bits=Fraction(sum(len(c)==2 for c in a+b),8)
    assert mixed_bits/input_bits==Fraction(1,2)
    print('multiple high words local relaxation: physical rows',len(f),
          'weighted marginals all 1/2; mean arm log size',input_bits,
          'independent mean mixed log size',mixed_bits,'maximum mixed size',max(mixed))


if __name__=='__main__':
    truncated_checks()
    check_gates()
    symmetric_critical()
    several_leading_words()
