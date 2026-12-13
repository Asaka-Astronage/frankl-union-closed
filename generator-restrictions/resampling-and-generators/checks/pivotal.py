"""Integer checks for the biased pivotal inequality in note 12.
Build every union-closed family containing zero and compare the direct
mean projection size to the product obtained from actual pivot events.
"""
from itertools import product,permutations
from math import prod
from functools import reduce
from operator import or_
def need(x):
    if not x:raise ArithmeticError('failed check')
def closed(n):
    seen={frozenset({0})}
    for a in range(1,1<<n):
        seen.update([F|{x|a for x in F} for F in seen if a not in F])
    return seen
def plan(t):
    # t=(a/b) and q=b/(a+b).
    bits=range(1<<len(t))
    D=prod(a+b for a,b in t);den=prod(b for a,b in t)
    W=[prod(a if r>>i&1 else b-a for i,(a,b) in enumerate(t)) for r in bits]
    Y=[prod(b if r>>i&1 else a for i,(a,b) in enumerate(t)) for r in bits]
    need(sum(W)==den and sum(Y)==D)
    subs=[[(i,v*(a+b)//b) for i,(a,b) in enumerate(t) if r>>i&1] for r,v in enumerate(Y)]
    mask=sum(1<<i for i,(a,b) in enumerate(t) if a)
    fair=sum(1<<i for i,(a,b) in enumerate(t) if a==b)
    return D,den,W,subs,t,mask,fair
def expected(F,mask,fair):
    G={r&mask for r in F}
    atoms=[r for r in G if r and not any(s and s!=r and s&r==s for s in G)]
    made={0};used=0
    for a in atoms:
        if a&used or a.bit_count()>2 or (a.bit_count()==2 and a&~fair):return False
        used|=a;made|={x|a for x in made}
    return made==G
def check(n):
    plans=list(product(((0,1),(1,2),(1,1)),repeat=n))
    if n==4:plans+=list(permutations(((1,3),(2,3),(1,2),(1,1))))
    tab=[plan(t) for t in plans];cnt=eq=0
    families=closed(n)
    for F in families:
        cards=[len({x&r for x in F}) for r in range(1<<n)]
        floor=[reduce(or_,(x for x in F if x&r==x),0) for r in range(1<<n)]
        for D,den,W,subs,t,mask,fair in tab:
            num=sum(a*b for a,b in zip(cards,W))
            e=[0]*n
            for f,items in zip(floor,subs):
                for i,mass in items:
                    if f>>i&1:e[i]+=mass
            lhs=num**D*prod(b**k for k,(a,b) in zip(e,t))
            rhs=den**D*prod((a+b)**k for k,(a,b) in zip(e,t))
            need(lhs>=rhs)
            need((lhs==rhs)==expected(F,mask,fair))
            cnt+=1;eq+=lhs==rhs
    print('n',n,'families',len(families),'parameter_lists',len(tab),'tests',cnt,'equalities',eq,flush=True)
if __name__=='__main__':
    for n in range(1,5):check(n)
    print('PASS')
