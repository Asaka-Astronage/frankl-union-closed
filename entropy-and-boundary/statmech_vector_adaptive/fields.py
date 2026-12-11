"""Path work, exact odds envelopes, convolution and Legendre counterexample."""
from probe import fixtures, np, Law, words_for
from scipy.integrate import quad
from scipy.special import expit, logit, logsumexp


def verify(name,l):
    b=np.arange(l.n)
    f=.4*(b%2==0)
    k=.7*(b%2==1)
    joint=np.outer(l.tilted(f),l.tilted(k))
    out=l.union(joint)
    # Base weights P may be nonuniform here. The counting-measure formula in
    # the report follows on replacing both P factors by 1.
    vals=(np.log(l.p)[:,None]+np.log(l.p)[None,:]+(l.x@f)[:,None]+
          (l.x@k)[None,:]-(l.x@(f+k))[l.join])
    log_receipt=np.array([logsumexp(vals[l.join==c]) for c in range(len(l.p))])
    logits=log_receipt+l.x@(f+k)
    assert np.max(abs(out-np.exp(logits-logsumexp(logits))))<1e-12
    def path_rate(t):
        return l.tilted(t*f+t*t*k) @ l.x @ (f+2*t*k)
    err=abs(quad(path_rate,0,1)[0]-logsumexp(np.log(l.p)+l.x@(f+k)))
    T=.46322
    axis=np.zeros(l.n)
    axis[l.m.argmax()]=T
    pm=min(1.,max(l.m))
    best=expit(logit(pm)+T)
    assert abs(max(l.tilted(axis)@l.x)-best)<1e-12
    mixed=T*(1+b)/(1+b).sum()
    assert max(l.tilted(mixed)@l.x)<=best+1e-12
    assert err<1e-10
    print(name,"path residual; budget envelope and mixed",err,best,max(l.tilted(mixed)@l.x))


if __name__=="__main__":
    for name,l in fixtures():
        verify(name,l)
    l=Law(words_for(235,3))
    c=np.bincount(l.join.ravel())
    print("235 words, exact ordered pair counts",l.words,c)
    for p in (.389105,.4):
        print("p, minimum total nonnegative field to reach half",p,-logit(p))
