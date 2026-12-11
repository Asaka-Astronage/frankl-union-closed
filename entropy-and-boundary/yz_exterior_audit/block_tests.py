"""Exact conditional cross-entropy and donor-erasure checks on ordered maximal blocks."""
from exact_chains import *
from dint import I,D
from finite_exact import sig,ent
mins={};nums=Counter()
@lru_cache(None)
def logp(n):return I(n).log()
def floor(k,val):
    nums[k]+=1
    if isinstance(val,Log):
        if not val:v=I(0)
        else:v=sum(I(F(c))*logp(pr) for pr,c in val.items())
    else:v=val
    if k not in mins or mins[k]>v.lo:mins[k]=v.lo
    assert v.lo>=0,(k,v)
def audit(Fm,n,V,order):
    U=(1<<n)-1;FFF=np.array(Fm);N=len(Fm)
    incid=[frozenset(x for x in Fm if x>>i&1) for i in range(n)]
    seq=[i for i in range(n) if V>>i&1]+list(order)
    rep={incid[i]:i for i in reversed(seq)}
    P=sum(1<<i for i in range(n) if incid[i] and rep[incid[i]]==i and not any(incid[i]<v for v in incid))
    if V&~P or tuple(sorted(order,key=lambda i:not bool(P&(1<<i))))!=order:return
    idx=np.arange(N*N);x,y=FFF[idx//N],FFF[idx%N];z=x|y
    p=Measure(np.ones(len(x),dtype=np.int64));K=code(x&y&V,z&V);HV=code(x&V,y&V);HP=code(x&P,y&P)
    nr=Counter(FFF&P);nv=Counter(FFF&V)
    cv=p.expected_log(np.array([nv[w] for w in z&V]));cp=p.expected_log(np.array([nr[w] for w in z&P]))
    ds=U^P;mv=U^V
    er=Log();us=Log();ur=Log();om=cp;vg=Log();deb=Log();nuf=Log();prior=V
    xi=p.H(z&V)-p.H(z)+cv
    i0=p.ch(z&mv,z&V)-p.ch(z&mv,K);iota=p.ch(z&mv,K)-p.ch(z&mv,HV)
    for i in order:
        b=1<<i;C=code(x&prior,y&prior);u=p.ch((z&b)>0,C);e=p.ch((x&b)>0,x&prior)
        if b&P:ur+=u;prior|=b;continue
        us+=u
        m=F(sum(1 for v in Fm if not v&b),N);a=F(sum(nr[v] for v in set(FFF[(FFF&b)!=0]&P)),N)
        om-=2*(1-a)*e;vg+=(a+m-1)*e;deb+=2*m*e-u
        nu=p.ch(code(x&b,y&b),code(C,z&b))-p.ch(code(x&b,y&b),code(C,K,z&mv))
        nuf+=nu
        keep=[v for v in Fm if not v&b]
        if keep:
            z1=Measure(np.ones(len(keep),dtype=np.int64));row=np.array(keep)
            def donor(mask):
                nf=Counter(FFF&mask);return log(N)-z1.expected_log(np.array([nf[v] for v in row&mask]))-z1.H(row&mask)
            er+=m*m*(donor(prior)-sum((donor(P|(prior&~v)) for v in keep),Log())*F(1,len(keep)))
        if m>=F('.61120') and a<=F('.38880') and m<F('.61230'):
            # entropy is bounded even when predictor laws include arbitrary zero-probability fibres.
            assert ent(a+m-1).hi<D('.011')
        prior|=b
    gp=p.ch(z&ds,HP)-us;cr=cv-cp-ur;cd=cp-us
    lam=p.ch(z&mv,K)-ur-us
    eq('B3 total split',cr+cd-xi-i0-lam)
    eq('B4 dominated cross entropy',cd-om+2*vg-deb)
    eq('B4 dominated suffix',nuf-gp)
    DP=log(N)-cp-p.H(z&P);DV=log(N)-cv-p.H(z&V)
    eq('B4 high-history difference',DP-DV+p.H(z&P)-p.H(z&V)-ur-cr)
    total=p.ch(z&mv,z&V)-p.ch(z&mv,HV)
    eq('B4 A=I0+iota',total-i0-iota)
    iR=p.ch(z&(P^V),z&V)-p.ch(z&(P^V),HV)
    iD=p.ch(z&ds,z&P)-p.ch(z&ds,code(HV,z&P))
    eq('B4 split A',total-iR-iD)
    for mask in gen.masks(V):
        label=code(x&mask,y&mask)
        ar=p.ch(z&(P^V),z&V)-p.ch(z&(P^V),code(z&V,label))
        ad=p.ch(z&ds,z&P)-p.ch(z&ds,code(z&P,label))
        floor('B4 projection R',iR-ar);floor('B4 projection D',iD-ad)
    for k,v in [('C_R',cr),('C_D',cd),('Omega',om),('U_D',vg-deb),('G_D minus erasure',gp-er),('Xi',xi),('lambda',lam),('I0',i0)]:floor(k,v)
if __name__=='__main__':
    gen.audit=audit
    with redirect_stdout(StringIO()):gen.main()
    print('exact identities',dict(proven));print('smallest rigorous lower endpoints',[(k,nums[k],str(v)) for k,v in mins.items()])
