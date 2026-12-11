"""Compare the new fibre exterior to literal (5.1) on the audit harness."""
from finite import families,one
from paired import check


def run():
    s,T,theta=.6112,9.55,.53
    weights={2:.03,3:.97}
    g=2*s-1
    a=sum(v*2**-j for j,v in weights.items())
    prices=(T-1+2*s*a/g,T*g)
    cases=0;worst=0.
    for f in families():
        law={tuple((x>>i)&1 for i in range(3)):1/len(f) for x in f}
        for n in (1,2,3):
            ext=[]
            residuals=check(law,n,(s,T,theta,weights),exterior=ext)
            assert max(map(abs,residuals))<1e-13
            cache={}
            other=sum(v*one(f,n,2,j,2,"iid",cache,prices,theta)[1] for j,v in weights.items())
            worst=max(worst,abs(other-ext[0]));cases+=1
    print("literal versus reduced exterior, runs/max discrepancy",cases,worst)
    assert cases==363 and worst<1e-13


if __name__=="__main__":
    run()
