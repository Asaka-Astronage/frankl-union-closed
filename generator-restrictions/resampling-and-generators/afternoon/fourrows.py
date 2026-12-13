"""Note 70. Four missing rows. Run from the folder containing split.cpp."""
import sys
from pathlib import Path
from collections import Counter
from itertools import combinations
from tempfile import TemporaryDirectory
sys.path.insert(0,str(Path(__file__).resolve().parent))
import split, tilted, lift
from fractions import Fraction as F

def build(b,bits):
    rho=tilted.grid(b,4)
    lam=rho/(1+rho)
    logs=split.logs(b,bits)
    L=F(logs[b][1],(1<<bits)*b)
    limit=2/(F(b,b+4)+2*lam/L)
    threshold=split.ceil((1<<bits)*b*b*limit)
    e=[[0]*(b+1) for _ in range(b+1)]
    for i in range(1,b+1):
        for j in range(1,i):
            e[i][j]=logs[i][0]-logs[j][1]-logs[i-j][1]
    weights=[[split.floor((1<<bits)*(k+j)/(1-lam*F(k,b))) for j in range(4)]
             for k in range(b+1)]
    return threshold,e,weights,rho

def rule(G,C,bits,e,weights,reverse):
    b=len(G)
    threshold=2*b*(b+4)*(1<<(2*bits))
    cost={i:weights[b-G[i].bit_count()] for i in C}
    order=sorted(C,reverse=reverse)
    full=(1<<b)-1
    def test(extra):
        parts=[full]
        total=0
        L=[(cost[i][extra.get(i,0)],i) for i in order]
        L.sort(reverse=True,key=lambda r:r[0])
        for w,i in L:
            m=G[i]
            for j in range(len(parts)):
                x=parts[j]
                y=m&x
                if y and y!=x:
                    total+=w*e[x.bit_count()][y.bit_count()]
                    parts.append(y)
                    parts[j]=x^y
            if total>=threshold:return True
        assert len(parts)==b
        return False
    return test

def extensions(G,reverse):
    filters=list(lift.filters(G,False))
    if reverse:filters.reverse()
    full=(1<<len(G))-1
    for A in filters:
        if A==full:continue
        for B in filters:
            if not A&~B:continue
            if B&~A:
                if (A>B)!=reverse:yield A,B,A&B,False
                continue
            for C in filters:
                if not C&~B and B!=C:yield A,B,C,True

def verify(G,ctx,c,bits,rev):
    b=len(G)
    c['leaves']+=1
    C=lift.mandatory(G,rev)
    test=rule(G,C,bits,ctx[1],ctx[2],rev)
    if test({}):
        c['initial']+=1
        return
    if all(test({i:2,j:2}) for i,j in combinations(C,2)
            if min(G[i].bit_count(),G[j].bit_count())>=2):
        c['pair']+=1
        return
    c['extend']+=1
    for A,B,Z,chain in extensions(G,rev):
        c['orders']+=1
        extra={i:3-((A>>i)&1)-((B>>i)&1)-((Z>>i)&1) for i in C}
        if any(extra[i]>G[i].bit_count() for i in C):
            c['smaller']+=1
            continue
        if test(extra):
            c['actual']+=1
            continue
        H=(1,3,7 if chain else 5,15)+tuple(
            (v<<4)|1|((A>>i&1)<<1)|((B>>i&1)<<2)|((Z>>i&1)<<3) for i,v in enumerate(G))
        lift.validate(H)
        count=len(list(lift.joins(H)))
        if count<=6:
            c['small_gen']+=1
            continue
        raise AssertionError((G,H,extra,count))

def main():
    reverse='--reverse' in sys.argv
    bits=29 if reverse else 30
    mode=2 if reverse else 0
    print('reverse',reverse,'scale 2^',bits,flush=True)
    data={b:build(b,bits) for b in range(16,36)}
    with TemporaryDirectory() as tmp:
        counts,out=split.execute(split.compile_cpp(tmp,False),35,bits,
           [(b,v[0]) for b,v in data.items()],mode,True)
    stats={b:Counter() for b in data}
    for line in out.splitlines():
        n,*x=line.split()
        b=int(n)
        rows=[int(t,16) for t in x]
        assert len(rows)==b
        G=tuple(sum(1<<i for i,a in enumerate(rows) if not a&~r) for r in rows)
        verify(G,data[b],stats[b],bits,reverse)
    for b,c in stats.items():
        cubes,other=counts[b]
        assert c['leaves']==other
        if cubes:
            assert b&(b-1)==0
            G=tuple(sum(1<<i for i in range(b) if not i&~r) for r in range(b))
            verify(G,data[b],c,bits,reverse)
        assert c['leaves']==sum(c[i] for i in ('initial','pair','extend'))
        assert c['orders']==sum(c[i] for i in ('smaller','actual','small_gen'))
        print('b',b,'rho',data[b][3],dict(c),flush=True)
    print('PASS. b >= 36 handled by Note 68. b < 16 left open by this program.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    main()
