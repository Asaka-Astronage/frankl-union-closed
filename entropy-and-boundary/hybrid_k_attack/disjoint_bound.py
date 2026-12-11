"""Check the surplus from withholding K_C from the disjoint-count sampler."""
import numpy as np
import itertools,math,random
from collections import defaultdict
from finite import families,transform,index,H,mass,Ledger,law_tables,J
def verify(f,w,n):
    X,K,cc,kp,xp=index(n);v=X[-1];x=np.array(f)&v
    p=np.bincount(x,weights=w,minlength=v+1)
    table=law_tables(f,w,n,'disjoint')
    counts=cc[x[:,None],x];pairs=w[:,None]*w;ch=Ledger(n,p)
    def hx(c,k):
        return H(mass(pairs,kp[k][counts]*len(X)+xp[c][x][:,None]))
    least=100;res=0.
    for c in X:
        l=v^c
        a=[i for i in range(n) if c>>i&1];b=[i for i in range(n) if l>>i&1]
        bonus=(J-1)*(hx(c,c)-hx(0,c)-hx(c,v)+hx(0,v))+J*(hx(v,l)-hx(c,l)-hx(v,v)+hx(c,v))
        for early,late in itertools.product(itertools.permutations(a),itertools.permutations(b)):
            val=ch.evaluate(table[c],early+late,[1]*len(a)+[0]*len(b))
            least=min(least,val[3]+(J-1)*val[7]-bonus)
            res=max(res,val[5])
    assert least>-1e-14 and res<1e-14
    return least,res
if __name__=='__main__':
    rng=random.Random(385);cache={};results=defaultdict(list)
    for d in (3,4):
        fs=list(families(d))
        if d==4:fs=rng.sample(fs,12)
        for code,f in fs:
            for c in range(1,1<<d):
                n=c.bit_count();rel=transform(f,c,d)
                for label in (['uniform','tilted'] if d==4 or code%13==0 else ['uniform']):
                    w=np.ones(len(f)) if label=='uniform' else np.array([1+(7*x+3)%11 for x in f],float)
                    w/=w.sum()
                    key=n,tuple(sorted(zip(rel,w)))
                    if key not in cache:cache[key]=verify(rel,w,n)
                    results[d,label].append(cache[key])
    for label,rows in results.items():
        a=np.array(rows)
        print(label,len(rows),'min surplus above two information bonuses, max single-mask balance residual',a[:,0].min(),a[:,1].max())
