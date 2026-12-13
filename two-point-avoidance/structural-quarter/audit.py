"""Physical replay of all pointed catalog types, plus structured test cases."""
from verify import *
from pathlib import Path
import gzip
from itertools import permutations
def catalog():
    C=Counter();rows=Counter();examples=[]
    for line in open('../../entropy-and-boundary/coupled-record-audit/inputs/catalog.jsonl'):
        s,n,m,g=json.loads(line)
        F=closure(g)
        assert irreducibles(F)==set(g) and max(F)==(1<<n)-1
        assert all(y in mandatory(F) for y in bits(max(F)-1))
        assert check(F,1,C,core=not s)==s
        if s:assert len(F)==65
        rows[s,len(g),n]+=1
        # Enumerate the admissible single-column extensions. They commute.
        a=sum(not t&1 for t in F)
        for t in F-{0,max(F)}:
            h=sum((z&t)==z for z in F)
            E={z if (z&t)==z else z|(1<<n) for z in F}
            if h>=a:
                C['optional']+=1
                assert closure(E)==E
                q=scores(E,1)
                assert max(q.values())>=s
                if s==0 and max(q.values())>0:assert 65*max(q.values())>len(E)
                if max(q.values())==s:C['preserved']+=1
    print('catalog',dict(C),sorted(rows.items()),flush=True)
    assert C['eq']==455 and C['tests']==481

def stats():
    total=Counter()
    for i in range(8):
        p=Path(f'finish{i}.log')
        with (p.open() if p.exists() else gzip.open(str(p)+'.gz','rt')) as file:
            for row in file:
                if row.startswith('record'):continue
                v=row.split()
                if v[0]=='depth':total.update({a:int(b) for a,b in zip(v[2::2],v[3::2])})
                if v[0]=='bases':total.update({a:int(b) for a,b in zip(v[::2],v[1::2])})
    print('branch',dict(total),flush=True)
    assert total['equal']==1421124 and not total['unfair'] and not total['violations']

def special():
    C=Counter()
    for m in range(3,11):
        for r in range(3,m+1):
            A=(1<<r)-1;x=1<<m
            f={0,A}|{x+t for t in range(1,x)}
            assert check(f,x,C,deep=m<=7)==1
            assert len(f)==x+1
    print('infinite strict example',dict(C))
    C=Counter()
    # All H on a triple in the two-row lift, optional tags and products.
    for b in range(256):
        H={i for i in range(8) if b>>i&1}
        if 7 not in H or any(i|j not in H for i in H for j in H):continue
        for y in (0,16):
            F={0,7}|{8|y|t for t in H}
            if any(all(t&z for t in H) for z in (1,2,4)):continue
            for p in (0,32):
                E=F|{t|p for t in F}
                check(E,8,C)
    print('lift traces',dict(C))
    # Generated rank-4 examples with full traces, and non-graded subfamilies.
    rng=random.Random(99107);C=Counter()
    for n in range(5,10):
        top=(1<<n)-1
        for _ in range(250):
            g=[top^sum(t) for t in combinations(bits(top),3) if rng.random()<.12]
            if not g or reduce(operator.and_,g) or join(g)!=top:continue
            F=closure(g)
            assert height(F)<=4
            d={y:sum(bool(t&y) for t in F) for y in bits(top)}
            for y in d:
                if d[y]==max(d.values()):check(F,y,C)
    print('height-four dense',dict(C))
    # Direct products of nonmodular pentagons.
    C=Counter()
    for k in (1,2,3):
        P={0,1,3,6,7}
        F={sum(v<<(3*i) for i,v in enumerate(t)) for t in product(P,repeat=k)}
        assert F==closure(F)
        for x in bits(max(F)):
            if sum(bool(t&x) for t in F)*5==3*len(F):check(F,x,C)
    print('pentagon products',dict(C))

if __name__=='__main__':
    stats();catalog();special()
