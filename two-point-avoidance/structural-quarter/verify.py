"""Scalar integer replay and structural checks. Bit positions represent physical points."""
from collections import Counter
from fractions import Fraction as Q
from functools import reduce
from itertools import combinations,product
import json,operator,random

def join(rows):return reduce(operator.or_,rows,0)
def bits(r):
    while r:
        yield r&-r
        r&=r-1

def closure(g):
    f={0}
    for b in g:f|={s|b for s in f}
    return f

def irreducibles(f):
    return {r for r in f if join(s for s in f if s!=r and s&r==s)!=r}

def realize(T,u):
    J=irreducibles(T)
    assert 0 in T and u in T and max(T) not in J and u not in (0,max(T))
    cuts=[u]+sorted(J-{u})
    F={sum(1<<j for j,v in enumerate(cuts) if v&t!=v) for t in T}
    assert len(F)==len(T)
    return F

def scores(F,x):
    p={y:{r for r in F if r&y} for y in bits(max(F))}
    return {y:len(F)-4*len(F-p[x]-p[y])-2*abs(len(p[x])-len(p[y])) for y in p if y!=x}

def mandatory(F):
    # All meet irreducibles have one unique upper cover.
    d={y:join(r for r in F if not r&y) for y in bits(max(F))}
    return {y for y,t in d.items() if reduce(operator.and_,(r for r in F if t!=r and t&r==t)) in F}

def height(F):
    ranks={0:0}
    for t in sorted(F-{0}):
        ranks[t]=1+max(k for r,k in ranks.items() if r&t==r)
    return ranks[max(F)]

def coverage(F,A):
    req={r&A for r in F if r&A}
    for k in range(1,A.bit_count()+1):
        ans=[sum(p) for p in combinations(bits(A),k) if all(sum(p)&t for t in req)]
        if ans:return ans

def check(F,x,C,deep=True,core=False):
    assert 0 in F and x&max(F) and not reduce(operator.and_,F-{0})
    S=scores(F,x);L={t for t in F if not t&x};X=max(L);H=F-L
    a,b=len(L),len(H);N=a+b
    cell={y:(sum(bool(t&y) for t in L),sum(bool(t&y) for t in H)) for y in S}
    assert all(l+j<=b and 2*(3*l+j)-3*a-b==S[y] for y,(l,j) in cell.items())
    fair={y for y,(l,j) in cell.items() if 2*l==a and 2*j==b}
    assert all(S[y]==0 for y in fair)
    assert scores(F-{0},x)=={y:z+3 for y,z in S.items()}
    best=max(S.values())
    assert best>=0
    C['tests']+=1;C['both_bottom_conventions']+=1;C['eq']+=best==0
    C['avoiding_min_ge3']+=min(t.bit_count() for t in L-{0})>=3
    if b>=26*a:
        assert 3*best>-N
        C['large_b']+=1
    if not deep:return best
    J=irreducibles(F)
    M=mandatory(F)
    if len(J)<=7:
        C['at_most_7']+=1
        assert best==0 or 65*best>=N
        assert 65*(best+3)>N-1
    # Independent filter bounds directly on physical absent rows.
    absences={y:{t for t in F if not y&t} for y in S}
    W={y:3*len(U&L)+len(U&H) for y,U in absences.items()}
    c={y:1<<sum(not t&y for t in J) for y in S}
    for y in S:
        if absences[y]!=L:assert W[y]<=2*c[y] and S[y]>=N-3*c[y]
        if S[y]<=0 and absences[y]!=L:assert N-len(absences[y])<=2*c[y]
    for y,z in combinations([y for y in S if S[y]<=0],2):
        E=absences[y]|absences[z]
        I=absences[y]&absences[z]
        cap=1<<sum(not t&(y|z) for t in J)
        # u subset of v union w iff every generating row hitting x hits y or z
        maxwt=3 if all(t&(y|z) for t in J if t&x) else 2
        assert N-len(E)<=len(F-E)+2*len(L-E)<=len(I)+2*len(L&I)<=maxwt*cap
    assert max(S[y] for y in M-{x})>=0
    if best==0:assert M&fair
    if all(sum(bool(t&y) for t in J)<=2 for y in bits(max(F))):
        C['inc2']+=1
        if min(len({frozenset(q for q in J if q&y) for y in bits(t)}) for t in J if not t&x)>=3:assert best>0
        if not best:assert M&fair
    h=height(F)
    C['height_le4']+=h<=4
    A={t for t in L-{0} if not any(q&t==q for q in L-{0,t})}
    # Recovery in the Phase 12 injection is equivalent here to
    # injectivity on a principal ideal, which is all the proof needs.
    recovered=0
    for t in A:
        tested=set();ok=False
        for y in bits(t):
            missing=frozenset(z for z in F if not z&y)
            if missing in tested:continue
            tested.add(missing)
            if len({z|t for z in missing})!=len(missing):continue
            assert S[y]>=0
            ok=True
            if not best:
                assert all((z&t in (0,t)) and ((z^t) in F) for z in F)
        recovered+=ok
    if recovered==len(A):
        C['all_injections']+=1
        if not best:
            C['product_eq']+=1
            assert closure(A)==L and len(closure(A))==1<<len(A)
            assert F=={q|r for q in L for r in F if not r&X}
    cert={t:coverage(F,t) for t in A}
    ranks=[v[0].bit_count() for v in cert.values()]
    for t,V in cert.items():
        for I in V:
            r=I.bit_count()
            assert h>=r
            if r<=2:
                C['small_local']+=1
                assert sum(S[y] for y in bits(I))>=0
                if best==0:
                    assert all(t&z==t for z in F if I&z==I)
                    assert all(z&~t in F for z in F)
                    assert all(not S[y] for y in bits(I))
            if h<=4 and r>=3 and best==0:
                assert r==3 and X==t and all(y in fair for y in bits(I))
            # Weighted trace-count identity, including projected indicators.
            assert sum(S[y] for y in bits(I))==sum((1 if z&x else 3)*(2*(I&z).bit_count()-r) for z in F)
    if max(ranks)<=2:C['all_local']+=1
    if not best:
        boolean=closure(A)==L and all(not p&q for p,q in combinations(A,2))
        C['boolean']+=boolean
        reset=all(z&~t in F for t in A for z in F)
        C['reset']+=reset
        C['xor_all_blocks']+=all(z^t in F for t in A for z in F)
        C['each_block_fair']+=all(any(t&y for y in fair) for t in A)
        C['all_local_eq']+=max(ranks)<=2
        C['eq_min_local']+=min(ranks)<=2
        C['all_L_active_fair']+=join(fair)==X
        if max(ranks)<=2:
            assert boolean and reset
            assert all(y in fair for V in cert.values() for I in V for y in bits(I))
        if core:assert boolean and reset
    for u,v in combinations(bits(max(F)),2):
        if not all(t&(u|v) for t in F-{0}):continue
        C['transversal_pairs']+=1
        if u&X and v&X:
            assert max(S[u],S[v])>0
        else:
            z=v if u&X==0 else u
            l,j=cell[z];assert l==a-1
            assert S[z]==3*a-b-6+2*j
            if j==1:assert a==2
            if a>=3 and b<=3*a-2:assert S[z]>=0
            if b<=3*a-3:
                assert S[z]>=0 or (a==2 and b==3)
                if a>=3:assert S[z]>0
            if b<5*a-9+3*j:assert 3*S[z]>-N
            for t in A:assert b<=j*(1+(1<<(t.bit_count()-1)))
    return best

def constants():
    # Finite part of the bottleneck degree lemma plus the infinite-tail endpoints.
    base=Q(4,5)
    assert 3*(1+26*(1-Q(770181,2000000))/2)<27
    for s in range(3,21):
        c=Q(1,1+2**(s-1))
        assert 2*base**min(s-1,2)*(1-c)**max(s-3,0)>1
        if s==3:continue
        for l in range(1,min(s,14)+1):
            A=base**min(l+1,s-1)*(1-c)**max(0,s-l-2)
            delta=min(Q(9,25),Q(4,9*l),Q(2,1+2**(1+(l+1)//2)))
            B=(1-c)**(s-2)*(1-delta)
            if s<=20:assert A+B>1,(s,l)
    for l in range(1,15):
        delta=min(Q(9,25),Q(4,9*l),Q(2,1+2**(1+(l+1)//2)))
        assert base**(l+1)*(1-Q(21,2**20))>delta+Q(21,2**20)
    for l in (15,16):
        assert base**(l+1)*Q(99,100)>Q(1,2**((l+1)//2))+Q(l,2**(l-1))
    print('rational bottleneck checks passed')

def main():
    constants()
    eq,near=Counter(),Counter()
    for line in open('../matching-entropy/inputs/anatomy_cores.jsonl'):
        n,m,x,N,s,*_=json.loads(line)
        F={t for t in range(1<<n) if int(m,16)>>t&1}
        assert len(F)==N and F==closure(F-{0})-({0}-F)
        C=eq if not s else near
        C['original_bottom_free']+=0 not in F
        assert check(F|{0},1<<x,C,core=not s)+3*(0 not in F)==s
    print('equality',dict(eq));print('strict near',dict(near))
    assert eq['tests']==312 and near['tests']==2535
    rng=random.Random(630127)
    for mode in ['random','accessible_T','marked_star','height4','width2','lift']:
        C=Counter()
        for _ in range(900):
            n=rng.randint(3,9);top=(1<<n)-1
            if mode=='random':F=closure(rng.randrange(1,top+1) for _ in range(rng.randrange(3,11)))
            elif mode=='marked_star':
                e=[i for i in range(1,top) if i.bit_count()<=2 and rng.random()<.28]
                F=closure(sum(1<<j for j,t in enumerate(e) if t&b) for b in bits(top))
            elif mode=='accessible_T':
                g=[]
                for j in range(rng.randint(2,6)):
                    p=list(bits(top));rng.shuffle(p)
                    g.extend(join(p[:r]) for r in range(1,n+1))
                T=closure(g);J=irreducibles(T)
                if top in J:continue
                cnt={v:sum(v&t==v for t in T) for v in T}
                u=rng.choice(sorted(t for t in T-{0,top} if cnt[t]<=min(cnt[v] for v in J)))
                F=realize(T,u)
            elif mode=='height4':
                # A horizontal sum of small Boolean/chain intervals via dual noncontainment.
                blocks=[];off=0
                for _ in range(rng.randrange(2,6)):
                    w=rng.randint(2,4)
                    blocks.append([t<<off for t in range(1,(1<<w)-1)])
                    off+=w
                rows=[0]+sum(blocks,[])+[(1<<off)-1]
                cuts=[t for t in rows[1:-1] if sum(t&q==t for q in rows)==2]
                F={sum(1<<j for j,v in enumerate(cuts) if t&v!=t) for t in rows}
            elif mode=='width2':
                # Two chains from bottom to top with no other comparabilities.
                p,q=rng.randint(1,9),rng.randint(1,9)
                B=(1<<p)-1;D=((1<<q)-1)<<p
                F={0,B|D}|{D|((1<<i)-1) for i in range(p)}|{B|(((1<<i)-1)<<p) for i in range(q)}
            else:
                K=closure(rng.randrange(1,top+1) for _ in range(rng.randint(1,8)))
                F={0,max(K)}|{top+1+t for t in K}
                assert max(scores(F,top+1).values())==max(2*sum(bool(t&y) for t in K)-len(K) for y in bits(max(K)))
            if len(F)<4 or reduce(operator.and_,F-{0}) or len(F)>150:continue
            D={y:sum(bool(t&y) for t in F) for y in bits(max(F))}
            for x in D:
                if D[x]==max(D.values()):check(F,x,C)
        print(mode,dict(C),flush=True)
if __name__=='__main__':main()
