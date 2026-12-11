"""Finite entropy ledgers. Count and word are encoded in base 3 and base 2."""
import csv
import gzip
import itertools
import math
import random
from collections import Counter, defaultdict
from functools import lru_cache

import numpy as np
from scipy.special import entr

THETA = .53
J = 3
A = float(entr(1/8)+entr(7/8))/math.log(2)

def families(d):
    for mask in range(1,1<<(1<<d)):
        f = tuple(x for x in range(1<<d) if mask>>x&1)
        if all(mask>>(x|y)&1 for i,x in enumerate(f) for y in f[i+1:]):
            yield mask,f

@lru_cache(None)
def index(n):
    X=np.arange(2**n)
    K=np.arange(3**n)
    kd=np.stack([K//3**i%3 for i in range(n)])
    count=np.sum(((X[:,None,None]>>np.arange(n)&1)+(X[None,:,None]>>np.arange(n)&1))*3**np.arange(n),axis=2)
    def project(mask):
        return sum((kd[i]*3**a for a,i in enumerate(i for i in range(n) if mask>>i&1)),np.zeros_like(K))
    kp=[project(s) for s in X]
    xp=[sum(((X>>i&1)*2**a for a,i in enumerate(i for i in range(n) if s>>i&1)),np.zeros_like(X)) for s in X]
    return X,K,count,kp,xp

def unions(p,j):
    words=np.flatnonzero(p)
    if len(words)==1:
        return p.copy()
    result=np.array([1.]+[0.]*(len(p)-1))
    for _ in range(j):
        active=np.flatnonzero(result)
        result=np.bincount((active[:,None]|words).ravel(),weights=(result[active,None]*p[words]).ravel(),minlength=len(p))
    return result/result.sum()

def law_tables(f,weights,n,kind,j=J):
    X,K,count,kp,xp=index(n)
    V=len(X)-1
    x=np.array(f)
    words=x&V
    counts=count[words[:,None],words]
    joint=weights[:,None]*weights
    ext=(x[:,None]|x)&~V
    out=[]
    for c in X:
        if kind=='common':
            receipt=np.broadcast_to((words&c)[:,None],joint.shape)
        elif kind in ('full','high','disjoint'):
            k=kp[V^c][counts] if kind=='disjoint' else counts
            receipt=k*len(X)+(words&c)[:,None]
            if kind=='full':receipt=receipt*(1<<int(max(f)).bit_length())+ext
        elif kind=='unordered':
            cx=words&c
            receipt=np.minimum(cx[:,None],cx)*len(X)+np.maximum(cx[:,None],cx)
        else:
            receipt=kp[c][counts]
            if kind=='symmetricZ':receipt=receipt*(1<<int(max(f)).bit_length())+ext
        _,group=np.unique(receipt.ravel(),return_inverse=True)
        group=group.ravel()
        sizes=np.bincount(group,weights=joint.ravel())
        arms=np.bincount(group*len(X)+np.broadcast_to(words[:,None],joint.shape).ravel(),weights=joint.ravel(),
                         minlength=len(sizes)*len(X)).reshape(len(sizes),-1)
        bycount=np.bincount(group*len(K)+counts.ravel(),weights=joint.ravel(),minlength=len(sizes)*len(K)).reshape(len(sizes),-1)
        out.append(bycount.T@np.stack([unions(v/z,j) for v,z in zip(arms,sizes)]))
    return np.array(out)

def mass(p,key):
    return np.bincount(key.ravel(),weights=p.ravel())
def H(p):
    return entr(p).sum()

class Ledger:
    def __init__(self,n,p):
        self.n=n
        self.X,self.K,_,self.kp,self.xp=index(n)
        self.p=p
        self.hk={}
        self.hx=[H(mass(p,z)) for z in self.xp]
        self.e={(b,i): self.hx[b|1<<i]-self.hx[b] for b in self.X for i in range(n) if not b>>i&1}
        self.terms={}
    def evaluate(self,t,order,copy_prob):
        X,K,kp,xp=self.X,self.K,self.kp,self.xp
        v=X[-1]
        hk=self.hk
        if not hk:
            hk.update({b:H(mass(t.sum(axis=1),kp[b])) for b in X})
        # Each projected joint entropy is computed directly from joint probabilities.
        ent={}
        def joint(b,c):
            if (b,c) not in ent:
                ent[b,c]=H(mass(t,kp[b][:,None]*(1<<int(c).bit_count())+xp[c]))
            return ent[b,c]
        b=0
        tc=hk[v]-H(t)
        leak=ori=oc=sites=0.
        w=t.sum(axis=0)
        # Generalized fibre contrast E_U log P_X - E_X log P_X.
        support=self.p>0
        assert w[~support].sum()<1e-14
        fibre=np.dot(w[support]-self.p[support],np.log(self.p[support]))
        for pos,i in enumerate(order):
            u=1<<i; d=b|u
            e=self.e[b,i]
            o=2*(self.hx[u]-e)-(hk[u]-hk[d]+hk[b])
            ori+=o
            oc+=copy_prob[pos]*o
            h_all=joint(v,u)-hk[v]
            tc+=h_all
            leak+=joint(d,u)-hk[d]-h_all
            if (b,i) not in self.terms:
                marginal=mass(self.p,xp[b])[xp[b]]
                sub=mass(self.p,xp[d])[xp[d]]
                self.terms[b,i]=-np.log(np.divide(sub,marginal,out=np.ones_like(sub),where=sub>0))
            ce=np.dot(w,self.terms[b,i])
            recv=ce-(joint(b,d)-joint(b,b))
            price=joint(d,u)-joint(b,u)-joint(d,d)+joint(b,d)
            sites+=joint(b,u)-hk[b]+recv+price-e
            b=d
        k=A*ori+(1-A)*oc-tc-leak
        allone=ori-tc-leak
        res=fibre+k+sites-(A*ori+(1-A)*oc)
        return np.array([leak,k,k+fibre,allone,allone+fibre,abs(res),oc,ori-oc])

def evaluate(f,w,n,kind,modes,j=J):
    X,_,_,_,_=index(n)
    v=X[-1]
    p=mass(w,np.array(f)&v)
    p=np.pad(p,(0,len(X)-len(p)))
    chain=Ledger(n,p)
    tables=law_tables(f,w,n,kind,j)
    weights=np.array([THETA**int(c).bit_count()*(1-THETA)**(n-int(c).bit_count()) for c in X])
    fixed=tuple(range(n))
    out={}
    if 'fixed' in modes:
        out['fixed']=chain.evaluate(np.einsum('c,ckw->kw',weights,tables),fixed,[THETA]*n)
    if 'public' in modes or 'order' in modes:
        bins=np.array([math.comb(n,k)*THETA**k*(1-THETA)**(n-k) for k in range(n+1)])
        for mode in set(modes)-{'fixed'}:out[mode]=np.zeros(8)
        for order in itertools.permutations(fixed):
            masks=[0]
            for i in order:masks.append(masks[-1]|1<<i)
            if 'public' in modes:
                for k,(pr,c) in enumerate(zip(bins,masks)):
                    out['public']+=pr*chain.evaluate(tables[c],order,[pos<k for pos in range(n)])/math.factorial(n)
            if 'order' in modes:
                t=np.einsum('c,ckw->kw',bins,tables[masks])
                out['order']+=chain.evaluate(t,order,[sum(bins[pos+1:]) for pos in range(n)])/math.factorial(n)
    return out

def transform(f,V,d):
    perm=[i for i in range(d) if V>>i&1]+[i for i in range(d) if not V>>i&1]
    return tuple(sum((x>>i&1)<<k for k,i in enumerate(perm)) for x in f)

def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--all4',action='store_true')
    parser.add_argument('--kind',choices=['full','high','disjoint','symmetric','symmetricZ','unordered'],default='full')
    args=parser.parse_args()
    summary=defaultdict(list)
    rng=random.Random(7030)
    cache={}
    path='all4.csv' if args.all4 else 'families.csv'
    if args.all4 and args.kind!='full':path=f'all4_{args.kind}.csv.gz'
    stream=gzip.open(path,'wt') if path.endswith('.gz') else open(path,'w')
    with stream as file:
        wr=csv.writer(file)
        wr.writerow('d family V law protocol mode leak Kmask Xmask Kunit Xunit residual Ocopy Olate'.split())
        for d in ([4] if args.all4 else [3,4]):
            fams=list(families(d))
            if d==4 and not args.all4:fams=rng.sample(fams,12)
            for code,f in fams:
                for V in range(1,1<<d):
                    n=V.bit_count()
                    rel=transform(f,V,d)
                    laws={'uniform':np.ones(len(f))/len(f)}
                    if not args.all4 and (d==4 or code%13==0):
                        w=np.array([1+(7*x+3)%11 for x in f],float)
                        laws['tilted']=w/w.sum()
                    for law,w in laws.items():
                        for kind in ([args.kind] if args.all4 else ['full','high','disjoint','symmetric','symmetricZ','unordered','common']):
                            modes=('public',) if args.all4 or kind!='full' else ('fixed','order','public')
                            # For mask-public means the site labels can be canonically permuted.
                            canon=tuple(sorted(zip(rel,w)))
                            if args.all4:
                                canon=canonical(rel,n,d)
                            key=(d,n,canon,kind)
                            if key not in cache:
                                cache[key]=evaluate(rel,w,n,kind,modes)
                            for mode,row in cache[key].items():
                                assert row[5]<1e-14,(code,V,kind,mode,row)
                                wr.writerow([d,code,V,law,kind,mode,*row])
                                summary[d,n,law,kind,mode].append(row)
    for label,rows in sorted(summary.items()):
        a=np.array(rows)
        print(*label,len(rows),'worst residual/leak',a[:,5].max(),a[:,0].max(),'min K,X,K1,X1',a[:,1:5].min(axis=0),
              'negative',np.sum(a[:,1:5]<-1e-12,axis=0),flush=True)
@lru_cache(None)
def maps(n,d):
    return [tuple(sum((x>>i&1)<<a for a,i in enumerate(c+e)) for x in range(1<<d))
            for c in itertools.permutations(range(n)) for e in itertools.permutations(range(n,d))]
def canonical(f,n,d):
    return min(sum(1<<mp[x] for x in f) for mp in maps(n,d))
if __name__=='__main__':main()
