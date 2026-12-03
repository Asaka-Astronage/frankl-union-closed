"""Literal joins, conditional probabilities and the independent errors of fair binary paths."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
from math import prod
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from check_tables import block_cube, census, degree, fair, rows, six
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / 'projection-fibres'))
from check_projection import closed_families


def decoded(f, points):
    return Counter(tuple(int(bool(x & (1 << i))) for i in points) for x in f)


def verify_path(table, length):
    total = sum(table.values())
    m = total//2
    assert total == 2*m
    changes = [sum(count for word,count in table.items() if word[i] != word[i+1])
               for i in range(length)]
    flips = [Fraction(value, total) for value in changes]
    assert all(0 < p < 1 for p in flips)
    # Test Markovness against all words, including zero counts.
    for word in product(range(2),repeat=length+1):
        expected = m*prod(p if word[i]!=word[i+1] else 1-p for i,p in enumerate(flips))
        if table[word] != expected:
            return False, False
    assert not m % prod(p.denominator for p in flips)
    h = sum(count for word,count in table.items() if word[0] == word[-1] == 1)
    assert Fraction(h,m) == (1 + prod(1-2*p for p in flips))/2
    if 2*h < m:
        errors = [min(p,1-p) for p in flips]
        assert m*prod(errors) >= 1
        assert h**length >= m**(length-1)
        # Independently bracket the sharp real lower bound by integer root comparison.
        # Concavity calculation is also exact via AM-GM: mean(error)>=geometric mean.
        mean = sum(errors)/length
        assert mean**length >= Fraction(1,m)
        assert (1-2*mean)**length >= 1-Fraction(2*h,m)
        return True,True
    return True,False


def catalogue_paths(n):
    stats = Counter()
    memo = {}
    for mask,w,_ in (six() if n==6 else census(n)):
        if not mask >> ((1<<n)-1):
            continue
        f=rows(mask)
        fair_bits=[i for i in range(n) if 2*degree(f,1<<i)==len(f)]
        if n==6 and len(fair_bits)!=n:
            continue
        stats['families'] += w
        for size in (3,4,5):
            for path in permutations(fair_bits,size):
                if path[0]>path[-1]:
                    continue
                key=tuple(sum((row>>p & 1)<<i for i,p in enumerate(path)) for row in f)
                cache_key=(size,tuple(sorted(key)))
                if cache_key not in memo:
                    table=decoded(f,path)
                    if any(all(word[i]==word[i+1] for word in table) for i in range(size-1)):
                        memo[cache_key]=None
                    else:
                        memo[cache_key]=verify_path(table,size-1)
                result=memo[cache_key]
                if result is not None:
                    stats['fair paths without adjacent twins',size-1] += w
                    stats['Markov',size-1] += w*result[0]
                    stats['Markov negative endpoints',size-1] += w*result[1]
    print('path catalogue',n,dict(stats),flush=True)


def join_two():
    # Both 3-bit supports include their top. Common point is low bit.
    support=[f for f in closed_families(3) if 7 in f and any(not x & 1 for x in f)]
    stats=Counter()
    for left,right in product(support,repeat=2):
        full=tuple(x | ((y & ~1)<<2) for x in left for y in right if (x^y)&1==0)
        lc=[sum((x&1)==v for x in left) for v in range(2)]
        rc=[sum((x&1)==v for x in right) for v in range(2)]
        assert len(full)==lc[0]*rc[0]+lc[1]*rc[1]
        for family,other,counts,side in [(left,rc,lc,0),(right,lc,rc,1)]:
            projected=Counter((x&7) if not side else ((x&1)|((x>>2)&6)) for x in full)
            assert all(projected[x]==other[x&1] for x in family)
        stats['joined']+=1
        if fair(full,[1]):
            assert lc[1]*rc[1]==lc[0]*rc[0]
            stats['fair separator']+=1
            stats['fair separator, nonunit messages']+=lc[0]!=lc[1]
        if fair(full,[1<<i for i in range(5)]):
            assert block_cube(full) and lc[0]==lc[1] and rc[0]==rc[1]
            stats['all fair']+=1
    print('literal 3+3 bags, one shared point',dict(stats))


def channel(q,negative):
    # A chain on q-2 private points has q-1 rows, including both endpoints.
    chain=[(1<<v)-1 for v in range(q-1)]
    top=chain[-1]
    width=q-2
    if negative:
        return [[0],[top|(v<<width) for v in chain],
                [v|(top<<width) for v in chain],[top|(top<<width)]],2*width
    return [chain,[top],[top],chain],width


def chain_control(q, length, explicit):
    # One negative edge and the rest positive: negative endpoint correlation.
    cells=[channel(q,i==0) for i in range(length)]
    table=Counter()
    full=[]
    for word in product(range(2),repeat=length+1):
        options=[c[word[i]+2*word[i+1]] for i,(c,_) in enumerate(cells)]
        table[word]=prod(map(len,options))
        if explicit:
            root=sum(v<<i for i,v in enumerate(word))
            for tail in product(*options):
                row,offset=root,length+1
                for payload,(_,width) in zip(tail,cells):
                    row |= payload<<offset
                    offset+=width
                full.append(row)
    if explicit:
        support=set(full)
        assert len(support)==len(full)
        assert all(x|y in support for x in full for y in full)
        assert table==decoded(full,range(length+1))
    assert verify_path(table,length)==(True,True)
    m=q**length
    h=(m-(q-2)**length)//2
    assert sum(table.values())==2*m
    assert sum(v for w,v in table.items() if w[0]==w[-1]==1)==h
    highest=max((degree(full,1<<i) for i in range(max(full).bit_length())),default=0) if explicit else None
    print('sharp path',q,length,'m,h',m,h,'max degree',highest)


if __name__=='__main__':
    join_two()
    for n in range(3,7):
        catalogue_paths(n)
    for q,length,explicit in [(3,2,True),(3,3,True),(4,3,True),(5,4,False),(17,3,False),(257,3,False)]:
        chain_control(q,length,explicit)
