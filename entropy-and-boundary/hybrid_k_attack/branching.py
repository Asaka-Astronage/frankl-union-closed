"""Two nested common cuts. Independent branches through middle, independent tails within each."""
from finite import families,transform,index,unions,H,mass
from paired_common import kl
import numpy as np
import itertools,random
from collections import defaultdict
def verify(p,n):
    X=index(n)[0];v=X[-1];total=np.zeros_like(p);within=midlate=0.
    for status in itertools.product(range(3),repeat=n):
        a=sum(1<<i for i,s in enumerate(status) if s==0);b=sum(1<<i for i,s in enumerate(status) if s<2)
        weight=np.prod(np.array([.35,.35,.30])[list(status)])
        w=np.zeros_like(p)
        for ac in np.unique(X[p>0]&a):
            sub=p*((X&a)==ac);pr=sub.sum();one=np.zeros_like(p)
            for bc in np.unique(X[sub>0]&b):
                cut=sub*((X&b)==bc);prob=cut.sum()
                one+=(prob/pr)*unions(cut/prob,2)
            w+=pr*unions(one,2)
        total+=weight*w;within+=weight*H(w)
        prev=a
        for seg in [1,2]:
            for i,s in enumerate(status):
                if s!=seg:continue
                nxt=prev|1<<i
                midlate+=weight*(H(mass(w,X&nxt))-H(mass(w,X&prev))-H(mass(p,X&nxt))+H(mass(p,X&prev)))
                prev=nxt
    use=p>0
    return abs((total[use]-p[use])@np.log(p[use])+kl(total,p)+H(total)-within+midlate)
if __name__=='__main__':
    rng=random.Random(32);cache={};rows=defaultdict(list)
    for d in (3,4):
        fs=list(families(d))
        if d==4:fs=rng.sample(fs,12)
        for code,f in fs:
            for v in range(1,1<<d):
                n=v.bit_count();x=np.array(transform(f,v,d))&((1<<n)-1)
                for name in (['uniform','tilted'] if d==4 or code%13==0 else ['uniform']):
                    w=np.ones(len(f)) if name=='uniform' else np.array([1+(7*k+3)%11 for k in f])
                    p=np.bincount(x,weights=w,minlength=1<<n)/sum(w);key=tuple(p)
                    if key not in cache:cache[key]=verify(p,n)
                    rows[d,name].append(cache[key])
    for k,v in rows.items():
        print(k,len(v),max(v));assert max(v)<1e-14
