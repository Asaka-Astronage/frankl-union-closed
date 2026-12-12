"""History-law obstructions to a uniform gain on the first matching."""
from arithmetic import F, log
from math import isqrt
from stages import jobs
def h(x,upper):
    assert 0<x<1
    i=int(not upper)
    return -x*log(x)[i]-(1-x)*log(1-x)[i]
examples=[
('.420780','.4112223241','.963359'),
('.392151','.3402312984','.804532'),
('.385468','.3020680675','.723259'),
('.383379','.2798904','.683069'),
('.382132','.2518952157','.639461'),
('.389943','.330171','.781707'),
('.390283','.33183','.785408')]
for i,triple in enumerate(examples):
    p,r,z=map(F,triple)
    B=F(jobs[i][1]);w=1-p
    g=F(7,12) if i==5 else F(isqrt(B*10**30//1),10**15)
    assert g>F(1,2) and (g-B)*(w-F(1,2))<=(g-F(1,2))*r
    t=r/p; b=(w-r)/z
    assert 0<b<w and 0<t<1
    inp=p*h(t,False)+b*h(z,False)
    out=p*p*h(t*t,True)+2*p*b*h(z*t,True)+b*b*h(z*z,True)
    assert out<inp
    print('table',i,'cap',p,'input minus output > 1e-10 times',int((inp-out)*10**10))
