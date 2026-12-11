"""All-common-arity majorant on homogeneous and fully copied records."""
from games import np,h,LN2,brentq,costs,ideal_pool,optimize,minimize_scalar
def solve(p,charge=False,details=False):
    m=1-p;g=2*m-1
    js=np.arange(2,21);a=2.**-js;nu=2*m*a/g-1
    qs=np.r_[np.linspace(m,brentq(lambda x:m*h(x)/x-.295,m,.99)-1e-7,61),.8499]
    b=m/qs;bu=b*b*h(qs**2)-b*h(qs);d0=h(m*m)-h(m)
    F=np.stack([ideal_pool(m,q,a) for q in qs])
    F[:,0]+=[costs(m,q,60,True)[1] for q in qs]
    pools=np.vstack((h(m*m+2*a*m*(1-m))-h(m),F));base=np.r_[d0,bu]
    def val(z):
        return optimize(pools,base,np.r_[h(z)-h(m),(m-z)*np.log(qs/(1-qs))],nu,g,(js-1)*(1+2*a) if charge else None)
    rr=minimize_scalar(lambda x:-val(x)[0],bounds=(.01,m),method='bounded')
    return (val(rr.x),rr.x) if details else -rr.fun
if __name__=='__main__':
    for floor in [False,True]:
        for p in (.391,.395,.4):print(p,floor,solve(p,floor,True))
        root=brentq(lambda p:solve(p,floor),.391,.413)
        print('crossing',floor,root,solve(root,floor,True))
