"""Direct support, degree and mask tests for the two matchings and guard layers."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb


def matching(N,right):
    return [((2*i+right)%N,(2*i+1+right)%N) for i in range(N//2)]


def group_layer(w, v, q, s, n, right):
    top=q-1
    holes={i for i,x in enumerate(w) if x!=top}
    if max(v)==0:
        edges=matching(len(w),right)
        return 'high' if len(holes)<=2*(s+1) and all((i in holes)==(j in holes) for i,j in edges) else ''
    if min(v)==0 or max(v)==top:
        return 'high' if len(holes)<=s else ''
    frames={i//n for i in holes}
    if len(frames)<=2*(s+1):
        return 'high'
    return ''


def high_size(n,q,t):
    return sum(comb(n,i)*(q-1)**i for i in range(min(n,t)+1))


def weight_parameters(N,s,q):
    low=high_size(N//2,1+(q-1)**2,s+1)
    upper=high_size(N,q,s)
    increment=comb(N+s-1,s)*(q-1)**s
    return F(low-upper,increment)


def small(N,q,s,n, test_masks=True):
    gamma=weight_parameters(N,s,q)
    if gamma<0:return
    high=[]
    laws=[]
    top=q-1
    for right in (False,True):
        W={}
        for w in product(range(q),repeat=N):
            for v in product(range(q),repeat=s):
                if group_layer(w,v,q,s,n,right):
                    word=w+v
                    face=sum(x<top for x in word)<=s
                    W[word]=1+gamma*face
        high.append(set(W))
        assert all(tuple(map(max,x,y)) in W for x in W for y in W)
        assert all(v in W for v in product(range(q),repeat=N+s) if v.count(top)>=N)
        den=sum(W.values())
        laws.append([[sum(p for w,p in W.items() if w[i]==k)/den for k in range(q)] for i in range(N+s)])
    assert all(laws[0][i][k]==laws[1][i][top-k] for i in range(N,N+s) for k in range(q))
    assert len({laws[b][i][k] for b,i,k in product(range(2),range(N),range(q-1))})==1
    if test_masks:
        good=[]
        for mask in product((0,top),repeat=N+s):
            if all(all(tuple(map(max,mask,x)) in f for x in f) for f in high):
                good.append(mask)
        assert all(all(m[:N]) or not any(m[:N]) for m in good if not any(m[N:]))
        # At full guard some small pure rows may be absent. Count using both
        # high supports directly here; use exact balance only in the large proof.
        print('explicit high tables',N,q,s,'physical points',(N+s)*(q-1),'size',len(high[0]),
              'gamma',gamma,'common endpoint masks',len(good),'with all guards empty',sum(not any(m[N:]) for m in good))
    else:
        print('explicit high tables',N,q,s,'size',len(high[0]),'gamma',gamma)


def test_all_matchings(N):
    def pairs(vertices):
        if not vertices:
            yield ()
            return
        first,*others=vertices
        for j in others:
            for rest in pairs([v for v in others if v!=j]):
                yield ((first,j),)+rest
    ms=list(pairs(list(range(N))))
    totals=Counter()
    for match1,match2 in product(ms,repeat=2):
        conn={0}
        for _ in range(N):
            for i,j in match1+match2:
                if i in conn or j in conn:conn.update((i,j))
        masks=[v for v in range(1<<N) if all((v>>i&1)==(v>>j&1) for i,j in match1+match2)]
        assert (len(masks)==2)==(len(conn)==N)
        totals['pairs']+=1
        totals['one connected component']+=len(conn)==N
    print('all ordered perfect matchings',N,dict(totals))


def weighted_reference(r,q,s):
    # Eight-coordinate weighted source from round 15. Its entropy gap is not assumed.
    n=8; N=n*r; B=2*(s+1); top=(1<<n)-1
    fam=set(range(16))|{top^(1<<i) for i in range(n)}|{top}
    mass={x:100+x.bit_count() for x in fam}
    mass[top]+=sum(mass.values())-sum(p*((x&1!=0)+(x&16!=0)) for x,p in mass.items())
    den=sum(mass.values()); mu={x:F(v,den) for x,v in mass.items()}
    delta=F(1,10000*r)
    mu[top]-=n*delta
    for i in range(n):mu[top^(1<<i)]+=delta
    u=mu[top]
    def tail(k,t):
        return 1-sum(comb(k,i)*(1-u)**i*u**(k-i) for i in range(t+1))
    bulk=tail(r,B)
    pold=[sum(p*(tail(r-1,B-int(x!=top))) for x,p in mu.items() if x>>i&1)/bulk for i in range(n)]
    b=pold[0]+pold[n//2]
    assert all(pold[i]+pold[(i+n//2)%n]==b<1 for i in range(n))
    gamma=weight_parameters(N,s,q)
    assert gamma>=0
    L=high_size(N//2,1+(q-1)**2,s+1)
    U=high_size(N,q,s)
    V=high_size(r,q**n,B)
    T=high_size(N+s,q,s)
    interior=(q-2)**s
    rest=q**s-interior-1
    total=L+rest*U+interior*V+gamma*T
    def single(n,q,t):return high_size(n-1,q,t-1)
    low_nonfull=(q-1)*high_size(N//2-1,1+(q-1)**2,s)
    mid_nonfull=q**(n-1)*single(r,q**n,B)
    beta=(low_nonfull+rest*single(N,q,s)+interior*mid_nonfull+gamma*single(N+s,q,s))/total
    c=2-q*beta
    lam=(1-b)/(c-b)
    assert 0<lam<1 and lam/total>(1-lam)*max(mu.values())**r/bulk
    for i,k in product(range(n),range(1,q)):
        assert (1-lam)*(pold[i]+pold[(i+n//2)%n])+lam*((1-k*beta)+(1-(q-k)*beta))==1
    # Check all guard words, without expanding data words.
    hist=[[F() for _ in range(q)] for j in range(s)]
    for v in product(range(q),repeat=s):
        cnt=L if max(v)==0 else V if min(v)>0 and max(v)<q-1 else U
        cnt+=gamma*high_size(N,q,s-sum(x<q-1 for x in v))
        for j,k in enumerate(v):hist[j][k]+=cnt
    assert all(sum(row)==total and row==row[::-1] for row in hist)
    cap=2+(2**s-1)*sum(comb(N,k) for k in range(2*s+1))
    print('weighted reference',r,q,s,'gamma',gamma,'bulk and high means',round(float(b),8),round(float(c),8),
          'mix',round(float(lam),8),'mask bound/group',cap)


if __name__=='__main__':
    for N in (2,4,6):test_all_matchings(N)
    for args in ((2,3,1,1),(2,4,1,1),(4,3,1,1),(4,3,2,1),(6,3,1,1)):
        small(*args)
    for args in ((20,3,1),(64,4,2),(64,5,3),(64,3,5)):
        weighted_reference(*args)
