"""Independent checks of unrestricted and restricted dual games and exact repairs."""
from fractions import Fraction as Q
from collections import Counter,defaultdict
from itertools import combinations,product
from pathlib import Path
import json,csv,math
import numpy as np
from scipy.optimize import linprog
def lp(A,n,style='free',W=None):
    A=sorted(A);N=len(A)
    edges=[(i,j) for i,a in enumerate(A) for j,b in enumerate(A) if i!=j and a|b==b and not any(a!=x!=b and a|x==x and b|x==b for x in A)]
    u=[sum(a|b==b for b in A) for a in A]
    v=np.array([[float(a>>i&1) for i in range(n)] for a in A])
    cols=[]
    for i,j in edges:
        b=np.zeros(N);b[i]=1;b[j]=-1
        if style=='free':cols.append(b)
        elif style=='unit' and (A[i]^A[j]).bit_count()==1:cols.append(b)
    if style=='routed':
        for i in range(N):
            b=np.zeros(N)
            for l,j in edges:
                if l==i:b[i]+=u[j];b[j]-=u[j]
            if b[i]:cols.append(b)
    if style=='cone':
        b=np.zeros(N)
        for i,j in edges:b[i]+=u[j];b[j]-=u[j]
        cols.append(b)
    if W is not None:v=v@np.array(W).reshape(-1,1)
    M=np.column_stack([v,*cols,-np.ones(N)])
    w=np.zeros(M.shape[1]);w[:v.shape[1]]=1
    sol=linprog(-np.eye(M.shape[1])[-1],A_ub=-M,b_ub=np.zeros(N),A_eq=w[None,:],b_eq=[1],bounds=(0,None),method='highs')
    assert sol.success
    return -sol.fun
def small():
    A={0,1,3,5,6,7}
    for n,r in [(3,A),(3,[0,3,5,6,7]),(6,[sum((3<<(2*i)) for i in range(3) if mask>>i&1) for mask in range(8)])]:
        print('free routed unit cone',n,len(r),[lp(r,n,s) for s in ['free','routed','unit','cone']])
    L=3;X=255<<5
    R=set([L|i<<2 for i in range(8)]+[X|t|i<<2 for i in range(8) if i.bit_count()>=2 for t in range(4)])
    assert all(x|y in R for x,y in product(R,repeat=2))
    T=[x for x in R if x&L==L]
    assert all(sum(x>>i&1 for x in R)==16 for i in range(13))
    print('prefix upper cut, numerical prefix/R/V',len(T),Q(sum(x.bit_count() for x in T),13*len(T)),lp(R,13,W=[1/13]*13),lp(R,13,'routed'),lp(R,13))
    print('code235 certificate')
    W=[Q(3,4),Q(1,4),0]
    P={x:Q(2 if x in (6,7) else 1,8) for x in A}
    assert all(P[x]<=P[y] for x,y in product(A,repeat=2) if x|y==y)
    b={x:sum(z for i,z in enumerate(W) if x>>i&1) for x in A}
    for l,r,z in [(0,1,5),(1,3,3),(1,5,1),(6,7,3)]:
        b[l]+=Q(z,8);b[r]-=Q(z,8)
    print(b,'monotone marginals',[sum(P[x] for x in A if x>>i&1) for i in range(3)])
    assert set(b.values())=={Q(5,8)}
    for q in [.6845,.8554]:
        m=.610895;v=m/q;p=np.array([m,v-m,1-v])
        r=p.copy();delta=min((p[0]-p[1])/2,p[1]);r[0]-=delta;r[1]+=delta
        print('3-chain q',q,'V',lp([0,1,3],2),'swap gain',p@np.log(p)-r@np.log(r))
    # Direct monotone stress on all nontrivial 3/4-bit UC supports.
    for n in [3,4]:
        successes=0;counts=Counter()
        def gen(a,rows):
            if a<0:
                if len(rows)>1:yield sorted(rows)
                return
            yield from gen(a-1,rows)
            if all((x|a)==x or x|a in rows for x in rows): yield from gen(a-1,rows|{a})
        for A in gen((1<<n)-1,set()):
            # bipartite matching absent -> distinct present supersets
            def covers(mask):
                match={}
                def augment(x,seen):
                    for y in A:
                        if y&mask and x|y==y and y not in seen:
                            seen.add(y)
                            if y not in match or augment(match[y],seen):
                                match[y]=x;return True
                    return False
                return all(augment(x,set()) for x in A if not x&mask)
            assert any(covers(1<<i) for i in range(n))
            successes+=1
            for p in [.389105,.39,.4,.5]:
                counts[p]+=max(sum(x>>i&1 for x in A) for i in range(n))<=p*len(A)
        print('n, monotone matching half, uniform eligible',n,successes,counts)
def cyclic():
    # Rebuild groups from physical bitmasks; compute cone sizes by direct tagged scan.
    C=json.loads(Path('inputs/cyclic_certificate.json').read_text())
    k=16;bit=65536
    rot=lambda x,r:((x>>r)|(x<<(16-r)))&65535
    gates={rot(16255,r) for r in range(k)}
    extra={a for a in range(bit) if any(a&b==b for b in gates)}
    R=set(range(bit))|{a|bit for a in extra}
    U={};mult=Counter()
    for a in R:
        v=min(rot(a&65535,r) for r in range(16))|(a&bit)
        U[a]=v;mult[v]+=1
    up={a:((1<<(16-a.bit_count())) if a<bit else 0)+sum((a&b)==(a&65535) for b in extra) for a in mult}
    on={a+t*bit for a,t in C['positive_law_reps']}
    q={};walk={};inv=0;worst=Q(1)
    for a in sorted(mult,reverse=True):
        H=[U[a|1<<i] for i in range(17) if not a>>i&1 and a|1<<i in R]
        # Covers only add one bit because the gate is an upset.
        Z=sum(up[b] for b in H)
        walk[a]=[(b,Q(up[b],Z)) for b in H]
        q[a]=(sum((q[b]*v for b,v in walk[a]),Q(0)) if a in on else Q(0)) if H else Q(1)
        inv+=sum(q[a]>q[b] for b in H)
        # Direct toggle repair in units of 1/32.
        score=2*(a&65535).bit_count()+sum((1 if not a>>i&1 else -1) for i in range(16) if a^(1<<i) in R)
        worst=min(worst,Q(score,32))
    Z=sum(mult[a]*p for a,p in q.items())
    c=sum(mult[a]*p*(a&65535).bit_count() for a,p in q.items())/(16*Z)
    tag=sum(mult[a]*p for a,p in q.items() if a&bit)/Z
    assert c==Q(C['c']) and tag<c<Q(1,2) and worst==Q(1,2)
    inc=defaultdict(Q)
    for a in sorted(mult):
        deficit=c-Q((a&65535).bit_count(),16)+inc[a]
        for b,prob in walk[a]:
            inc[b]+=max(deficit,0)*prob*mult[a]/mult[b]
    assert deficit<=0
    print('cyclic rows orbits R tag mass inverted neighbor slots repair min',len(R),len(mult),float(c),float(tag),inv,worst)
def diamond():
    m,k=8,20000
    c=Q(258788658576030862415666854113963943007677968614306565625,679901811329509989820069584513547266726303154439300413754)
    def test(t):
        inc=defaultdict(Q)
        for x in range(m,-1,-1):
            for y in range(m-x,-1,-1):
                z=m-x-y
                deficit=t-Q(k*z+(k-1)*y,k*m)+inc[x,y]
                if not x+y:return deficit
                sc=max(Q(0),deficit)/(Q(2*k*x,k+2)+Q(y,2))
                if x:inc[x-1,y+1]+=sc*Q(2*(y+1),k+2)
                if y:inc[x,y-1]+=sc*Q(k*(z+1),2)
    print('diamond R, exact top debt, V',float(c),test(c),Q(k,k+2))
    assert test(c)==0 and test(c+Q(1,10**70))>0
def census():
    rows=list(csv.DictReader(open('../frankl_claim_s_flow/flow_census.csv')))
    print('Track E record counts',len(rows),Counter(r['n'] for r in rows),'empty controls',sum(r['id']=='1' for r in rows))
if __name__=='__main__':census();small();cyclic();diamond()
