"""Independent actual-row scoring, literal rotations, exact trace grids and conditional entropy checks."""
import json,gzip,random
from collections import Counter
from itertools import combinations,combinations_with_replacement,product
from operator import and_,or_
from functools import reduce,cache
from math import comb
from fractions import Fraction as F
from pathlib import Path
from thresholds import log,I
from stages import p,w,g,f,B,C,alpha,beta,threshold,gain,cs,ls
rng=random.Random(151503)
def close(gens):
    T={0}
    for r in gens:T|={r|x for x in T}
    return T
def audit(rows,pivot=0,score=None,gens=None):
    top=max(rows);N=len(rows)
    assert reduce(and_,rows-{0})==0 and reduce(or_,rows)==top
    checks=rows if gens==None else gens
    for u in checks:assert all(u|v in rows for v in rows)
    idx=[1<<j for j in range(top.bit_length()) if top>>j&1]
    missing={}
    for i in idx:
        m=bytearray((N+7)//8)
        for j,r in enumerate(rows):
            if not i&r:m[j//8]|=1<<(j%8)
        missing[i]=int.from_bytes(m,'little')
    d={i:N-h.bit_count() for i,h in missing.items()}
    s=max(d.values());assert 2*s>=N
    best={i:10*N for i in d if d[i]==s}
    E=Q=10*N
    for i,j in combinations(idx,2):
        a=(missing[i]&missing[j]).bit_count()
        L=4*a+2*abs(d[i]-d[j]);E=min(E,L);Q=min(Q,4*a)
        for x,y in [(i,j),(j,i)]:
            if x not in best:continue
            best[x]=min(best[x],L)
            l=N-d[x]-a
            assert L==N+3*N-2*d[x]-2*(2*l+d[y])
    assert Q<=E<=min(best.values())<=max(best.values())<=N
    if score!=None:assert best[pivot]==N-score
    return F(Q,4*N),F(E,4*N),F(max(best.values()),4*N)
def catalogs():
    for name in ['catalog.jsonl','anatomy.jsonl.gz','anatomy_cores.jsonl']:
        seven=name=='catalog.jsonl'
        path=((Path('../../entropy-and-boundary/coupled-record-audit/inputs') if seven else Path('inputs')) / name)
        stats=Counter()
        with (gzip.open if name.endswith('gz') else open)(path,'rt') as file:
            for line in file:
                if seven:
                    s,n,_,gens=json.loads(line);x=0
                    T=close(gens)
                else:
                    n,h,x,N,s,*_=json.loads(line)
                    T={i for i in range(1<<n) if int(h,16)>>i&1}
                    assert len(T)==N
                assert max(T)==(1<<n)-1
                q,e,m=audit(T,1<<x,s)
                stats['rows']+=1;stats['pivot_eq']+=s==0
                stats['Q_eq']+=q==F(1,4);stats['E_eq']+=e==F(1,4)
                stats['E_lt_worst']+=e<m;stats['Q_lt_E']+=q<e
                if seven:audit(T-{0},1,s+3)
        print(name,stats)
        assert (stats['rows'],stats['pivot_eq'])=={'catalog.jsonl':(481,455),'anatomy.jsonl.gz':(3575,692),'anatomy_cores.jsonl':(2847,312)}[name]
def designs():
    def show(name,G):
        T=close(G);print(name,'n,N, Q,E,worst Dx',max(T).bit_length(),len(T),*audit(T,gens=G))
    fano=[sum(1<<((i+j)%7) for j in [0,1,3]) for i in range(7)]
    sts=[sum(1<<(j-1) for j in [a,b,a^b]) for a,b in combinations(range(1,16),2)]
    V=list(map(set,combinations(range(6),2)))
    kn=[sum(1<<i for i,v in enumerate(V) if not v&u) for u in V]
    blow=[sum(15<<(4*i) for i in range(7) if r>>i&1) for r in fano]
    show('Fano',fano);show('STS15',sts);show('Kneser',kn);show('blowup',blow)
    show('Fano^3',[t<<(7*i) for t in fano for i in range(3)])
    show('skew star',[7]+[(1<<16)|(1<<i) for i in range(16)])
    show('rare-triple',[7,64,72,80,92,96,106,113])
    # Genuine mixed bottom, active slice and top rotations with control erased.
    K=close([1,2,7,11,19]);L=[v for v in K if not v&4];H=[v^4 for v in K if v&4]
    U=max(H)
    assert len(L)>len(H) and all(v|u in H for v in L for u in H)
    for word in [(0,1,1,2,3),(1,1,2,3,0,3),(1,1,1,1,3,2,3)]:
        W={word[i:]+word[:i] for i in range(len(word))}
        P=set(W)
        for r in sorted(W):P.update({tuple(map(max,zip(s,r))) for s in P})
        A=[(0,),L,H,(U,)]
        def sup(wd):
            return {sum(v<<(5*i) for i,v in enumerate(t)) for t in product(*(A[j] for j in wd))}
        R=set().union(*(sup(q) for q in P))
        assert all(tuple(map(max,zip(u,v))) in P for u in P for v in P)
        assert all((x|y) in A[max(i,j)] for i,j in product(range(4),repeat=2) for x in A[i] for y in A[j])
        print('literal rotations',word,'primary,joined,N',len(W),len(P),len(R),*audit(R,gens=None if len(R)<5000 else []))
    # Pinned slot realization of a rational table. Varying clean counts per
    # label with one designated pinned slot. All dirty rows get all labels.
    # Small cube example tests distinctness and absorption, not a subhalf cap.
    labels=range(8);X=set()
    for word in product(range(4),repeat=3):
        n=word.count(3)
        if n==0:continue
        v=sum(t<<(2*i) for i,t in enumerate(word))
        if n>=2:X|={v+(r<<6) for r in labels}
        elif word.index(3)==0:
            for r in labels:
                if (word[1],word[2]) in sorted(product(range(3),repeat=2),key=lambda a:sum(t.bit_count() for t in a),reverse=True)[:r+1]:
                    X.add(v+(r<<6))
    X.add(0)
    cnt=Counter(t>>6 for t in X)
    assert all(cnt[i]==10+i+1+(i==0) for i in labels)
    print('exact trace trim',sorted(cnt.items()),*audit(X))
@cache
def lg(n):
    z=log(n)
    return int(z.l*10**16//1),int(z.h*10**16//1)+1
def grid(n=16):
    # all positive 8-cell compositions of 16 and join counts via OR convolution
    freq=Counter()
    for v in combinations(range(1,n),7):
        a=[j-i for i,j in zip((0,)+v,v+(n,))]
        m=[sum(a[t] for t in range(8) if t&b) for b in [1,2,4]]
        u=max(m)
        neg=all(n*sum(a[t] for t in range(8) if t>>i&1 and t>>j&1)<=m[i]*m[j] for i,j in combinations(range(3),2))
        avoid=all(3*sum(a[t] for t in range(8) if not t&mask)<=n for mask in [3,5,6])
        modes=[1000*u<=337*n,neg and 1000*u<=435*n,avoid and 1000*u<=427*n,1000*u<=415*n]
        if not any(modes):continue
        v=a
        H=n*lg(n)[1]-sum(k*lg(k)[0] for k in a)
        for j in range(2,15):
            z=[0]*8
            for i in range(8):
                for t in range(8):z[i|t]+=a[i]*v[t]
            v=z
            den=n**(j-1)
            D=sum((a[i]*den-v[i])*lg(a[i])[int(a[i]*den<v[i])] for i in range(8))
            if any(modes[:3]):assert D>0
            if modes[3]:
                assert 9798**j*D+(9697*10000**(j-1)-9798**j)*(4*n*10**16-H)*den>0
        for i,yes in enumerate(modes):freq[i]+=yes
    print('positive denominator, direct OR grid counts',n,freq)
@cache
def xlog(x):return x*log(x) if x else I(0)
def conditional(counts):
    # H(pair | history), homogeneous in unnormalized integer counts.
    return xlog(sum(counts))-sum(map(xlog,counts))
def entropies():
    # Histories generated by random partitions of copies of a fixed pair table.
    # Direct entropy of the four-output OR, without the proof decomposition.
    cnt=0
    for i in range(39):
        q=threshold(i);m=3906
        for rep in range(14):
            Q=int(10000*q)-rng.randrange(0,int(10000*(q-1+2*p)))
            b=10000-m-Q
            table=[Q,b,b,m-b]
            if rep>=10:
                d1=rng.randint(0,m-b)
                d2=rng.randint(0,m-b-d1)
                table=[Q,b+d1,b+d2,m-b-d1-d2]
            parts=[[] for _ in range(4)]
            for a in table:
                r=[0]+sorted(rng.choices(range(a+1),k=3))+[a]
                for l,x,y in zip(parts,r,r[1:]):l.append(y-x)
            if rep==0:parts=[[Q,0,0,m-b],[0,b,b,0]]
            if rep==1:parts=[table]
            if rep==2:parts=[[Q,b//2,b//2,m-b],[0,b-b//2,0,0],[0,0,b-b//2,0]]
            A=sum(map(conditional,parts))/10000
            O=I(0)
            for U,V in product(parts,repeat=2):
                out=[0]*4
                for x,y in product(range(4),repeat=2):out[x|y]+=U[x]*V[y]
                O+=conditional(out)
            assert (O/10**8-(F('1.61803399')*w+F(gain(i),10**6))*A).l>0
            cnt+=1
        # Enumerate the distribution of active count in actual iid joins,
        # then independently evaluate the minimum drift budgets.
        a,b=alpha(i),beta(i)
        v=[F(1)]
        for j in range(1,41):
            v=[b*x+a*y for x,y in zip(v+[0],[0]+v)]
            if j<2:continue
            e=F(gain(max(0,i-1)),10**6)
            for F0 in ([0,f] if i==0 else [f]):
                def ratio(l):
                    return {1:1,2:C*w+e,3:F('2.14')*w**2,4:F('2.61')*w**3,5:F('3.05')*w**4}.get(l,0)
                assert a*(1-F0)>sum(v[l]*(1-ratio(l)*F0) for l in range(1,len(v)))
    print('conditional four-cell entropy checks',cnt,'recursion budgets through arity 40 OK')
def extra():
    # Direct rational spot checks of both continuous inequalities. No tangent arithmetic.
    def Fh(u):return -log(u)-(1-u)*log(1-u)/u
    count=0
    for i in range(39):
        n=F((w-threshold(i))*10**12//1,10**12)
        c=F(cs[i],10000);lam=F(ls[i],1000)
        e=F(gain(i),10**6)
        A=2*n*n/p-c
        for j in [1,23,313,630,700,735,762,797,816,848,875,900,970,999]:
            u=F(j,1000)
            base=w*Fh(u*u)-(F('1.61803399')*w+e)*Fh(u)
            for r in (n,n-F('.01'),n-F('.03'),n-F('.05'),F(0)):
                z=r*sum(max(0,(r/p)**k-u**k)**2/(k*(k+1)) for k in range(1,37))
                if r==n:assert (base+z-c*(1-u)).l>0
                assert (base+z+(c-lam*lam/(4*A))*(1-u)+lam*(n-r)/(1-n)).l>0
                count+=1
    for i in range(382,500):
        s=F(i,1000);a=F(1,2);b=F(1,4)-(a-s)/4
        assert b+a*(1-s)>a and b+a*(1-2*s)>F(1,4) and (b+a)**3<a and 2*b+a<1
        # Independent fair-bit product.
        assert (1-s)/2+(a-s)/2==F(3,4)-s>F(1,4)
    for i in range(382,423):
        s=F(i,1000)
        a=(F('.577351')-F(1,3))/(F(2,3)-s)
        b=(1-a)/3
        assert (b+a*(1-s))**2>F(1,3) and b+a/3==F(1,3) and (a+b)**2<a
        assert 1-(a+b)**2/a==(4*a-1)*(1-a)/(9*a)
    # Boundary rows in the conditional reduction, using monotonicity in b/a.
    for a in range(257,2049):
        assert a**3>8**8 and F(a+2*a,9*a)==F(1,3)
    print('independent scalar tests',count,'quarter, graph and conditional-size arithmetic OK')
if __name__=='__main__':
    catalogs();designs();grid();grid(24);entropies();extra()
