"""Common-fair-word coupling on all small projection laws, including conditioning on an event."""
from fractions import Fraction as F
from functools import cache
from math import log,log2,sqrt
from check_information import Counter, bits, closed_families, dimension, e, entropy, groups, product, shattered, submasks


@cache
def kernel(law,p):
    """Joint mass of fair reference r and word u. Prefixes use the same fresh uniforms."""
    states={(0,0):F(1)}
    prefix=0
    for i in bits(p):
        nxt=Counter()
        for (r,u),w in states.items():
            n=sum(c for v,c in law if v&prefix==u)
            q=F(sum(c for v,c in law if v&prefix==u and v&i),n)
            for dr,du,w0 in ((i,i,min(q,F(1,2))),(0,i,max(q-F(1,2),0)),
                             (i,0,max(F(1,2)-q,0)),(0,0,1-max(q,F(1,2)))):
                if w0:
                    nxt[r|dr,u|du]+=w*w0
        prefix|=i
        states=nxt
    assert sum(states.values())==1
    assert all(sum(w for (r,u),w in states.items() if r==v)==F(1,1<<p.bit_count()) for v in submasks(p))
    total=sum(c for _,c in law)
    assert all(sum(w for (r,u),w in states.items() if u==v)==F(c,total) for v,c in law)
    return states


@cache
def coupling(left,right,p):
    lk=kernel(left,p); rk=kernel(right,p)
    k=p.bit_count()
    prob=Counter()
    for (r,u),w in lk.items():
        for (rr,v),ww in rk.items():
            if r==rr:
                prob[u,v]+=w*ww*(1<<k)
    union=Counter()
    for (u,v),w in prob.items():
        union[u|v]+=w
    hz=entropy(union.values())
    if k:
        cost=sum(sqrt(log(2)*k*max(0,k-entropy([c for _,c in law]))/2) for law in (left,right))
        assert k-hz<=k*e(min(.5,cost/k))+1e-9
    return prob,hz


def test(n):
    full=(1<<n)-1
    fam=list(closed_families(n))
    out=Counter()
    for a,b in product(fam,repeat=2):
        j={x|y for x,y in product(a,b)}
        for p in submasks(full):
            # Dimension outside the tags in each arm fibre, retaining coordinates absent from y.
            lgroup={g[0]&p:g for g in groups(a,p)}
            rgroup={g[0]&p:g for g in groups(b,p)}
            rank={(u,v):max(dimension(aa,full&~(p|y)) for y in bb)
                  for u,aa in lgroup.items() for v,bb in rgroup.items()}
            ll=tuple(sorted((u,len(g)) for u,g in lgroup.items()))
            rr=tuple(sorted((v,len(g)) for v,g in rgroup.items()))
            # For n<=2 enumerate every nonempty conditioning event; n=3 tests the
            # unrestricted law with at most two observed coordinates.
            if n==3 and p==full:
                continue
            events=range(1,1<<len(ll)) if n<=2 else ((1<<len(ll))-1,)
            for mask in events:
                sel=tuple(x for i,x in enumerate(ll) if mask>>i&1)
                law,hz=coupling(sel,rr,p)
                lhs=sum(float(w)*rank[key] for key,w in law.items())
                assert lhs<=log2(len(j))-hz+1e-9
                out['couplings']+=1
                out['conditioned on proper event']+=len(sel)<len(ll)
                out['positive maximal exposed rank']+=lhs>1e-9
                # Cover a fixed template up to the least possible mismatch per fibre.
                for template in submasks(full^p):
                    cost={}
                    for u,_ in sel:
                        cost[u]=min((template&~s).bit_count() for s in submasks(template)
                                    if shattered(lgroup[u],s))
                    miss=sum((template&~y).bit_count() for y in b)/len(b)
                    charge=miss-sum(float(w)*cost[u] for (u,v),w in law.items())
                    assert charge<=lhs+1e-9
                    if len(sel)==len(ll) and (n<=2 or (p.bit_count()==1 and template==full^p)):
                        axis={u:max((s for s in submasks(template) if shattered(g,s)),
                                    key=lambda s:(s.bit_count(),s)) for u,g in lgroup.items()}
                        outside=inside=offright=missing=0.
                        for (u,v),mass in law.items():
                            axis_u=axis[u]; rest=template^axis_u
                            aa=lgroup[u]; bb=rgroup[v]
                            outside+=float(mass)*sum((rest&~x).bit_count() for x in aa)/len(aa)
                            inside+=float(mass)*sum((axis_u&x).bit_count() for x in aa)/len(aa)
                            offright+=float(mass)*sum((rest&y).bit_count() for y in bb)/len(bb)
                            missing+=float(mass)*sum((axis_u&~y).bit_count() for y in bb)/len(bb)
                        drift=(sum((template&x).bit_count() for x in a)/len(a)
                               +sum((template&y).bit_count() for y in b)/len(b)-template.bit_count())
                        assert abs(outside-(inside+offright-missing-drift))<1e-9
                        lower=inside+offright-log2(len(j))+hz-drift
                        assert outside+1e-9>=lower
                        out['off-axis balances']+=1
                        out['strictly positive off-axis bound']+=lower>1e-9
                    out['templates']+=1
                    out['positive template lower bound']+=charge>1e-9
    print("transport",n,len(fam)**2,dict(out),flush=True)


if __name__=="__main__":
    for n in (1,2,3):
        test(n)
