"""Verify the cyclic-window section and rational padding of an embedded table."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb

TABLES = (
    (0, 8, 11, 13, 14, 15),
    (0, 8, 11, 13, 14, 15, 24, 25, 26, 27, 28, 29, 30, 31),
    (0, 28, 31, 42, 49, 57, 58, 59, 60, 61, 62, 63),
)


def window(rows, d):
    n = 2*(d+2)+1
    full = (1<<n)-1
    guards = 1 | (1<<(d+1))
    base = {guards | (((1<<d)-1-x)<<1) for x in rows}
    holes = {((h<<i) | (h>>(n-i))) & full for h in base for i in range(n)}
    core = set(holes)
    for h in holes:
        core |= {v & h for v in core}
    assert all((u&v) in core for u in core for v in core)
    kept = [((full^x)>>1) & ((1<<d)-1) for x in core if x&guards==guards]
    assert sorted(kept)==sorted(rows)
    freq = {F(sum(not (x>>i&1) for x in core),len(core)) for i in range(n)}
    assert len(freq)==1
    return n,core,freq.pop()


def top_size(b,q,s):
    return sum(comb(b,i)*(q-1)**i for i in range(s+1))


def padding(table, q, s):
    d=max(table).bit_length()
    n,core,p=window(table,d)
    assert all((u|v) in table for u in table for v in table)
    mask=sum(1<<i for i in (1,2,3))
    moment=F(sum((-1)**((x&mask).bit_count()) for x in core),len(core))
    limit=(moment-(2*p-1))/(2*(2-p))
    for r in range(1,200):
        blocks=2*n*r
        if n*r<=s:continue
        L=len(core)**r
        H=top_size(blocks,q,s)
        beta=F(top_size(blocks-1,q,s-1),H)
        hi=2-q*beta
        if hi<=1:continue
        lam=(1-p)/(hi-p)
        ratio=(lam/H)/((1-lam)/L)
        if ratio<=1:continue
        # One marker height per copy. Base rows occur 'plain' times,
        # high words occur 'normalizer' times.
        plain=ratio.denominator
        normalizer=ratio.numerator
        multiple=(q+normalizer-1)//normalizer
        plain*=multiple
        normalizer*=multiple
        a=plain*L+normalizer*H
        assert F(normalizer*H,a)==lam
        for k in range(1,q):
            assert (1-lam)*p+lam*((1-k*beta)+(1-(q-k)*beta))==1
        # Check three chosen physical coordinates at position 1. H is the same
        # length family in both arms; account for arbitrary s without expansion.
        counts=Counter()
        for tr in product(range(q),repeat=3):
            missing=sum(x<q-1 for x in tr)
            if missing>s:continue
            ext=top_size(blocks-3,q,s-missing)
            for t in (1,q-1):
                u=sum((x>=t)<<j for j,x in enumerate(tr))
                counts[u]+=normalizer*ext
        counts[0]+=plain*L                 # B's inactive half
        for v in core:
            counts[((~v)>>1)&7]+=plain*len(core)**(r-1)
        c=tuple(counts[i] for i in range(8))
        assert sum(c)==2*a and min(c)>0
        assert all(sum(c[u] for u in range(8) if (u>>j)&1)==a for j in range(3))
        actual=F(sum((-1)**(3-u.bit_count())*c[u] for u in range(8)),2*a)
        if actual>=0:continue
        print('table',len(table),'n, core, p',n,len(core),p,'q,s,r',q,s,r,
              'marker stages',normalizer,'unconditional moment',actual,'limit',limit,
              'section multiplicity',plain*len(core)**(r-1),flush=True)
        assert limit<0
        return
    raise AssertionError('no verified parameter')


def tiny_markers():
    # Enumerate every two-group allocation to a marker of up to four levels,
    # using every nonempty upper set on the data chain {0,1,2}.
    count=0
    for n in range(1,5):
        for cuts in product(range(3),repeat=n):
            left=[(i,x) for i,c in enumerate(cuts) for x in range(c,3)]
            right=[(n-1-i,x) for i,c in enumerate(cuts) for x in range(c,3)]
            for arm in (left,right):
                rowset=set(arm)
                assert all((max(i,j),max(x,y)) in rowset for i,x in arm for j,y in arm)
            for t in range(1,n):
                assert sum(i>=t for i,x in left)+sum(i>=n-t for i,x in right)==len(left)
            count+=1
    print('small literal marker tables',count)
    # Exhaust all two-component lexicographic mergers of two-level markers.
    count=0
    for cuts1,cuts2 in product(product(range(3),repeat=2),repeat=2):
        for side in (0,1):
            family={(2*i+j,x,y) for i,j in product(range(2),repeat=2)
                    for x in range(cuts1[i^side],3) for y in range(cuts2[j^side],3)}
            assert all(tuple(map(max,row,other)) in family for row in family for other in family)
        count+=1
    print('small lexicographic marker mergers',count)


if __name__=='__main__':
    tiny_markers()
    for t in TABLES:
        for q,s in ((3,1),(4,2),(5,3),(5,5),(8,7)):
            padding(t,q,s)
