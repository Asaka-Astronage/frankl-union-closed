"""Fractional path traffic, rigorous log enclosures, entropy/filter cutting planes."""
from collections import Counter
from examples import *
from prefix_bound import C0,B0,beta,tau
from decimal import Decimal,localcontext
from functools import lru_cache
@lru_cache(maxsize=None)
def logbox(x):
    # x is positive rational. Range reduce, then atanh with geometric remainder.
    assert x>0
    x=Q(x); k=0
    while x>2:k+=1;x/=2
    while x<1:k-=1;x*=2
    z=(x-1)/(x+1)
    n=26
    a=sum(2*z**(2*j+1)/(2*j+1) for j in range(n))
    b=a+2*z**(2*n+1)/((2*n+1)*(1-z*z))
    if k:
        c,d=logbox(2)
        a+=min(k*c,k*d);b+=max(k*c,k*d)
    return a,b
def H(p):
    return tuple(-sum(x*logbox(x)[i] for x in p if x) for i in (1,0))
def traffic(G,u):
    R=G.R;n=G.n
    p=normal(u);assert min(p)>0
    s=[[] for i in R];ent=[(Q(0),Q(0))]
    for j in range(n):
        mass=Counter();N=(1<<j)-1
        for x,t in zip(R,p):mass[x&(N*2+1)]+=t
        for i,x in enumerate(R):
            h=x&N
            s[i].append((x>>j&1)-mass[h|1<<j]/(mass[h]+mass[h|1<<j]))
        ent.append(H(mass.values()))
    h,Hmax=ent[-1]
    e=[ent[i+1][0]-ent[i][1] for i in range(n)]
    q=[Q(0)]*G.m
    lam=Counter();adj=[[] for _ in R]
    for i,j in G.E:adj[i].append(j)
    for i,x in enumerate(R):
        row=Q(0)
        for j,y in enumerate(R):
            t=Q(1)
            for a,b in zip(s[i],s[j]):t*=1+tau*a*b
            mass=p[i]*p[j]*(1-beta+beta*t)
            row+=mass;k=i
            while R[k]!=(x|y):
                l=min(l for l in adj[k] if R[l]&(x|y)==R[l])
                lam[k,l]+=mass;k=l
            q[k]+=mass
        assert row==p[i]
    assert sum(q)==1
    div=[Q(0)]*G.m;lower=Q(0);rounded=Counter()
    for (i,j),v in lam.items():
        div[i]+=v;div[j]-=v
        d=p[j]-p[i]
        if d:
            a,b=sorted((p[i],p[j]))
            slope=(logbox(b)[0]-logbox(a)[1])/abs(d)
            upper=(logbox(b)[1]-logbox(a)[0])/abs(d)
        else:slope=upper=1/p[i]
        assert slope>0
        lower+=B0*v*(-d)*(slope if d<0 else upper)
        rounded[i,j]=int(10**12*B0*v*slope/Hmax)
    assert all(x-y==z for x,y,z in zip(p,q,div))
    lower+=sum(p[i]*sum(e[k] for k in c) for i,c in enumerate(G.cols))
    kl=sum(x*(logbox(x)[1]-logbox(y)[0]) for x,y in zip(q,p) if x)
    # The mixture q has entropy at least the mixture of entropies.
    assert lower>=C0*Hmax+B0*kl
    w=[max(0,int(10**12*x/Hmax)) for x in e]
    b=[Q(sum(w[k] for k in c),sum(w)) for c in G.cols]
    for (i,j),r in rounded.items():b[i]+=Q(r,10**12);b[j]-=Q(r,10**12)
    assert sum(x*y for x,y in zip(p,b))>C0
    return dict(rows=R,counts=u,weights=w,flow_units_1e12=[[R[i],R[j],r] for (i,j),r in rounded.items() if r],
                raw=str(min(b)),paired=str(sum(x*y for x,y in zip(p,b))))
def round_entropy(G,p):
    # Numbers here only propose weights. The response and final cut are checked exactly.
    with localcontext() as ctx:
        ctx.prec=40
        v=[Decimal(x.numerator)/x.denominator for x in p]
        prev=0;w=[]
        for j in range(G.n):
            mass=Counter()
            for a,x in zip(G.R,v):mass[a&((1<<(j+1))-1)]+=x
            nxt=-sum(x*x.ln() for x in mass.values() if x)
            w.append(max(0,int((nxt-prev)*10**8)))
            prev=nxt
    return w
def mix(G,target):
    cuts=[G.all]
    W=[];log=[]
    def respond(p):
        a=round_entropy(G,p)
        m=[sum(x for x,r in zip(p,G.R) if r>>i&1) for i in range(G.n)]
        if not sum(a) or sum(x*y for x,y in zip(normal(a),m))<target:
            a=[int(x==max(m)) for x in m]
            log.append('max')
        else:log.append('H')
        assert sum(x*y for x,y in zip(normal(a),m))>=target
        W.append(normal(a))
    respond([Q(1,G.m)]*G.m)
    def dot(x,y):return sum(i*j for i,j in zip(x,y))
    while True:
        matrix=[[dot(w,G.pay(U)) for w in W] for U in cuts]
        v,z,l=master(matrix)
        if v<target:
            p=[Q(0)]*G.m
            for t,U in zip(l,cuts):
                for i in U:p[i]+=t/len(U)
            respond(p)
        else:
            w=integral([dot(z,b) for b in zip(*W)])
            a,U=G.worst(w)
            if a>=target:return dict(w=w,floor=str(a),T=G.witness(U),responses=log,cuts=len(cuts))
            assert U not in cuts
            cuts.append(U)
def main():
    with open('entropy.jsonl','w') as out:
        for nm,R in families():
            if nm not in ('family235_uniform','M3_uniform','cycle5_uniform','wave3_35','prefix8','Poonen3','Petersen','thin8','root4xroot3','S1_84','three_disjoint_edges','PG2'):continue
            G=Game(R)
            tests=[]
            if G.m<=30:
                for u in [[1]*G.m,[1+int(x&1==0)*2 for x in G.R],[1+x.bit_count() for x in G.R]]:
                    tests.append(traffic(G,u))
            s=mix(G,Q(39,100))
            print(nm,round(float(Q(s['floor'])),8),s['responses'],s['cuts'],'raw', [round(float(Q(t['raw'])),6) for t in tests],flush=True)
            print(json.dumps(dict(id=nm,traffic=tests,mix=s)),file=out)
if __name__=='__main__':main()
