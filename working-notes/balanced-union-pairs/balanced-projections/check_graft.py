"""Exhaust the projected row patterns in the matching construction."""
from collections import Counter
from itertools import product


def run(n, k, s, q, data_q=None):
    # All main/extra blocks have p-1 bits, the s guard blocks q-1 bits.
    p = data_q or q
    data_bits = (p-1)*(n+k)
    total_bits = data_bits + (q-1)*s
    full = (1 << total_bits)-1
    # Tag bits are stored separately, so these rows describe all remaining bits.
    def encode(tag, levels):
        x, shift = 0, 0
        for i, length in enumerate(levels):
            width = (p if i < n+k else q)-1
            word = (1 << length)-1
            if tag == 2:
                word <<= width-length
            x |= word << shift
            shift += width
        return x
    old = [set() for _ in range(4)]
    new = [set() for _ in range(4)]
    faces = [set() for _ in range(4)]
    b = max(2,s)
    for tag in (0,1,2,3):
        for ends in product((0,p-1), repeat=n+k):
            if tag == 0 and min(ends[:n]) == 0:
                continue
            g = {0:0,1:1,2:q-2,3:q-1}[tag]
            old[tag].add(encode(tag, ends+(g,)*s))
    # For the common real source the old top rows use the full guards, old
    # arms use complementary guards, and every old 00 row fills the main bits.
    for tag in (1,2):
        matching = [{(2*i+tag-1)%n,(2*i+tag)%n} for i in range(n//2)]
        for data in product(range(p), repeat=n+k):
            holes = {i for i in range(n) if data[i] < p-1}
            for guards in product(range(q), repeat=s):
                x = encode(tag, data+guards)
                if max(guards) == 0:
                    legal = not holes or (holes in matching and all(data[i] == 0 for i in holes))
                elif q-1 in guards:
                    legal = len(holes) <= s
                else:
                    legal = len(holes) <= b
                if legal:
                    new[tag].add(x)
                if sum(v<p-1 for v in data)+sum(v<q-1 for v in guards) <= s:
                    faces[tag].add(x)
    for x in range(1 << total_bits):
        unit = (1 << (p-1))-1
        if sum(((x >> ((p-1)*i)) & unit) != unit for i in range(n)) <= b:
            new[3].add(x)
    cells = [first | second for first, second in zip(old,new)]
    checks = 0
    for i in (1,2,3):
        for j in range(4):
            for x,y in product(new[i], cells[j]):
                assert x | y in new[i|j]
                checks += 1
    assert all(faces[t] <= new[t] for t in (1,2))
    for t in (1,2):
        for block in range(n+k):
            assert any((x >> ((p-1)*block)) & ((1 << (p-1))-1) == 0 for x in new[t])
    periods = [z for z in range(1 << total_bits)
               if all(all(x|z in cells[t] for x in cells[t]) for t in (1,2))]
    hist = Counter()
    for z in periods:
        split = [(z >> (i*(p-1))) & ((1 << (p-1))-1) for i in range(n+k)]
        gs = [(z >> (data_bits+j*(q-1))) & ((1 << (q-1))-1) for j in range(s)]
        assert all(x in (0,(1 << (p-1))-1) for x in split)
        assert all(x in (0,(1 << (q-1))-1) for x in gs)
        missing = split[:n].count(0)
        if not any(gs):
            assert missing in (0,n)
        else:
            # Each arm here has an original row with every main bit absent.
            assert missing <= s
        hist['nonzero guard' if any(gs) else 'zero guard'] += 1
    for t in (1,2):
        dest = {d|x for d,x in product(old[0],cells[t])}
        assert len(dest) <= q**s*p**k
    print('N,k,s,q,data_q', (n,k,s,q,p), 'data+guard+tags physical',total_bits+2,
          'old cells',list(map(len,old)), 'new cells', list(map(len,new)),
          'required faces per arm',len(faces[1]),'ordered joins',checks, 'mask counts',dict(hist))


def equalize(degrees):
    # Explicit 1-factorization of the regular even-order graph in the proof.
    top = max(degrees)
    diffs = [v-min(degrees) for v in degrees]
    l = 2*(top-min(degrees)+2)
    holes = set()
    for i,d in enumerate(diffs):
        base = i*l
        holes.update(1 << (base+x) for x in range(l))
        for f in range(d):
            edges = [(l-1,f)]+[((f+t)%(l-1),(f-t)%(l-1)) for t in range(1,l//2)]
            assert sorted(x for e in edges for x in e) == list(range(l))
            holes.update((1 << (base+x)) | (1 << (base+y)) for x,y in edges)
    for i,d in enumerate(degrees):
        for x in range(l):
            loss = sum((h >> (i*l+x)) & 1 for h in holes)
            assert loss == 1+diffs[i]
            assert d+len(holes)-loss == min(degrees)+len(holes)-1
    return len(holes)


def window_inputs():
    # Direct ordinary words of fixed composition, plus independent square-window bits.
    configs=0
    for b in range(2,8):
        for v in (1,2):
            all_window = (1 << (v*b))-1
            cube = range(1 << (v*b))
            for k in range(1,min(3,b)+1):
                visible = sum(1 << (j*v) for j in range(k))
                for word in range(1 << b):
                    read = sum(((1 << v)-1) << (v*j) for j in range(b) if (word >> j) & 1)
                    if (read & visible) != visible:
                        continue
                    # Enumerate the largest cubes by their <visible, uncovered> product.
                    uncovered = all_window ^ read
                    if b*v<=10:
                        groups = {}
                        for u in cube:
                            groups.setdefault(u & visible,set()).add(read | u)
                        assert len(groups)==2**k
                        assert all(g == groups[visible] for g in groups.values())
                        assert len(groups[visible])==2**(v*(b-word.bit_count()))
                    else:
                        assert not (visible & uncovered)
                        assert uncovered.bit_count() == v*(b-word.bit_count())
                    configs+=1
    print('frame words/marked windows checked',configs)


if __name__=='__main__':
    for args in [(2,1,1,3,2),(2,0,1,3,3),(4,1,1,3,2),(4,0,1,3,3),(4,0,2,3,2)]:
        run(*args)
    samples=[equalize(t) for n in range(1,6) for t in product(range(5),repeat=n)]
    print('all deficit profiles up to five points, values 0..4',len(samples),'max repair rows',max(samples))
    window_inputs()
