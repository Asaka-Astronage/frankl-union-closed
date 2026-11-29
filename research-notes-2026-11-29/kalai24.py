"""The two-level 24-point witness. Rows are distinct integer bit masks."""
def subsets(u):
    v=u
    while v:
        yield v
        v=(v-1)&u
    yield 0

def family(empty=False):
    w=(1<<6)-1
    b=(2**10-1)<<6
    z=7<<16
    padding=31<<19
    rows={w|v for v in subsets(b)}
    for i in range(6):
        h=sum(1<<(6+j) for j in range(i,10,6))
        rows.update((w^(1<<i))|v for v in subsets(b^h))
    rows.update(b|padding|z|v for v in subsets(w))
    for j in range(3):
        prefix=b|padding|(z^(1<<(16+j)))
        allowed=w^(1<<j)^(1<<(j+3))
        rows.update(prefix|v for v in subsets(allowed))
        rows.add(prefix|w)
        rows.update(prefix|(w^(1<<i)) for i in range(6))
    if empty:rows.add(0)
    return rows
if __name__=='__main__':
    import sys
    rows=family('--empty' in sys.argv)
    if '--rows' in sys.argv:
        for a in sorted(rows):print(a)
    else:
        for t in (0,17):
            f=[s for s in rows if s.bit_count()>=t]
            c=[sum(s>>i&1 for s in f) for i in range(24)]
            print(t,len(f),c)
        assert len(rows)==3205+('--empty' in sys.argv)
