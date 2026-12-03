"""Finite checks for the direct passage from an exactly balanced pair to two upsets."""
from collections import Counter
from itertools import product

D11=(14,93,43,39,95,47,479,4031,127,511,4095)
E11=(2048,1792,3072,2752,1968,3840,3776,4016,4032,4080,4095)


def build(base,t,r,d):
    bits=(1<<d)-1
    def encode(row):
        return sum(part<<(d*i) for i,part in enumerate(row))
    bulk={encode(row) for row in product(base,repeat=t)}
    parts=[bulk]
    for missing in range(t):
        slots=[(missing+step)%t for step in range(1,t)]
        donor=set()
        for values in product(base,repeat=r):
            v=[0]*t
            for j,pos in enumerate(slots):v[pos]=values[j%r]
            donor.add(encode(v))
        assert len(donor)==len(base)**r
        parts.append(donor)
    union=set().union(*parts)
    assert len(union)==len(base)**t+t*len(base)**r
    return parts,union


def degrees(rows,n):
    return [sum((u>>i)&1 for u in rows) for i in range(n)]


def verify(base0,base1,t,r,d,exact=True,enumerate_cross=True):
    m=len(base0)
    assert len(base1)==m and 0 not in base0+base1
    for base in [base0,base1]:
        assert {u|v for u in base for v in base}==set(base)
    ps,A=build(base0,t,r,d)
    qs,B=build(base1,t,r,d)
    if exact:
        assert all(x+y==m for x,y in zip(degrees(base0,d),degrees(base1,d)))
        deficits={len(A)-x-y for x,y in zip(degrees(A,t*d),degrees(B,t*d))}
        assert deficits=={m**r}
    # Each pair of pieces has at most two exceptional slots.
    orig={u|v for u in base0 for v in base1}
    cap=(t+1)**2*max(m,len(orig),1)**2*len(orig)**t
    if enumerate_cross:
        for pieces,arm in ((ps,A),(qs,B)):
            for i,p in enumerate(pieces):
                for j,q in enumerate(pieces):
                    target=pieces[i] if i==j else pieces[0]
                    assert all(x|y in target for x in p for y in q)
        mixed={x|y for x in A for y in B}
        assert len(mixed)<=cap
        for x in mixed:
            slots=[x>>(d*i)&((1<<d)-1) for i in range(t)]
            assert sum(z not in orig for z in slots)<=2
        left=A|mixed
        right=B|mixed
        assert left&right==mixed
        # Every pair with a new common input is absorbed because it already
        # is a mixed join; the direct check is confined to small examples.
        if max(len(left),len(right))<2000:
            assert all(x|y in mixed for x in left for y in right)
        c=len(mixed)
        for family in (left, right, mixed):
            width=d*t
            mask=(1<<width)-1
            assert all((((row<<d)&mask)|(row>>(width-d))) in family for row in family)
        ds=degrees(left,t*d)
        es=degrees(right,t*d)
        if exact and len(left)==len(right):
            assert all(abs(len(left)-x-y-m**r)<=2*c for x,y in zip(ds,es))
        print('m, c of input; t,r; pure, mixed, two absorbed sizes',m,len(orig),t,r,len(A),c,len(left),len(right))
    else:
        print('balanced real-row example: m,t,r,donors per blank, pure rows, common raw deficit at all points',m,t,r,m**r,len(A),m**r)


if __name__=='__main__':
    # Two fixed private tags and one unrestricted common bit per side.
    verify((1,5),(2,6),3,1,3)
    verify((1,5),(2,6),4,2,3)
    # Same size and a genuine mixed compression, here deliberately unbalanced.
    verify((3,7,11,15),(12,13,14,15),3,1,4,exact=False)
    # The finite exact balance of the 11-row pair is the R2 witness.
    verify(D11,E11,2,1,12)
    verify(D11,E11,3,2,12,enumerate_cross=False)


def marker_case(base0,base1,d,t,r,h,q):
    m=len(base0)
    cbase={u|v for u in base0 for v in base1}
    assert m%2==0 and r>=h+2 and h>=1
    def removed(base):
        # Take a downset in the h marked groups. Cardinality, then tuple order,
        # gives a linear extension of coordinatewise set inclusion.
        choices=[v for v in product(base,repeat=h) if v[0] not in cbase]
        choices.sort(key=lambda v:(sum(x.bit_count() for x in v),v))
        selected=choices[:q]
        assert len(selected)==q
        out=set()
        for j in range(t):
            slots=[(j+step)%t for step in range(1,t)]
            for init in selected:
                for tail in product(base,repeat=r-h):
                    vs=init+tail
                    word=sum(vs[k%r]<<(d*pos) for k,pos in enumerate(slots))
                    out.add(word)
        return out
    pra,A=build(base0,t,r,d)
    prb,B=build(base1,t,r,d)
    common={x|y for x in A for y in B}
    P,Q=A|common,B|common
    assert len(P)==len(Q)
    exc,exd=removed(base0),removed(base1)
    assert not common&(exc|exd)
    cap=q*m**(r-h)
    assert len(exc)==len(exd)==t*cap
    for rm,pieces,arm in ((exc,pra,P),(exd,prb,Q)):
        for j,donor in enumerate(pieces[1:]):
            for y in donor&rm:
                assert all(x in rm for x in donor if x&y==x)
    bit=1<<(d*t)
    P1=P|{x|bit for x in P-exc}
    Q1=Q|{x|bit for x in Q-exd}
    assert len(P1)==len(Q1)==2*len(P)-len(exc)
    assert P1&Q1==common|{x|bit for x in common}
    old=[len(P)-x-y for x,y in zip(degrees(P,d*t),degrees(Q,d*t))]
    df=[len(P1)-x-y for x,y in zip(degrees(P1,d*t+1),degrees(Q1,d*t+1))]
    assert df[-1]==len(exc) and all(v%2==0 for v in df)
    for i in range(d*t):
        assert abs(df[i]-2*old[i])<= (1+h*((t-2+r)//r))*cap
        assert df[i]==df[(i+d)%(d*t)]
    print('parity selection: m,t,r,h,q; common, deleted each, final deficit types:',m,t,r,h,q,'|',len(common),len(exc),df[:d],df[-1])


if __name__=='__main__':
    marker_case((1,5),(2,6),3,6,3,1,1)
    marker_case((4,8,12,15),(1,2,3,15),4,4,3,1,2)


def regular_separator_case(source0,source1,d,t,r):
    ta,tb=1<<d,1<<(d+1)
    a=tuple(x|ta for x in source0)
    b=tuple(x|tb for x in source1)
    d+=2
    m=len(a)
    _,P=build(a,t,r,d)
    _,Q=build(b,t,r,d)
    I={x|y for x in P for y in Q}
    assert not(P&Q or P&I or Q&I)
    D=m**r
    dg=degrees(I,t*d)
    m1=len(P)+len(I)
    pooled=[m1-x-y for x,y in zip(degrees(P|I,t*d),degrees(Q|I,t*d))]
    assert all(di+2*f==D+len(I) for di,f in zip(pooled,dg))
    assert len({x%2 for x in pooled})==1
    print('regular private union: old armsize, core, uniform private deficiency, distinct parity count',
          len(P),len(I),D,len({x%2 for x in pooled}))


if __name__=='__main__':
    regular_separator_case((4,8,12,15),(1,2,3,15),4,3,2)
    regular_separator_case((1,5),(2,6),3,4,2)
