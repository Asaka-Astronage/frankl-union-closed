"""Vendored audit balance.py, with parameter and per-record instrumentation."""
from collections import defaultdict
from itertools import permutations, product
from math import exp, fsum, log, log1p, prod

s, T, eps, debit = .6112, 9.55, .000072, .00145
gamma = 2*s-1
theta = (.5-s*s)/(s-s*s)-.014
r, L = 1-theta, T*gamma
weights = {2:.03, 3:.97}

def h(x):
    if x <= 0 or x >= 1:
        return 0.
    return -x*log(x)-(1-x)*log1p(-x)

def hp(x):
    return log1p(-x)-log(x)

def mix(m,y):
    return h(theta*m+r*y)-theta*h(m)-r*h(y)

def f(m):
    return sum(w*h(m*m+2**(1-j)*m*(1-m)) for j,w in weights.items())-h(m)

abar = sum(w*2**-j for j,w in weights.items())
A = sum(w*h(2**-j) for j,w in weights.items())/log(2)
nu = (1-(1-abar)*(1+gamma))/gamma
sigma = abar*(1-gamma)/gamma
B, d0 = T+nu, h(s*s)-h(s)
k = hp(s*s)-hp(theta*s+r*s*s)
C0 = f(s)+nu*d0+T*(d0+gamma*(h(theta*s+r*s*s)-h(s)))

def push(law, fn):
    out = defaultdict(float)
    for x, p in law.items():
        if p: out[fn(x)] += p
    return dict(out)

def H(law):
    return -fsum(p*log(p) for p in law.values() if p)

def cross(law, ref):
    return -fsum(p*log(ref[x]) for x,p in law.items() if p)

def kl(law, ref):
    return cross(law,ref)-H(law)

def sub(x,sites):
    return tuple(x[i] for i in sites)

def cond(law, fn, given):
    return H(push(law,lambda x:(given(x),fn(x))))-H(push(law,given))

def lookup(law, fn, given):
    g=push(law,given)
    joint=push(law,lambda x:(given(x),fn(x)))
    return {key:joint.get((key,0),0)/v for key,v in g.items()}

def local_ce(law, bit, hist, ref):
    def term(x):
        prob=ref[hist(x)]
        return -log(prob if bit(x)==0 else 1-prob)
    return fsum(p*term(x) for x,p in law.items())

def union(x,y):
    return tuple(a|b for a,b in zip(x,y))

def joined_pair(law, mask):
    cells=push(law,lambda x:sub(x,mask))
    out=defaultdict(float)
    for x,p in law.items():
        for y,q in law.items():
            if sub(x,mask)==sub(y,mask):
                out[x,y]=p*q/cells[sub(x,mask)]
    return out

def check(law, keep, config=None, records=None, exterior=None):
    if config is None:
        config = (.6112, 9.55, (.5-.6112**2)/(.6112*(1-.6112))-.014, {2:.03,3:.97})
    s,T,theta,weights=config
    gamma,r=2*s-1,1-theta
    L=T*gamma
    abar=sum(w*2**-j for j,w in weights.items())
    A=sum(w*h(2**-j) for j,w in weights.items())/log(2)
    nu=2*s*abar/gamma-1
    sigma=abar*(1-gamma)/gamma
    B,d0=T+nu,h(s*s)-h(s)
    k=hp(s*s)-hp(theta*s+r*s*s)
    def mix(m,y):
        return h(theta*m+r*y)-theta*h(m)-r*h(y)
    def f(m):
        return sum(w*h(m*m+2**(1-j)*m*(1-m)) for j,w in weights.items())-h(m)
    C0=f(s)+B*d0+L*(h(theta*s+r*s*s)-h(s))
    n=len(next(iter(law)))
    V=tuple(range(keep))
    E=tuple(range(keep,n))
    px=push(law,lambda x:sub(x,V))
    uniform=len(set(law.values()))==1
    def fibre(wordlaw):
        if uniform:
            return sum(p*log(sum(sub(x,V)==word for x in law)) for word,p in wordlaw.items())
        return H(law)-cross(wordlaw,px)
    pairs={(x,y):p*q for x,p in law.items() for y,q in law.items()}
    Z=push(pairs,lambda z:union(*z))
    G=push(Z,lambda z:sub(z,V))
    def count(z): return tuple(z[0][i]+z[1][i] for i in V)
    def rec(z): return count(z),sub(union(*z),E)
    receipts=push(pairs,rec)
    ck=push(pairs,count)
    m=[sum(p for x,p in law.items() if x[i]==0) for i in range(n)]
    def eu(i,pre):
        q=lookup(law,lambda x:x[i],lambda x:sub(x,pre))
        vals=push(law,lambda x:q[sub(x,pre)])
        return sum(p*h(v) for v,p in vals.items()), sum(p*z*h(v*y) for v,p in vals.items() for y,z in vals.items()),q
    HE=LE=DE=QE=0.
    for i in E:
        e,u,_=eu(i,tuple(range(i)))
        HE+=e; LE+=u; DE+=2*m[i]*e-u; QE+=2*(m[i]-s)*e
    lam=H(receipts)-H(ck)-LE
    i0=H(Z)-H(G)-(H(receipts)-H(ck))
    xi=H(law)-H(Z)-kl(G,px)
    tcx=sum(h(m[i]) for i in V)-H(px)
    tck=sum(H(push(ck,lambda c:c[i])) for i in V)-H(ck)
    ext=-(T+sigma)*(DE-QE)+abar*QE+B*(lam+xi+i0)
    pools={}
    for j,w in weights.items():
        tab=defaultdict(float)
        for receipt,pr in receipts.items():
            arm=push({z:p/pr for z,p in pairs.items() if rec(z)==receipt},lambda z:sub(z[0],V))
            for atoms in product(arm,repeat=j):
                pool=tuple(max(col) for col in zip(*atoms))
                tab[receipt[0],pool]+=pr*prod(arm[a] for a in atoms)
        pools[j]=tab
        word=push(tab,lambda z:z[1])
        tc=sum(cond(tab,lambda z:z[1][i],lambda z:z[0]) for i in V)-(H(tab)-H(ck))
        a=2**-j
        ext+=w*(fibre(word)-(1-a)*LE-a*DE+h(a)/log(2)*(2*tcx-tck)-tc)
    cuts={}
    joint={}
    for mask in product((0,1),repeat=keep):
        C=tuple(i for i in V if mask[i])
        arms=joined_pair(px,C)
        wlaw=push(arms,lambda z:union(*z))
        prob=theta**len(C)*r**(keep-len(C))
        cuts[mask]=arms,wlaw,prob
        joint.update({(word,mask):p*prob for word,p in wlaw.items()})
    W=push(joint,lambda z:z[0])
    ext+=L*fibre(W)
    masks=push(joint,lambda z:z[1])
    maskinfo=H(W)+H(masks)-H(joint)
    vbar=[0.]*keep
    def variance(i,C):
        qm=lookup(px,lambda x:x[i],lambda x:sub(x,C))
        return sum(p*(qm[sub(x,C)]-m[i])**2 for x,p in px.items())
    for mask,(_,_,prob) in cuts.items():
        C=tuple(i for i in V if mask[i])
        for i in V:
            if not mask[i]: vbar[i]+=prob/r*variance(i,C)
    for i in V:
        maskinfo-=H(push(W,lambda x:x[i]))-cond(joint,lambda z:z[0][i],lambda z:z[1][i])
    def rank(i,v):
        return mix(m[i],m[i]**2+v)-mix(m[i],m[i]**2)+r*k*v
    lhs61=kl(W,px)+maskinfo+sum(rank(i,v) for i,v in enumerate(vbar))
    # Reveal masks in descending auxiliary priority. Every permutation is equiprobable.
    orders=list(permutations(V))
    site_total=rhs61=paired=0.
    for exposure in orders:
        ref={}
        for word in px:
            for mask in masks:
                prob=px[word]
                for pos,i in enumerate(exposure):
                    old=exposure[:pos]
                    den=sum(p for (w,b),p in joint.items() if sub(b,old)==sub(mask,old) and w[i]==word[i])
                    num=sum(p for (w,b),p in joint.items() if sub(b,old)==sub(mask,old) and w[i]==word[i] and b[i]==mask[i])
                    if not den: prob=0.;break
                    prob*=num/den
                if prob: ref[word,mask]=prob
        assert abs(sum(ref.values())-1)<1e-12
        # Conditional KL increments, including the stopped three-outcome step.
        def trace(z,depth):
            w,b=z
            return tuple((b[i],w[i] if b[i] else -1) for i in exposure[:depth])
        stopped=defaultdict(float)
        next_div={}
        local={}
        ranks={}
        dtrace=0.
        for depth in range(1,keep+1):
            p=push(joint,lambda z:trace(z,depth)); q=push(ref,lambda z:trace(z,depth))
            parent=push(p,lambda word:word[:-1])
            refparent=push(q,lambda word:word[:-1])
            for word,mass in p.items():
                bits=tuple(node[0] for node in word[:-1])
                stopped[exposure[depth-1],bits]+=mass*log((mass/parent[word[:-1]])/(q[word]/refparent[word[:-1]]))
            dtrace=kl(p,q)
        dlate=0.
        for mask,(_,wlaw,prob) in cuts.items():
            C=tuple(i for i in exposure if mask[i])
            late=tuple(i for i in reversed(exposure) if not mask[i])
            refcut={w:p for (w,b),p in ref.items() if b==mask}
            total=sum(refcut.values())
            refcut={w:p/total for w,p in refcut.items()}
            old=kl(push(wlaw,lambda w:sub(w,C)),push(refcut,lambda w:sub(w,C)))
            for depth in range(1,len(late)+1):
                seq=C+late[:depth]
                new=kl(push(wlaw,lambda w:sub(w,seq)),push(refcut,lambda w:sub(w,seq)))
                next_div[mask,late[depth-1]]=new-old
                dlate+=prob*(new-old);old=new
        record_rank=0.
        for pos,i in enumerate(exposure):
            old=exposure[:pos]
            for bits in product((0,1),repeat=pos):
                eligible=[(b,val[2]) for b,val in cuts.items() if sub(b,old)==bits and not b[i]]
                mass=sum(p for b,p in eligible)
                zeta=sum(p*variance(i,tuple(l for l in V if b[l])) for b,p in eligible)/mass
                ranks[i,bits]=rank(i,zeta)
                record_rank+=mass/r*rank(i,zeta)
        rhs61+=(dtrace+dlate+record_rank)/len(orders)
        for mask,(arms,wlaw,prob) in cuts.items():
            C=tuple(i for i in exposure if mask[i])
            order=C+tuple(i for i in reversed(exposure) if not mask[i])
            for pos,i in enumerate(order):
                pre=order[:pos]
                e,u,q=eu(i,pre)
                gpre=lambda z:sub(count(z),pre)
                gi=cond(pairs,lambda z:union(*z)[i],gpre)-u
                alpha=cond(pairs,lambda z:count(z)[i],lambda z:union(*z)[i])-cond(pairs,lambda z:count(z)[i],lambda z:(union(*z)[i],gpre(z)))
                R=local_ce(pairs,lambda z:union(*z)[i],lambda z:sub(union(*z),pre),q)-u-gi
                S=u-e-d0
                bi=S+gamma*(mix(m[i],m[i]**2)-mix(s,s*s))
                gw=0.
                if not mask[i]:
                    uc=sum(p*h(q[sub(x,pre)]*q[sub(y,pre)]) for (x,y),p in arms.items())
                    gw=cond(wlaw,lambda x:x[i],lambda x:sub(x,pre))-uc
                    bi+=gamma*(uc-k*variance(i,C)-e-d0)
                delta=T*bi+(1-2*A)*(h(m[i])-e)+nu*S+f(m[i])-f(s)+A*(h(m[i]**2)-u+alpha)+(B-A)*gi
                pool_cost=0.
                for j,w in weights.items():
                    tab=pools[j]
                    bit=lambda z:z[1][i]
                    kh=lambda z:sub(z[0],pre)
                    hist=lambda z:sub(z[1],pre)
                    fine=lambda z:(kh(z),hist(z))
                    D=H(push(tab,bit))-cond(tab,bit,kh)
                    price=local_ce(tab,bit,hist,q)-cond(tab,bit,fine)
                    price+=cond(tab,lambda z:z[0][i],lambda z:(kh(z),bit(z)))-cond(tab,lambda z:z[0][i],lambda z:(fine(z),bit(z)))
                    delta-=w*D
                    pool_cost+=w*price
                site_total+=prob*(delta+B*R+L*gw+pool_cost)/len(orders)
                hinge=0.
                if not mask[i]:
                    qm=lookup(px,lambda x:x[i],lambda x:sub(x,C))
                    hinge=sum(p*.5*max(0,.09-qm[sub(x,C)]) for x,p in px.items())
                local[mask,i]=delta+B*R,pool_cost,gw,hinge
        for pos,i in enumerate(exposure):
            for bits in product((0,1),repeat=pos):
                mass=theta**sum(bits)*r**(pos-sum(bits))
                early=L*stopped[i,bits]/mass+theta*eps
                late=L/r*ranks[i,bits]
                for mask,(_,_,pr) in cuts.items():
                    if sub(mask,exposure[:pos])!=bits:continue
                    q=pr/mass
                    score,poolprice,gw,hinge=local[mask,i]
                    late+=q/r*poolprice
                    if mask[i]:
                        early+=q*score
                    else:
                        early+=theta*q/r*hinge
                        late+=q/r*(score-theta/r*hinge+L*(gw+next_div[mask,i]))
                paired+=mass*(late+debit+early/r)/len(orders)
                if records is not None:
                    # Net constant plus the paired score. Both debit transfers cancel.
                    net=C0+r*late+early-theta*eps
                    records.append((i,exposure,bits,net))
    if exterior is not None:
        exterior.append(ext)
    base=C0*keep+ext+site_total
    return base+L*lhs61,lhs61-rhs61,(C0-theta*eps-r*debit)*keep+ext+r*paired

if __name__=='__main__':
    from random import Random
    rng=Random(261201098)
    def run(words,keep,weights=None):
        vals=[1]*len(words) if weights is None else weights
        law={w:v/sum(vals) for w,v in zip(words,vals)}
        res=check(law,keep)
        assert max(map(abs,res))<2e-12,(words,keep,res)
        return res
    maxima=[0.]*3; cases=0
    words=list(product((0,1),repeat=3))
    for bits in range(1,1<<len(words)):
        fam=[w for i,w in enumerate(words) if bits>>i&1]
        if any(union(x,y) not in fam for x in fam for y in fam):continue
        for keep in (1,2,3):
            vals=run(fam,keep)
            maxima=[max(old,abs(v)) for old,v in zip(maxima,vals)];cases+=1
    print('uniform union-closed family/retained-set tests',cases,'max residuals (5.1),(6.1),(6.2)',maxima)
    for trial in range(40):
        vals=run(words,1+trial%3,[rng.randrange(1,91) for w in words])
        maxima=[max(old,abs(v)) for old,v in zip(maxima,vals)]
    print('plus 40 dependent full-support laws with generalized fibre terms; combined maxima',maxima)
    from fractions import Fraction
    family=[tuple(map(int,w)) for w in ('000','100','010','110','111')]
    split=[(x,y) for x in family for y in family if tuple(a+b for a,b in zip(x[:2],y[:2]))==(1,1)]
    per_receipt=[]
    for outside in (0,1):
        cell=[x for x,y in split if (x[2]|y[2])==outside]
        per_receipt.append((Fraction(len(cell),len(split)),Fraction(sum(x[:2]==(0,0) for x in cell),len(cell))))
    p3=sum(w*p**3 for w,p in per_receipt)
    p3_naive=sum(w*p for w,p in per_receipt)**3
    print('five-member example, triple omission at counts (1,1): full receipt',p3,'counts alone',p3_naive)
    print('five-member example, residuals',run(family,2))
    assert (p3,p3_naive)==(Fraction(5,96),Fraction(1,27))
