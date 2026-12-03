"""Finite exact checks of the affine masks, labels and accounting of rare rows."""
from fractions import Fraction
from itertools import combinations
from math import comb
from random import Random


def pairings(size):
    # Circle method. The index size-1 never moves.
    last = size - 1
    for j in range(last):
        yield [(last, j)] + [((j-i) % last, (j+i) % last)
                             for i in range(1, size//2)]


def masks(d, k):
    v = 2**d
    r = 2*(v-1)
    full = (1 << v)-1
    rows = [0]*r
    matched = set()
    for h, pairs in enumerate(pairings(r)):
        if h == k:
            break
        assert sorted(x for ab in pairs for x in ab) == list(range(r))
        for a,(i,j) in enumerate(pairs,1):
            assert tuple(sorted((i,j))) not in matched
            matched.add(tuple(sorted((i,j))))
            m = sum(1 << x for x in range(v) if (x&a).bit_count()%2)
            rows[i] |= m << (h*v)
            rows[j] |= (m ^ full) << (h*v)
    assert all(x.bit_count() == k*v//2 for x in rows)
    assert all(sum((x>>i)&1 for x in rows) == r//2 for i in range(k*v))
    for i,j in combinations(range(r),2):
        hits=(rows[i]&rows[j]).bit_count()
        assert 4*hits == v*(k-int((i,j) in matched))
    return rows


def affine_counts(d):
    v=2**d
    planes=masks(d,1)
    flats={(1 << v)-1}
    for plane in planes:
        flats.update([x&plane for x in flats])
    bydim=[]
    for dim in range(d+1):
        nspaces=Fraction(1)
        for j in range(dim):
            nspaces*=Fraction(2**d-2**j,2**dim-2**j)
        assert nspaces.denominator==1
        expected=int(nspaces)*2**(d-dim)
        bydim.append(expected)
        assert sum(x.bit_count()==2**dim for x in flats)==expected
    assert 0 in flats and len(flats)==sum(bydim)+1
    print('affine flats, dimensions then empty',d,bydim,1,flush=True)


def gram_tests(d,k):
    v=2**d
    rows=masks(d,k)
    r=len(rows)
    gram=[[k*v-2*(x^y).bit_count() for y in rows] for x in rows]
    # On each slice the Gram matrix is v(I-P), P the complementary matching.
    assert all(row[i]==k*v and sum(abs(x) for x in row)==2*k*v
               for i,row in enumerate(gram))
    assert all(sum(row)==0 for row in gram)
    if k*v<=15:
        maximum=0
        for center in range(1<<(k*v)):
            count=sum(4*(center^row).bit_count()<=k*v for row in rows)
            assert count<=8  # exact second moment bound for a quarter-radius cap
            maximum=max(maximum,count)
        print('quarter-radius cap maximum',d,k,maximum,flush=True)
    print('same-size and column balance, pair minima, Gram row norm',d,k,r,
          min((x&y).bit_count() for x,y in combinations(rows,2)),2*k*v,flush=True)


def rare_masks():
    # Main and auxiliary masks depend on different factors. Every cross pair is orthogonal.
    main=masks(2,2)
    aux=masks(2,2)
    dim=8
    N=dim*dim
    X=[sum(1<<(i*dim+j) for i in range(dim) if m>>i&1 for j in range(dim)) for m in main]
    Y=[sum(1<<(i*dim+j) for j in range(dim) if m>>j&1 for i in range(dim)) for m in aux]
    assert all((x&y).bit_count()==N//4 for x in X for y in Y)
    # Labeled totals before collisions, with four old profiles per main mask for illustration.
    for nm,na in ((41,1),(69,7),(125,2)):
        total=len(X)*nm+len(Y)*(N//2+1)*na
        for i in range(N):
            f=sum(nm for a in X if a>>i&1)+sum((N//2)*na for a in Y if a>>i&1)
            assert total-2*f==len(Y)*na
    rng=Random(301405)
    for _ in range(5000):
        final=ideal=0
        aux_used=set()
        for _ in range(rng.randint(1,28)):
            if rng.randrange(2):
                a=rng.choice(X); final|=a; ideal|=a
            else:
                a=rng.choice(Y); aux_used.add(a); ideal|=a
                point=rng.choice([i for i in range(N) if a>>i&1]+[N]); final|=a&~(1<<point)
        assert (ideal^final).bit_count()<=len(aux_used)
    print('rare masks, common intersection size, tag deficits and mixed holes',N,N//4,5000,flush=True)


def shifted_labels():
    rng=Random(301406)
    for b,k in ((128,12),(256,35),(512,48)):
        full=(1<<b)-1
        words=[]
        for j in range(k):
            for _ in range(10000):
                w=sum(1<<p for p in rng.sample(range(b),b//2))
                shifts=[((w<<t)|(w>>(b-t)))&full for t in range(b)]
                if all(b//4 <= (u^w).bit_count() <= 3*b//4 for u in shifts[1:]+words):
                    words.extend(shifts);break
            else:
                raise AssertionError('could not find test word')
        assert len(set(words))==b*k
        assert all(sum(w>>i&1 for w in words)==b*k//2 for i in range(b))
        print('balanced words and all translated labels',b,k,len(words),flush=True)


if __name__=='__main__':
    for dim in range(2,6):
        affine_counts(dim)
        for k in (1,2,3,5):
            gram_tests(dim,k)
    rare_masks()
    shifted_labels()
