"""Exact finite-law enumeration (floating entropy), with canonical exposure order."""
import csv
import gzip
import itertools
import math
import sys
from collections import defaultdict
from functools import lru_cache
from pathlib import Path

import numpy as np
from scipy.special import entr
from row_game import TRACK
from finite import families, transform, canonical, index, Ledger, mass, H, A, law_tables

P_TEST=.390
GAMMA=1-2*P_TEST
T=1.9774
L=GAMMA*T
B=T+2*(1-P_TEST)*.125/GAMMA-1
STATIC=.53
KINDS=('count-prefix','trace-forecast','disjoint','unordered-count')

def ent(a):
    return float(np.sum(entr(a)))

def fiber(p,w):
    keep=p>0
    assert np.sum(np.abs(w[~keep]))<2e-14
    return float((w[keep]-p[keep])@np.log(p[keep]))

def kl(p,q):
    keep=p>0
    return float(p[keep]@np.log(p[keep]/q[keep]))

def marginal(a,keys,size):
    if a.size>512:
        keys=keys.ravel()
        values=a.ravel()
        sums=np.zeros(size)
        for code in np.unique(keys):
            sums[code]=math.fsum(values[keys==code])
        return sums
    return np.bincount(keys.ravel(),weights=a.ravel(),minlength=size)

class Experiment:
    def __init__(self,f,n):
        self.n=n
        X,K,count,kp,xp=index(n)
        self.X,self.K,self.kp,self.xp=X,K,kp,xp
        self.v=len(X)-1
        self.x=x=np.array([z&self.v for z in f],int)
        self.size=N=len(x)
        self.p=p=np.bincount(x,minlength=len(X))/N
        self.k=k=count[x[:,None],x].ravel()
        self.x1=np.repeat(x,N)
        self.code=(X[:,None]|X).ravel()
        self.g=marginal(np.outer(p,p),self.code,len(X))
        # Orientation budget for any cut-first read.
        pk=self.pk=np.bincount(k,minlength=len(K))/N**2
        self.orient=2*(sum(ent(mass(p,xp[1<<i])) for i in range(n))-ent(p)) - (
            sum(ent(mass(pk,kp[1<<i])) for i in range(n))-ent(pk))
        # Uniform indices permit exact integer OR convolution in each receipt.
        exterior=[(int(a)|int(b))>>n for a in f for b in f]
        tags={z:i for i,z in enumerate(sorted(set(exterior)))}
        keys=k*len(tags)+np.asarray([tags[z] for z in exterior])
        labels,self.group=np.unique(keys,return_inverse=True)
        self.group_k=labels//len(tags)
        self.return3=self.group_returns(self.group)
        self.groups=len(labels)
        self.zstatic=STATIC**np.array([int(c).bit_count() for c in X])*(1-STATIC)**np.array([n-int(c).bit_count() for c in X])

    def group_returns(self,group):
        X=self.X
        a=np.bincount(group*len(X)+self.x1,minlength=(group.max()+1)*len(X)).reshape(-1,len(X))
        totals=a.sum(axis=1)
        # Subset sums, cubing, and Moebius inversion are integer operations.
        result=a.copy()
        for i in range(self.n):
            hi=X[(X&(1<<i))!=0]
            result[:,hi]+=result[:,hi^(1<<i)]
        result **= 3
        for i in range(self.n):
            hi=X[(X&(1<<i))!=0]
            result[:,hi]-=result[:,hi^(1<<i)]
        assert (result>=0).all() and np.array_equal(result.sum(axis=1),totals**3)
        return result/(totals[:,None]**3)

    def masks(self,kind):
        X=self.X
        coins=np.ones((len(X),len(self.k)))
        for i in range(self.n):
            bit=1<<i
            omit=(self.x1&bit)==0
            if kind=='count-prefix':
                pre=self.kp[bit-1][self.k]
                denom=np.bincount(pre)[pre]
                num=np.bincount(pre,weights=omit)[pre]
                prob=.25+.5*num/denom
            else:
                copied=(X[:,None]&(bit-1))&self.x1
                # Equality of the current copied-prefix forecast and the prior,
                # using integer counts to decide the branch even at ties.
                prob=np.empty_like(coins)
                for prior in range(bit):
                    subset=X[(X&(bit-1))==prior]
                    pre=copied[subset[0]]
                    den=np.bincount(pre)[pre]
                    num=np.bincount(pre,weights=omit)[pre].astype(np.int64)
                    prob[subset]=np.where(num*self.size==den*np.sum((self.x&bit)==0),.99,.01)
            coins*=np.where((X[:,None]&bit)>0,prob,1-prob)
        assert np.max(np.abs(coins.sum(axis=0)-1))<1e-14
        return coins/self.size**2

    def common(self,source):
        X=self.X
        out=np.zeros_like(source)
        for c,sc in enumerate(source):
            group=X&c
            den=np.bincount(group,weights=sc,minlength=len(X))[group]
            first=np.divide(sc,den,out=np.zeros_like(sc),where=den>0)
            weights=first[:,None]*sc*(group[:,None]==group)
            out[c]=marginal(weights,self.code,len(X))
        return out

    def ordinary(self,pairmask):
        X,K=self.X,self.K
        prob=np.stack([marginal(s,self.group,self.groups) for s in pairmask])
        key=(self.group_k[:,None]*len(X)+X).ravel()
        return np.stack([marginal(pg[:,None]*self.return3,key,len(K)*len(X)).reshape(len(K),len(X)) for pg in prob])

    def common_chain(self,source,out):
        # Evaluate the stopped-reference divergence by two different chains.
        X=self.X
        pm=source.sum(axis=1)
        w=out.sum(axis=0)
        logterm=0.
        div_ref=np.broadcast_to(self.p,out.shape).copy()
        for i in range(self.n):
            bit=1<<i
            for history in range(bit):
                rows=X[(X&(bit-1))==history]
                for b in (0,1):
                    cols=X[(X&bit)==b*bit]
                    total=out[np.ix_(rows,cols)].sum()
                    for choice in (0,1):
                        sub=rows[(rows&bit)==choice*bit]
                        joint=out[np.ix_(sub,cols)].sum()
                        prior=pm[sub].sum()/pm[rows].sum()
                        cond=joint/total if total>0 else prior
                        div_ref[np.ix_(sub,cols)]*=cond
                        if joint:logterm+=joint*math.log(cond/prior)
        assert abs(div_ref.sum()-1)<3e-15
        path=np.zeros_like(out,int)
        def path_div():
            _,group=np.unique(path,return_inverse=True)
            return kl(mass(out,group),mass(div_ref,group))
        incremental=[]
        old=0.
        for late,order in [(False,range(self.n)),(True,reversed(range(self.n)))]:
            for i in order:
                cp=(X[:,None]>>i)&1
                bit=(X>>i)&1
                path=path*2+(1-cp)*bit if late else path*3+cp*(1+bit)
                now=path_div()
                assert now>=old-4e-15
                incremental.append(now-old)
                old=now
        info=ent(self.p)+ent(pm)-ent(source)
        late_delta=0.
        for c in X:
            b=int(c)
            for i in reversed(range(self.n)):
                if (b>>i)&1:continue
                d=b|(1<<i)
                for sign,tab in [(1,out),(-1,source)]:
                    late_delta+=sign*(ent(mass(tab[c],X&d))-ent(mass(tab[c],X&b)))
                b=d
        residual=fiber(self.p,w)+sum(incremental)+logterm-info+late_delta
        return residual,info

    def orientation(self,table):
        # Ordinary U_i is determined on even counts and omits with probability
        # 1/8 on every split, including after conditioning on the full mask.
        split=sum(self.pk@((self.K//3**i%3)==1) for i in range(self.n))
        hu=ent(table)-ent(table.sum(axis=2))
        return A*self.orient - (split*A*math.log(2)-hu)

    def receiver_sum(self,t,order):
        # t is unnormalized, with mass Pr(mask). Entropy differences below
        # automatically carry that weight. Receiver KL is CE - H(U_i|D,J).
        X=self.X;w=t.sum(axis=0)
        def joint(a,b):
            return ent(mass(t,self.kp[a][:,None]*len(X)+(X&b)))
        prefix=0;tot=0.;leak=0.
        for i in order:
            u=1<<i;d=prefix|u
            prob=mass(self.p,X&d)[X&d]
            before=mass(self.p,X&prefix)[X&prefix]
            forecast=np.divide(prob,before,out=np.ones_like(prob),where=prob>0)
            ce=-w@np.log(forecast)
            cond=joint(prefix,d)-joint(prefix,prefix)
            mi=joint(d,u)-joint(prefix,u)-joint(d,d)+joint(prefix,d)
            tot+=joint(prefix,u)-joint(prefix,0)+ce-cond+mi
            leak+=joint(d,u)-joint(d,0)-joint(self.v,u)+joint(self.v,0)
            prefix=d
        return tot,leak

    def adaptive(self,kind,verify):
        pairmask=self.masks(kind)
        source=np.stack([marginal(s,self.x1,len(self.X)) for s in pairmask])
        out=self.common(source)
        ordinary=self.ordinary(pairmask)
        orient=self.orientation(ordinary)
        fg,fw,fu=[fiber(self.p,z) for z in [self.g,out.sum(axis=0),ordinary.sum(axis=(0,1))]]
        ext=B*fg+L*fw+fu+orient
        residual=leak=0.
        info=ent(self.p)+ent(source.sum(axis=1))-ent(source)
        if verify:
            cw,info=self.common_chain(source,out)
            total=0.
            for c,t in enumerate(ordinary):
                order=[i for i in range(self.n) if c>>i&1]+[i for i in reversed(range(self.n)) if not c>>i&1]
                cost,ell=self.receiver_sum(t,order);total+=cost;leak+=ell
            # Independent base chain for cross entropy in the same mask order.
            base=0.
            for c,s in enumerate(pairmask):
                wg=marginal(s,(self.x1|np.tile(self.x,self.size)),len(self.X))
                prefix=0
                for i in [i for i in range(self.n) if c>>i&1]+[i for i in reversed(range(self.n)) if not c>>i&1]:
                    d=prefix|(1<<i)
                    pp=mass(self.p,self.X&d)[self.X&d]
                    prev=mass(self.p,self.X&prefix)[self.X&prefix]
                    base-=wg@np.log(np.divide(pp,prev,out=np.ones_like(pp),where=pp>0))
                    prefix=d
            base+=fg-ent(self.p)
            ordinary_res=fu+orient+total-ent(self.p)-A*self.orient
            residual=max(abs(cw),abs(base),abs(ordinary_res),abs(B*base+L*cw+ordinary_res))
        return ext,residual,info,leak,orient,fw,fu

    def partial(self,kind):
        X,K=self.X,self.K
        ch=Ledger(self.n,self.p)
        # Read-only reference summation on the projected law is sufficient
        # for these samplers. No exterior tags enter their receipts.
        use=X[self.p>0]
        tabs=law_tables(use,self.p[use],self.n,'disjoint' if kind=='disjoint' else 'symmetric')
        common=self.common(self.zstatic[:,None]*self.p)
        fw=fiber(self.p,common.sum(axis=0))
        fu=fiber(self.p,np.einsum('c,ckw->w',self.zstatic,tabs))
        charge=residual=leak=0.
        for c,t in enumerate(tabs):
            early=[i for i in range(self.n) if c>>i&1]
            late=[i for i in range(self.n) if not c>>i&1]
            if kind=='disjoint':
                v=ch.evaluate(t,early+late,[1]*len(early)+[0]*len(late))
                k=v[3]+2*v[7]
                res=v[5];ell=v[0]
            else:
                dim=len(early)
                code=self.kp[c][:,None]*(1<<dim)+self.xp[c]
                tc=marginal(t,code,6**dim).reshape(3**dim,2**dim)
                pc=marginal(self.p,self.xp[c],2**dim)
                ec=Ledger(dim,pc).evaluate(tc,tuple(range(dim)),[0]*dim) if dim else np.zeros(8)
                k=ec[1];ell=0.
                late_sum=0.;b=c;w=t.sum(axis=0)
                for i in late:
                    d=b|(1<<i)
                    pp=mass(self.p,X&d)[X&d]
                    prev=mass(self.p,X&b)[X&b]
                    late_sum-=w@np.log(np.divide(pp,prev,out=np.ones_like(pp),where=pp>0))
                    late_sum-=ent(mass(self.p,X&d))-ent(mass(self.p,X&b))
                    b=d
                res=max(ec[5],abs(fiber(self.p,w)-fiber(pc,tc.sum(axis=0))+late_sum))
            assert k>=-8e-15
            charge+=self.zstatic[c]*k;leak+=self.zstatic[c]*ell;residual=max(residual,res)
        fg=fiber(self.p,self.g)
        base=B*(fg+kl(self.g,self.p)+ent(self.g)-ent(self.p))
        cw=L*(fw+kl(common.sum(axis=0),self.p)+ent(common.sum(axis=0))-ent(self.p))
        residual+=abs(base)+abs(cw)
        return B*fg+L*fw+fu+charge,residual,0,leak,charge,fw,fu

def lift():
    tags=(1<<96)-1
    fam=[];i=0
    for high,count in enumerate([41,21,21,17]):
        fam.append((tags<<2)|high)
        for _ in range(count-1):
            fam.append(((tags^(1<<i))<<2)|high);i+=1
    f=set(fam)
    assert len(f)==100 and all((a|b) in f for a in f for b in f)
    return fam

def main():
    import random
    cache={}
    summary=defaultdict(list)
    for d in [3,4]:
        fs=list(families(d))
        sample={m for m,_ in random.Random(7030).sample(fs,min(32,len(fs)))}
        with gzip.open(f'cube{d}.csv.gz','wt') as stream:
            wr=csv.writer(stream)
            wr.writerow('family V protocol X residual mask_info leakage orientation common_fiber return_fiber'.split())
            for code,f in fs:
                for v in range(1,1<<d):
                    n=v.bit_count()
                    cn=canonical(transform(f,v,d),n,d)
                    key=(n,d,cn)
                    verify=d==3 or code in sample
                    if key not in cache or verify and not cache[key][0]:
                        rel=[x for x in range(1<<d) if cn>>x&1]
                        e=Experiment(rel,n)
                        vals=[e.adaptive(k,verify) for k in KINDS[:2]]+[e.partial(k) for k in KINDS[2:]]
                        cache[key]=verify,vals
                    for k,row in zip(KINDS,cache[key][1]):
                        assert row[1]<1e-14,(code,v,k,row)
                        wr.writerow([code,v,k,row[0],row[1] if verify or k in KINDS[2:] else '',*row[2:]])
                        summary[d,k].append((row[0],code,v,row[1],row[2],row[3],row[4]))
        for k in KINDS:
            rows=summary[d,k]
            print(d,k,'families',len(fs),'projections',len(rows),'minimum (X,code,V)',min(rows)[:3],
                  'negative',sum(z[0]<-1e-12 for z in rows),'max residual, selection MI, leakage',
                  *[max(z[j] for z in rows) for j in (3,4,5)],'min orientation',min(z[6] for z in rows),flush=True)
    fam=lift()
    for v in (1,2,3):
        if v!=3:
            i=v.bit_length()-1
            f=[(a&~3)|((a>>(1-i)&1)<<1)|(a>>i&1) for a in fam]
        else:f=fam
        e=Experiment(f,v.bit_count())
        for k in KINDS:
            row=e.adaptive(k,True) if k in KINDS[:2] else e.partial(k)
            assert row[1]<1e-14
            print('uniform lift',v,k,'X residual selectionMI leakage orientation commonFiber returnFiber',*row,flush=True)
if __name__=='__main__':main()
