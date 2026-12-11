"""All public-mask prefixes of finite high-word laws, plus audit harness checks."""
from itertools import product
from paired import check,h
from exact_records import coefficients,np


def go():
    for p,T,w in ((.3888,9.55,{2:.03,3:.97}),(.391,4.1,{4:1.}),(.395,1.1,{2:1.})):
        s=1-p
        theta=(.5-s*s)/(s*(1-s))-(.014 if p==.3888 else 0)
        for rates in ((.29,.81),(.13,.66,.88,.13),(.06,.41,.83,.92)):
            n=len(rates);d=n.bit_length()-1
            # Tilt equal prefix masses to get m=s for each test.
            from scipy.optimize import brentq
            qs=np.array(rates)
            def weights(t):
                v=np.exp(t*qs)
                return v/v.sum()
            pr=weights(brentq(lambda t:weights(t)@qs-s,-40,40))
            law={tuple((k>>i)&1 for i in range(d))+(bit,):v*(1-q if bit else q)
                 for k,(q,v) in enumerate(zip(qs,pr)) for bit in (0,1)}
            rec=[]
            residuals=check(law,d+1,(s,T,theta,w),rec)
            assert max(map(abs,residuals))<1e-13
            target=[(v,order,bits) for i,order,bits,v in rec if i==d]
            base,cm,ret,e,psi,m=coefficients(pr,qs,list(w))
            a=sum(z*2**-j for j,z in w.items())
            expect=(T+2*s*a/(2*s-1)-1)*base+T*(2*s-1)*(1-theta)*cm+np.array(list(w.values()))@ret
            for v,order,bits in target:
                if len(bits)==d and all(bits):
                    assert abs(v-expect)<1e-13,(v,expect)
            print("p/rates/probs/e/psi/min/max/records/residual",p,rates,pr,e,psi,
                  min(target),max(target),len(target),max(map(abs,residuals)),flush=True)


if __name__=="__main__":
    go()
