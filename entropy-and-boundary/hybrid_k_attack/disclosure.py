"""Public fully disclosed pairs. Add copied and unexposed finite-core rows to the parity game."""
import numpy as np
from scipy.special import entr
from math import comb
from games import LN2,h
from hybrid_game import core,bracket_q
from finite import unions

class Disclosed:
    def __init__(self,m,ks):
        cap=bracket_q(m)
        qs=np.unique(np.r_[np.linspace(m,cap-1e-7,23),.6845,.85])
        self.labels=[];self.rows=[]
        self.ks=tuple(ks)
        for q in qs[(qs>=m)&(qs<cap)]:
            self.add(('live',q),[m/q,1-m/q],[q,0],[0,1],1)
            if q>m:
                for lo in (.10,.36):
                    b=(m-lo)/(q-lo)
                    self.add(('two',lo,q),[b,1-b],[q,lo],[0,1],1)
                for u in (.25,.65):
                    b=u*m/q
                    self.add(('three',u,q),[1-u,u-b,b],[m,0,q],[0,1,2],2)
                for c in ((m+q)/2,q):
                    a=(m+c)/2
                    self.add(('nested',a,c,q),[1-m/a,m/a-m/c,m/c-m/q,m/q],[0,0,0,q],[7,6,4,0],3)
        self.base,self.ori,self.e,self.poly,self.cop=map(np.array,zip(*self.rows))
        self.m=m
    def add(self,label,probs,rates,words,d):
        probs=np.maximum(0,probs);probs/=probs.sum();rates=np.array(rates)
        b,o,e,_=core(probs,rates,words,d)
        N=1<<d
        p=np.zeros(2*N)
        p[words]=probs*rates;p[np.array(words)+N]=probs*(1-rates)
        X=np.arange(2*N);cop=[];poly=np.zeros((len(self.ks),4,2,8))
        for k0,k in enumerate(self.ks):
            support=(rates>0)&(rates<1)
            q=rates[support]
            cop.append(sum(probs[support]*(q-q**k)*np.log(q/(1-q))))
            for c in range(N):
                table=np.zeros(2*N)
                for v in np.unique(X[p>0]&c):
                    arm=p*((X&c)==v);pc=arm.sum()
                    table+=pc*unions(arm/pc,k)
                for l in range(4-d):
                    poly[k0,c.bit_count()+l,:,:N]+=comb(3-d,l)*table.reshape(2,N)
        self.rows.append((b,o,e,poly,cop));self.labels.append(label)
    def read(self,t,a):
        r=1-t;m=self.m;sp=2*m*(1-m);A=h(a)/LN2
        f=(1-2*a)*self.base[:,None]+(2*a-A)*self.ori[:,None]+sp*(h(a)-2*a*LN2)
        d=h(m*m)-h(m)
        f0=(1-2*a)*d+sp*(h(a)-2*a*LN2)
        return np.r_[t*d+r*self.base,self.base],np.vstack((t*f0+r*f,f))
    def common(self,k,t):
        ix=self.ks.index(k);m=self.m;r=1-t
        w=np.einsum('naxb,a->nxb',self.poly[:,ix],np.array([t**i*r**(3-i) for i in range(4)]))
        y=w[:,0].sum(axis=-1)
        cond=entr(w).sum(axis=(1,2))-entr(w.sum(axis=1)).sum(axis=1)
        un=h(t*m+r*y)-t*h(m)-r*h(y)+r*(cond-self.e)
        return np.r_[un,r*self.cop[:,ix]]
    def hybrid(self,t,a,ec,el):
        return np.vstack((np.broadcast_to((1-t)*self.ori[:,None]*(1-el),(len(self.e),len(a))),
                          np.broadcast_to(self.ori[:,None]*(1-t*ec-(1-t)*el),(len(self.e),len(a)))))
