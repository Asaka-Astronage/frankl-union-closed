"""Check the common paired reference directly on the stopped and late tree."""
import csv,itertools,math,random
from collections import defaultdict
import numpy as np
from finite import index,families,transform,mass,H,unions

def kl(p,q):
    use=p>0
    return np.sum(p[use]*np.log(p[use]/q[use]))

def joint_common(p,j,probs):
    n=len(probs);X,*_=index(n)
    masks=np.prod(np.where((X[:,None]>>np.arange(n))&1,probs,1-probs),axis=1)
    table=np.zeros((len(X),len(X)))
    for c in X:
        for v in np.unique(X[p>0]&c):
            arm=p*((X&c)==v);s=arm.sum()
            table[c]+=masks[c]*s*unions(arm/s,j)
    return table,masks

def check(p,j,probs,order):
    n=len(order);X,*_=index(n)
    table,pm=joint_common(p,j,probs)
    ref=np.broadcast_to(p,table.shape).copy()
    rank=0.
    seen=0
    for i in order:
        bit=1<<i
        for hist in np.unique(X&seen):
            keep=X[(X&seen)==hist]
            block=table[keep]
            for present in [False,True]:
                cut=keep[((keep&bit)>0)==present]
                for b in [False,True]:
                    cols=X[((X&bit)>0)==b]
                    both=table[np.ix_(cut,cols)].sum()
                    total=block[:,cols].sum()
                    pr=both/total if total else (probs[i] if present else 1-probs[i])
                    ref[np.ix_(cut,cols)]*=pr
                    if both:rank+=both*math.log(pr/(probs[i] if present else 1-probs[i]))
        seen|=bit
    assert abs(ref.sum()-1)<4e-15
    # Independent chain on the normalized reference, projected onto each stopped observation.
    path=np.zeros_like(table,dtype=int)
    def div(path):
        _,inv=np.unique(path.ravel(),return_inverse=True)
        return kl(mass(table,inv),mass(ref,inv))
    stopped=0.
    for i in order:
        cb=(X>>i&1)[:,None]
        path=path*3+cb*(1+(X>>i&1))
        nxt=div(path)
        assert nxt>=stopped-2e-14
        stopped=nxt
    late=0.; chain=stopped; late_ent=0.
    for i in reversed(order):
        cb=(X>>i&1)[:,None]
        path=path*2+(1-cb)*(X>>i&1)
        nxt=div(path)
        assert nxt>=chain-2e-14
        late+=nxt-chain
        chain=nxt
        for c in X:
            if c>>i&1:continue
            before=c|sum(1<<k for k in order[order.index(i)+1:] if not c>>k&1)
            after=before|1<<i
            pw=table[c]/pm[c]
            late_ent+=pm[c]*(H(mass(pw,X&after))-H(mass(pw,X&before))-H(mass(p,X&after))+H(mass(p,X&before)))
    w=table.sum(axis=0)
    use=p>0
    fibre=np.dot(w[use]-p[use],np.log(p[use]))
    direct=kl(w,p)+H(w)-sum(pm[c]*H(table[c]/pm[c]) for c in X)
    return [abs(fibre+rank+stopped+late+late_ent),abs(direct-rank-stopped-late),fibre]
def main():
    rng=random.Random(812);summ=defaultdict(list)
    cache={}
    for d in (3,4):
        fams=list(families(d))
        if d==4:fams=rng.sample(fams,12)
        for code,f in fams:
            for v in range(1,1<<d):
                n=v.bit_count();x=np.array(transform(f,v,d))&((1<<n)-1)
                laws={'uniform':np.ones(len(x))}
                if d==4 or code%13==0:laws['tilted']=np.array([1+(7*z+3)%11 for z in f])
                for law,w in laws.items():
                    p=np.bincount(x,weights=w,minlength=1<<n)/sum(w)
                    for j in (2,3,4,6,12):
                        for variant in ('fixed','degree'):
                            prob=np.full(n,.53) if variant=='fixed' else np.array([.2+.6*(p@((np.arange(1<<n)>>i)&1)) for i in range(n)])
                            key=tuple(p),j,variant
                            if key not in cache:cache[key]=check(p,j,prob,tuple(range(n)))
                            row=cache[key];assert max(row[:2])<1e-14,(code,v,j,row)
                            summ[d,law,j,variant].append(row)
    for lab,rows in sorted(summ.items()):
        a=np.array(rows)
        print(*lab,len(rows),'max balance, reference residuals',a[:,:2].max(axis=0),'min fibre diff',a[:,2].min(),flush=True)
if __name__=='__main__':main()
