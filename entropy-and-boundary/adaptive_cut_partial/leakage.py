"""Find and certify a future-count dependence in the adaptive common sampler."""
from fractions import Fraction as F
from collections import defaultdict
import itertools
from finite_audit import Experiment,KINDS,families,canonical,np,marginal,ent,mass

def find(kind):
    for d in [3,4]:
        fs=sorted(families(d),key=lambda entry:(len(entry[1]),entry[0]))
        for code,f in fs:
            if len(f)<3 or any(len({x>>i&1 for x in f})==1 for i in range(d)):continue
            if canonical(f,d,d)!=code:continue
            e=Experiment(f,d);X=e.X;pm=e.masks(kind)
            for c,pr in enumerate(pm):
                early=[i for i in range(d) if c>>i&1]
                late=[i for i in reversed(range(d)) if not c>>i&1]
                if not early:continue
                groups=e.x1&c
                kx=marginal(pr,e.k*len(X)+groups,len(e.K)*len(X)).reshape(len(e.K),-1)
                # Returned completions are fresh even conditional on the analysis K.
                src=marginal(pr,e.x1,len(X))
                prefix=0
                for i in (early+late)[:-1]:
                    prefix|=1<<i
                    omit=np.array([np.sum(src[((X&c)==v)&((X&(1<<i))==0)]) for v in X])
                    den=kx.sum(axis=0)
                    om=kx@np.divide(omit,den,out=np.zeros_like(den),where=den>0)**2
                    allmass=kx.sum(axis=1)
                    kpos=np.flatnonzero(allmass>0)
                    for seen in np.unique(e.kp[prefix][kpos]):
                        ix=kpos[e.kp[prefix][kpos]==seen]
                        rates=om[ix]/allmass[ix]
                        if rates.max()-rates.min()>.01:
                            return d,code,f,c,i,prefix,int(ix[rates.argmin()]),int(ix[rates.argmax()])
    raise ValueError('no witness')

def exact(kind,f,d,c,i,prefix,klo,khi):
    weighted=[]
    for x,y in itertools.product(f,repeat=2):
        k=sum(((x>>s&1)+(y>>s&1))*3**s for s in range(d))
        pr=F(1,len(f)**2)
        for s in range(d):
            if kind=='count-prefix':
                obs=k%3**s
                covers=[a for a,b in itertools.product(f,repeat=2)
                        if sum(((a>>v&1)+(b>>v&1))*3**v for v in range(s))==obs]
                omission=F(sum(not(a>>s&1) for a in covers),len(covers))
                t=F(1,4)+omission/2
            else:
                mask=c&((1<<s)-1)
                covers=[a for a in f if a&mask==x&mask]
                prior=F(sum(not(a>>s&1) for a in f),len(f))
                omission=F(sum(not(a>>s&1) for a in covers),len(covers))
                t=F(99 if prior==omission else 1,100)
            pr*=t if c>>s&1 else 1-t
        weighted.append((x,k,pr))
    den=defaultdict(F);omis=defaultdict(F)
    for x,k,z in weighted:
        den[x&c]+=z
        if not x>>i&1:omis[x&c]+=z
    def read(test):
        rows=[(x,z) for x,k,z in weighted if test(k)]
        return sum(z*(omis[x&c]/den[x&c])**2 for x,z in rows)/sum(z for _,z in rows)
    def seen(k):
        return tuple(k//3**j%3 for j in range(d) if prefix>>j&1)
    assert seen(klo)==seen(khi)
    a,b=[read(lambda k:k==j) for j in [klo,khi]]
    pooled=read(lambda k:seen(k)==seen(klo))
    assert a!=b
    print('mask',c,'site',i,'prefix mask incl site',prefix,'K (base-3 integer)',klo,khi)
    print('Pr(omit | mask,K) pair',a,b,'prefix posterior',pooled,flush=True)

if __name__=='__main__':
    for kind in KINDS[:2]:
        d,code,f,c,i,prefix,klo,khi=find(kind)
        print(kind,'dimension',d,'code',code,'members',f,flush=True)
        exact(kind,f,d,c,i,prefix,klo,khi)
