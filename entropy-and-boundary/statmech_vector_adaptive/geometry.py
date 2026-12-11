"""Check the rare-marker whitening construction and equal-rate counterexample."""
from fractions import Fraction as F
from itertools import product

from probe import Law, np
from scipy.special import softmax


def tensor_geometry():
    # Two independent copies of the SAME prior conditioned on two shared tags.
    b,r,tau = .3,.75,.025
    prior=np.array([1-b,b*(1-r),b*r])
    for guard in (False,True):
        words,mass,signals,labels=[],[],[],[]
        for z in product((0,1),repeat=2):
            s=(np.asarray(z)-tau)/np.sqrt(tau*(1-tau))
            for ix in product(range(3),repeat=2):
                bits=list(z)
                signal=list(s)
                for i in ix:
                    m,x=int(i>0),int(i==2)
                    u=(m-b)/np.sqrt(b*(1-b))
                    v=(x-r*m)/np.sqrt(b*r*(1-r))
                    bits.extend([m,x])
                    bits.extend(a|j for a in ([m] if guard else [m,x]) for j in z)
                    signal.extend([u,v])
                    signal.extend(np.outer([u] if guard else [u,v],s).ravel())
                words.append(sum(a<<j for j,a in enumerate(bits)))
                mass.append(tau**sum(z)*(1-tau)**(2-sum(z))*prior[ix[0]]*prior[ix[1]])
                signals.append(signal)
                labels.append(z)
        l=Law(words,mass)
        sig=np.asarray(signals)
        assert np.allclose((sig.T*l.p)@sig,np.eye(sig.shape[1]))
        precision=np.linalg.pinv(l.cov,hermitian=True)
        df=l.x[:,None]-l.x
        actual=np.einsum("abi,ij,abj->ab",df,precision,df)
        expected=((sig[:,None]-sig)**2).sum(axis=2)
        print("guard",guard,"full covariance distance identity max error",abs(actual-expected).max())
        assert np.allclose(actual,expected)
        # Integrate exact acceptance. With L copies sharing z, the label weights
        # are P(z)P(w) times the label kernel times a one-copy inner product^L.
        term=np.exp(-.7*expected)
        direct=(l.p[:,None]*l.p) * term
        same=np.all(np.array(labels)[:,None]==np.array(labels),axis=2)
        e_direct=direct[~same].sum()/direct.sum()
        zlist=list(product((0,1),repeat=2))
        # Build the one-copy signals separately to verify the product factorization.
        base=[]
        for z in zlist:
            s=(np.asarray(z)-tau)/np.sqrt(tau*(1-tau))
            row=[]
            for i in range(3):
                u=((i>0)-b)/np.sqrt(b*(1-b))
                v=((i==2)-r*(i>0))/np.sqrt(b*r*(1-r))
                row.append(np.r_[u,v,np.outer([u] if guard else [u,v],s).ravel()])
            base.append(np.array(row))
        gram=np.empty((4,4))
        label_cost=np.empty((4,4))
        for i,z in enumerate(zlist):
            for j,w in enumerate(zlist):
                gram[i,j]=prior@np.exp(-.7*((base[i][:,None]-base[j])**2).sum(axis=2))@prior
                pz=tau**sum(z)*(1-tau)**(2-sum(z))
                pw=tau**sum(w)*(1-tau)**(2-sum(w))
                label_cost[i,j]=np.log(pz*pw)-.7*np.sum(np.array(z)!=np.array(w))/(tau*(1-tau))
        corr=gram/np.sqrt(np.outer(gram.diagonal(),gram.diagonal()))
        mask=~np.eye(4,dtype=bool)
        assert np.max(corr[mask])<1.
        print("strict kernel correlation",np.max(corr[mask]))
        for copies in (1,2,10,100):
            pair=softmax(label_cost+copies*np.log(gram))
            if copies==2:
                assert abs(e_direct-pair[mask].sum())<1e-14
            print("copies, unequal-label accepted mass",copies,pair[mask].sum())


def exact_rate():
    l=Law([0,5,6,7],[24,2,1,4])
    mass=[F(x,31) for x in (24,2,1,4)]
    means=[sum(p for w,p in zip(l.words,mass) if w>>j&1) for j in range(3)]
    chi=[[sum(p for w,p in zip(l.words,mass) if w>>i&1 and w>>j&1)-means[i]*means[j]
          for j in range(3)] for i in range(3)]
    aug=[[v*v for v in row]+[row[i]] for i,row in enumerate(chi)]
    for i in range(3):
        pivot=aug[i][i]
        aug[i]=[v/pivot for v in aug[i]]
        for j in range(3):
            if j!=i:
                k=aug[j][i]
                aug[j]=[v-k*u for v,u in zip(aug[j],aug[i])]
    rates=[row[-1] for row in aug]
    assert min(rates)<0
    print("equal-rate counterexample",l.words,means,"unique speeds",rates)


def whitened_old():
    b,r=.3,.75
    p=np.array([1-b,b*(1-r),b*r])
    chain=Law([0,255,511],p)
    d=chain.x[:,None]-chain.x
    print("old guard whitened squared distances",np.einsum("abi,ij,abj->ab",d,np.linalg.pinv(chain.cov),d))
    g=(3-np.sqrt(5))/2
    for c,M in ((.389105,10843),(.4,3888)):
        tau=(c-(c+g)/2)/8
        print("cap, bulk whitened distance squared lower",c,
              min(4*(1+M*tau/(1-tau)),1/(tau*(1-tau))))
    # Simple finite check of the adverse replacement guard, on a manageable
    # support. Its late target flips have squared distance 1/[b*r*(1-r)].
    print("guard target distance squared",1/(b*r*(1-r)))
    for m in (1,1000,10000):
        print("tagged marker min squared distance ignoring target residual",m,(1+m*.002/.998)/(b*(1-b)))


if __name__=="__main__":
    tensor_geometry()
    exact_rate()
    whitened_old()
