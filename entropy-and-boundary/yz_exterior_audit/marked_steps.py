"""Disaggregate the three-return mark, including receipt-product and divergence debits."""
import numpy as np
from math import log
def checks(q,ix,N,xx,yy,b,p,C,rr,t,u,prior,nu,omit,options,marks,check,cond,code,mean,h,kl):
    px,py=q[ix//N],q[ix%N];m=q.mean();pi=1-m*m
    if pi<1e-14:return
    for (ep,cap,degree),(stock,price) in zip(marks,options):
        high=px>py;small=np.minimum(px,py);large=np.maximum(px,py)
        mark=(small<=ep)&(large>ep)&(large<=.925)
        allmarks=np.all(mark,axis=1)
        split=(b==1)|(b==2);hi=np.where(high,b==2,b==1)
        v=cond(p,C,np.all(split,axis=1)&hi[:,0])
        mi=np.mean(q*((q>ep)&(q<=.925)))
        eta=2*mi*np.mean((1-q)*(q<=ep));xi=2*mi*np.mean(q*(q<=ep))
        ev=mean(p,allmarks*v)
        check('B2 marked omission subset',xi-mean(p,allmarks*u))
        tz=cond(p,rr,mark[:,0]&hi[:,0]);sp=cond(p,rr,mark[:,0]&split[:,0])
        check('B2 iid given receipt',ev-mean(p,t*tz*sp**2),True)
        check('B2 marked product Jensen',ev-eta**3/pi**2)
        post=[];rstar=(.925+ep-2*.925*ep)/(1-.925*ep)
        for k,refhigh in enumerate([.925,rstar,rstar]):
            own=code(xx[:,k]&prior,yy[:,k]&prior)
            event=hi[:,k] if k==0 else split[:,k]
            pos=cond(p,code(own,rr),event);post.append(pos)
            ref=cond(p,code(own,t),event)
            selected=t*mark[:,k]
            check('B2 mark data processing',nu-mean(p,selected*kl(pos,ref)))
            charge=refhigh*(1-refhigh)/(2*(cap-refhigh))
            check('B2 posterior overflow price',charge*nu-mean(p,selected*np.maximum(0,pos-cap)))
        prod=post[0]*post[1]*post[2]
        check('B2 own-history product',ev-mean(p,t*allmarks*prod),True)
        z=cap**3;excess=np.maximum(0,v-z*(1-u))
        check('B2 overflow Jensen',mean(p,t*allmarks*np.maximum(0,prod-z))-mean(p,allmarks*excess))
        coef=cap+(1-cap)**2/3
        check('B2 product overflow',mean(p,t*allmarks*(coef*sum(np.maximum(0,val-cap) for val in post)-np.maximum(0,prod-z))))
        bz=sum((1-(1-2*z)**(2*k))/(2*k*(2*k-1)) for k in range(1,degree+1))/z
        dn=sum(2/(2*k-1) for k in range(1,degree+1))
        inc=np.maximum(0,h(u+v)-h(u))
        check('B2 polynomial clipping',mean(p,allmarks*(inc-bz*v+dn*u+(dn+bz)*excess)))
        check('B2 mark uses one omitted pool',omit-mean(p,allmarks*inc))
