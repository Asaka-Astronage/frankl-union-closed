"""Check conditional return dependence and the count-only cut decomposition."""
from collections import defaultdict
import itertools,math,random
import numpy as np
from finite import index,families,transform,mass,H,law_tables,Ledger,A,J

def check(f,w,n):
    X,K,count,kp,xp=index(n);v=X[-1]
    f=np.array(f); hi=f&v;p=np.bincount(hi,weights=w,minlength=v+1);chain=Ledger(n,p)
    tabs=law_tables(f,w,n,'full')
    pair=w[:,None]*w; kc=count[hi[:,None],hi]; z=(f[:,None]|f)&~v; out=np.zeros(6)
    for c in X:
        # Joint entropy of the actual j=3 selected high arms given (K,X_C).
        gamma=0.
        for key in np.unique(kc*(v+1)+(hi&c)[:,None]):
            keep=(kc*(v+1)+(hi&c)[:,None])==key;pr=pair[keep].sum()
            vec=np.bincount(np.broadcast_to(hi[:,None],pair.shape)[keep],weights=pair[keep],minlength=v+1)/pr
            used=vec>0
            joint=np.zeros((sum(used),)*3)
            for zz in np.unique(z[keep]):
                sub=keep&(z==zz);ps=pair[sub].sum()
                arm=np.bincount(np.broadcast_to(hi[:,None],pair.shape)[sub],weights=pair[sub],minlength=v+1)[used]/ps
                joint+=ps/pr*np.einsum('i,j,k->ijk',arm,arm,arm)
            gamma+=pr*(3*H(vec)-H(joint))
        early=[i for i in range(n) if c>>i&1];late=[i for i in range(n) if not c>>i&1]
        pr=.53**len(early)*.47**len(late)
        val=np.zeros(8)
        for a,b in itertools.product(itertools.permutations(early),itertools.permutations(late)):
            val+=chain.evaluate(tabs[c],a+b,[1]*len(a)+[0]*len(b))/(math.factorial(len(a))*math.factorial(len(b)))
        out+=pr*np.array([gamma,val[1]+gamma,val[3]+gamma,val[3]+(J-1)*val[7]+gamma,val[7],val[5]])
    assert out[0]>-1e-14 and out[3]>-1e-14
    return out

def symcheck(f,w,n):
    X,K,count,kp,xp=index(n);v=X[-1];f=np.array(f);x=f&v;p=np.bincount(x,weights=w,minlength=v+1)
    tab=law_tables(f,w,n,'symmetric')
    res=0.;least=10.
    for c in X:
        dim=int(c).bit_count()
        # Collapse joint law to K_C,U_C for the ordinary early orientation ledger.
        joint=mass(tab[c],kp[c][:,None]*(1<<dim)+xp[c])
        t=np.pad(joint,(0,6**dim-len(joint))).reshape(3**dim,2**dim)
        pp=mass(p,xp[c]);pp=np.pad(pp,(0,(1<<dim)-len(pp)))
        early=Ledger(dim,pp).evaluate(t,tuple(range(dim)),[0]*dim) if dim else np.zeros(8)
        # Signed late chain, conditioning on the joined prefix in the input reference.
        word=tab[c].sum(axis=0);b=c;s=0.
        for i in range(n):
            if c>>i&1:continue
            d=b|1<<i
            P=mass(p,xp[d])[xp[d]];Q=mass(p,xp[b])[xp[b]]
            ce=-word@np.log(np.divide(P,Q,out=np.ones_like(P),where=P>0))
            s+=ce-H(mass(p,xp[d]))+H(mass(p,xp[b]));b=d
        def fib(p,w):
            use=p>0;return (w[use]-p[use])@np.log(p[use])
        err=fib(p,word)-fib(pp,t.sum(axis=0))+s
        res=max(res,early[5],abs(err));least=min(least,early[1])
    assert res<1e-14 and least>-1e-14
    return res,least

def main():
    rng=random.Random(91023);cache={};summ=defaultdict(list)
    for d in (3,4):
        fs=list(families(d))
        if d==4:fs=rng.sample(fs,12)
        for code,f in fs:
            for V in range(1,1<<d):
                n=V.bit_count();rel=transform(f,V,d)
                for law in (['uniform','tilted'] if d==4 or code%13==0 else ['uniform']):
                    w=np.ones(len(rel)) if law=='uniform' else np.array([1+(7*x+3)%11 for x in f],float)
                    w/=w.sum();key=n,tuple(sorted(zip(rel,w)))
                    if key not in cache:cache[key]=[*check(rel,w,n),*symcheck(rel,w,n)]
                    summ[d,law,n].append(cache[key])
    for lab,rows in sorted(summ.items()):
        z=np.array(rows); active=z[:,4]>1e-12
        threshold=max([0]+list(1-z[active,2]/z[active,4]))
        print(*lab,len(rows),'min gamma,Kmask+gamma,Kunit+gamma,Kdpi+gamma',z[:,:4].min(axis=0),'required late price',threshold,
              'max balance residual',np.max(z[:,5:7]),'min symmetric early K',np.min(z[:,7]),flush=True)
if __name__=='__main__':main()
