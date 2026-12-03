"""Independent integer checks for the local-to-global construction in theorem 3."""
from fractions import Fraction as F
from functools import reduce
from itertools import product
from math import comb, factorial, isqrt
from operator import and_, or_


def low_masks(length, size):
    """Initial segment of the subset lattice, including the empty set."""
    return tuple(range(size)) if 1 <= size <= 1 << length else ()


def aux_pairs(z, w):
    axes = [(i, 0) for i in range(w)] + [(0, j) for j in range(1, w)]
    left = z - len(axes)
    assert 0 <= left <= (w - 1) ** 2
    return axes + [(1 + i // (w-1), 1 + i % (w-1)) for i in range(left)]


def constants(t, n, c0, w):
    k = n + 4*t + c0 + w - 2
    b, g = 2*k, k+1
    nplus = (2*t + 2)*b-1
    high = 6*t + c0 + 2*g + 2*w + n + 1
    up, um = w+4, g+2*t+1
    z = nplus + 2*um - high - 1
    return k, nplus, high, up, um, z


def reduced_join(xs, ys):
    """Exact pair image. Bits forced by the other fibre are unobservable."""
    common_x = reduce(and_, xs)
    common_y = reduce(and_, ys)
    px = {x | common_y for x in xs}
    py = {y | common_x for y in ys}
    return {x | y for x in px for y in py}


def check_instance(t, d, old_a, old_b, padding=2, exact_quadratic=False, bundle=1, repair=False):
    c_old = {a|b for a in old_a for b in old_b}
    assert all(reduced_join(s,s) == s for s in (old_a,old_b))
    assert set(map(len, (old_a,old_b))) == {len(old_a)}
    w = 27*t
    q = (500*t-1).bit_length()
    common_size = 2*bundle if bundle>1 else 0
    store_bits = 16 if repair else 0
    assert not repair or bundle > 1
    n = 4*t*bundle + d + 4*q + 2 + padding + common_size + 2*store_bits
    extra_mixed = (bundle+1)**2-1 if repair else 0
    k, nplus, high, up, um, z = constants(t, n, len(c_old)+extra_mixed, w)
    assert max(k,w) <= (1 << q)
    ip = [0, 2*q+1]
    jp = [i+q for i in ip]
    ep = [i+2*q for i in ip]
    xo = [(2**(2*q+1)-1)<<i for i in ip]
    full_aux = xo[0]|xo[1]
    aux_offset = d
    offset = d+4*q+2
    store_offset = offset+common_size
    stores = [((1<<store_bits)-1)<<(store_offset+i*store_bits) for i in (0,1)]
    both_stores = stores[0]|stores[1]
    tag_offset = store_offset+2*store_bits
    blocks = [((1<<bundle)-1)<<(offset+i*bundle) if common_size else 0 for i in (0,1)]
    both_blocks=blocks[0]|blocks[1]
    full = (1 << n)-1
    full_old = (1<<d)-1
    cell = [(2**(t*bundle)-1)<<(i*t*bundle) for i in range(4)]
    row = [cell[0]|cell[1], cell[2]|cell[3]]
    col = [cell[0]|cell[2], cell[1]|cell[3]]
    all_tags = col[0]|col[1]

    def data(old, aux, block=both_blocks, store=both_stores):
        return old | (aux<<aux_offset) | block | store

    fibres = {}
    for i, old in enumerate((old_a, old_b)):
        fibres[row[i]] = {data(x,xo[i],blocks[i],stores[i]) for x in old}
        if common_size:
            fibres[row[i]].add(data(full_old,xo[i]))
    bstore = 0
    if repair:
        bstore, rem = divmod(nplus+z+high-2*bundle-1, 2)
        assert rem == 0 and 0 < bstore < 1<<store_bits
        for i in (0,1):
            other_offset = store_offset+(1-i)*store_bits
            holes = [0]+[1<<(offset+i*bundle+j) for j in range(bundle)]
            fibres[row[i]].update(data(full_old,xo[i],blocks[i]^hole,
                                       both_stores^(j<<other_offset))
                                  for hole in holes for j in range(bstore))
    plus_complete = set()
    for i in (0,1):
        fibre = {data(full_old,full_aux ^ (j<<ip[1-i]) ^ (e<<ep[i]))
                 for j in low_masks(q,k) for e in (0,1)}
        plus_complete.update(fibre)
        for tag in range(4*t):
            bit = ((1<<bundle)-1)<<(tag*bundle)
            if bit & row[i] & col[0]:
                fibres[col[0]^bit] = fibre
    fibres[col[0]] = plus_complete
    fibres[col[1]] = {data(full_old, full_aux ^ (a<<jp[0]) ^ (b<<jp[1]))
                      for a,b in aux_pairs(z,w)}
    assert sum(len(v) for key,v in fibres.items() if key & ~col[0] == 0) == nplus
    # Generate every distinct join from the actual pure fibres. Iterate until fixed.
    direct = {s:set(v) for s,v in fibres.items()}
    passes = 0
    while True:
        prior = sum(map(len,direct.values()))
        snapshot = [(s, set(v)) for s,v in direct.items()]
        for j,(sx, x) in enumerate(snapshot):
            for sy,y in snapshot[:j+1]:
                if repair and sx == sy and sx in row:
                    # Partition by all bits except the other side's storage.
                    # In each piece the storage is either zero, full, or full XOR
                    # [0,bstore). Its self-join is exact because [0,bstore)
                    # is intersection-closed and all diagonal pairs occur.
                    movable = stores[1-row.index(sx)]
                    pieces = {}
                    for value in x:
                        pieces.setdefault(value & ~movable,set()).add(value & movable)
                    code = {movable^(j<<(store_offset+(1-row.index(sx))*store_bits))
                            for j in range(bstore)}
                    for choices in pieces.values():
                        assert choices in ({0}, {movable}, code, code|{0})
                    merged = set()
                    for u,cu in pieces.items():
                        for v,cv in pieces.items():
                            if cu == cv:
                                patterns = cu
                            elif len(cu)>1 and len(cv)>1:
                                patterns = code
                            else:
                                patterns = reduced_join(cu,cv)
                            merged.update(u|v|p for p in patterns)
                    direct[sx].update(merged)
                else:
                    direct.setdefault(sx|sy,set()).update(reduced_join(x,y))
        if sum(map(len,direct.values())) == prior:
            break
        passes += 1
    for s,v in fibres.items():
        assert direct[s] == v
    pure = {x | (s<<tag_offset) for s,v in fibres.items() for x in v}
    mixed = {x | (s<<tag_offset) for s,v in direct.items() if s not in fibres for x in v}
    extra = {full} | {full^(1<<i) for i in range(n)}
    assert not (pure & mixed or (pure|mixed) & extra)
    tall = mixed|extra
    assert len(tall) == high
    assert len(direct[all_tags]) == len(c_old)+extra_mixed
    pop = pure|tall
    M = len(pop)
    for j in range(4*t*bundle):
        b = 1<<(tag_offset+j)
        assert sum(not (x&b) for x in tall) == (up if col[0]&(1<<j) else um)
        assert M-2*sum(bool(x&b) for x in pop) == 1
    assert 2*(len(old_a)+int(bool(common_size))+(bundle+1)*bstore)+nplus+z+high == M
    if repair:
        for j in range(common_size):
            bit = 1<<(offset+j)
            assert M-2*sum(bool(x & bit) for x in pop)==1
    arms = [{x|(s<<tag_offset) for x in direct[s]} for s in row]
    centres = [reduce(or_,v) for v in arms]
    assert all(c in v for c,v in zip(centres,arms))
    assert (centres[0]&centres[1]).bit_count()==d+common_size+2*store_bits
    for i in (0,1):
        assert len({x&~centres[1-i] for x in arms[i]}) == 1
        assert min((x^centres[i]).bit_count() for x in pop-arms[i]) >= (t-1)*bundle
    if exact_quadratic:
        for x in pop:
            for y in pop:
                assert (x|y) in pop
    minsize = min(x.bit_count() for x in pop)
    total = sum(x.bit_count() for x in pop)
    print('lift,t,bundle,d,m,c0',t,bundle,d,len(old_a),len(c_old),'n,M,high,min,mean,closure passes',
          n,M,high,minsize,F(total,M),passes,'repaired W points',common_size if repair else 0)
    return M


def capacity():
    # Large c0 tests include the general leakage exponent. Use only integers.
    cases = 0
    for e in (6,10,16,30,80,250,1000):
        t = 1<<e
        q = (1000*t*t-1).bit_length()
        n = 4*t + 20*e + 4*q + 2
        for c in (1, t//4, t, t*isqrt(t), t*t//4, t*t):
            w = 100*(t+isqrt(t*c)+1)
            k, p, h, up, um, z = constants(t,n,c,w)
            assert 2*w-1<=z<=w*w and max(k,w)<=1<<q
            assert z-p+4*k+2*up-h == p-z+2*um-h == 1
            assert p+z+h < 1300*(t*t+t*c)
            cases += 1
    print('capacity/exact deficits/generalized leakage',cases)


def code_table():
    # Rational checks of the type-code input near K=2/3.
    examples = [(835,59,106)]
    for r in (10**5,10**7,10**10):
        d = r//9-isqrt(r)
        # Twice the product b*(r-d-b) crosses the lower bound here.
        lo, hi = 0, (r-d)//2
        while hi-lo>1:
            mid = (lo+hi)//2
            if 2*mid*(r-d-mid)>d*(r-d):
                hi = mid
            else:
                lo = mid
        examples.append((r-d-hi,hi,d))
    for a,b,d in examples:
        r=a+b+d
        A,B,D=(F(x,r) for x in (a,b,d))
        same = (comb(a+d,2)+comb(b+d,2)-2*comb(d,2))/F(comb(r,2))
        mixed = 2*D*(1-D)+2*A*B
        K = 1-mixed/(1-D)
        assert same<1-D and K>F(2,3)
        avg = (1-D)*F(3,4)
        print('local counts',a,b,d,'K,pure marginal at s=1/2',K,avg)


def type_check():
    # Direct word enumeration checks the upper closure, exact count and mean drift.
    old = (0,1,2,3)
    for base in ((0,1),(1,3),old):
        wt = [2**x.bit_count() for x in base]
        # For the 4-letter alphabet the 9-place type has 262144 candidate words.
        b = sum(wt)
        minimum = sum(v*x.bit_count() for v,x in zip(wt,base))
        reference = factorial(b)
        for w in wt:
            reference //= factorial(w)
        types = {}
        # An upper word admits the base multiset iff there is a perfect matching.
        # Hall on the four letter types checks it exactly.
        masks = []
        for choice in range(1,1<<len(base)):
            need = sum(v for j,v in enumerate(wt) if choice>>j&1)
            allowed = sum(1<<j for j,y in enumerate(base)
                          if any(x&y==x for i,x in enumerate(base) if choice>>i&1))
            masks.append((allowed,need))
        for word in product(range(len(base)),repeat=b):
            count = tuple(word.count(i) for i in range(len(base)))
            if count not in types:
                good = all(sum(x for i,x in enumerate(count) if s>>i&1)>=v for s,v in masks)
                types[count] = [good,0]
            types[count][1] += 1
        total = moment = 0
        for count,(good,number) in types.items():
            if not good: continue
            h = sum(v*x.bit_count() for v,x in zip(count,base))-minimum
            assert h>=0 and number*(2**h)<=reference
            total += number
            moment += h*number
        assert total>=reference
        print('finite upper type',base,'length,base count,count,mean excess',b,reference,total,F(moment,total))


if __name__=='__main__':
    for t,d,a,b in ((3,3,{1,7},{3,7}), (4,4,{1,3,5,7,15},{2,6,10,14,15}),
                      (6,4,set(range(16)),set(range(16)))):
        check_instance(t,d,a,b)
    for s in (2,4,9):
        check_instance(3,3,{1,7},{3,7},bundle=s)
    for t,s in ((2,2),(3,2),(2,3)):
        check_instance(t,3,{1,7},{3,7},bundle=s,repair=True)
    capacity()
    code_table()
    type_check()
