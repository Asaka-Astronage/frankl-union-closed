"""Construct a small star-union upper set and verify the separating product by counts."""
import json
from fractions import Fraction as F
from itertools import combinations
from flow_study import closure,Geometry
from fixed_point import iterate

def symmetric_routing(g):
    # At a transitive seed, averaging gives an optimal uniform coordinate law.
    weight=[F(a.bit_count(),g.n) for a in g.rows]
    successors=[[] for a in g.rows]
    for i,j in g.edges:successors[i].append(j)
    c=sum(weight)/g.m
    for _ in range(g.m+2):
        # Propagate both the current active affine deficit and its slope in c.
        intercept=[-a for a in weight]; slope=[F(1)]*g.m
        for i,out in enumerate(successors):
            if not out or slope[i]*c+intercept[i]<=0:continue
            total=sum(int(g.up[j]) for j in out)
            for j in out:
                share=F(int(g.up[j]),total)
                intercept[j]+=share*intercept[i]; slope[j]+=share*slope[i]
        if slope[-1]*c+intercept[-1]<=0:return c
        prev=c; c=-intercept[-1]/slope[-1]
        assert c<prev
    raise AssertionError('active set did not stabilize')

def base():
    vertices=list(combinations(range(5),2))
    edges=[(i,j) for i in range(10) for j in range(i+1,10) if set(vertices[i]).isdisjoint(vertices[j])]
    stars=[sum(1<<k for k,e in enumerate(edges) if i in e) for i in range(10)]
    rows=closure(stars); n=len(edges); top=(1<<n)-1
    u,v=edges[0]; anchor=top^(stars[u]|stars[v])
    upper=[a for a in rows if a&anchor==anchor]
    assert anchor in rows and len(upper)==23 and sum(a&1 for a in upper)==7
    assert len({sum(a>>i&1 for a in rows) for i in range(n)})==1
    print('Petersen edge list',edges)
    print('base size',len(rows),'degree',sum(a&1 for a in rows),'anchor',anchor,'upper',len(upper),'x present',sum(a&1 for a in upper))
    floor,degree,prices,U,steps=iterate(Geometry(rows,n))
    assert floor==F(379,579)
    with open('petersen_base_certificate.json','w') as fp:
        json.dump(dict(ground_edges=edges,rows=rows,degree=degree,price=[[a,b,str(z)] for a,b,z in prices],
                       c=str(floor),tight_upper=U),fp)
    geometry=Geometry(rows,n)
    cone=geometry.solve('cone')[0]
    routed=symmetric_routing(geometry)
    assert routed>=F(1,2)
    print('Petersen and clone-invariant full, cone, routed',floor,cone,routed,float(routed))
    # Explicit small-row nonseparating example, all columns have identical degree.
    copies=120
    expanded=[a|(((1<<(copies-1))-1)<<n if a&1 else 0) for a in rows]
    g=Geometry(expanded,n+copies-1)
    c,d,prices,U,steps=iterate(g)
    assert c<F('.389105')
    print('clones, total points, rows, exact prefix optimum, tight upper size',copies,g.n,g.m,c,len(U))
    # Verify the full seed used to build the larger separating counterexample.
    t,K=4,300
    ordinary=2*(n-1)*t; special=t*K; ground=special+ordinary
    new=ground+ordinary//2
    special_bound=F(K*7+2*(n-1)*23,23*(K+2*(n-1)))
    cap=(23**t*special_bound+new)/(23**t+new)
    assert cap<F('.389105') and special_bound<F('.389105')
    assert all(ordinary%q==0 for q in (2,t))
    print('separating n,M,base upper size,added rows,sorted-weight ceiling',ground,len(rows)**t+new,23**t,new,cap,float(cap))
if __name__=='__main__':base()
