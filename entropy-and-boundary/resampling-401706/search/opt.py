from model import *
from ctypes import CDLL,c_void_p,c_int,c_double
import time,sys
def norms(c,k,d=0,n=18,diag=False):
    f=CDLL('./norms.dylib').calc
    f.argtypes=[c_int,c_void_p,c_double,c_double,c_int,c_int,c_void_p,c_void_p];f.restype=None
    c=np.ascontiguousarray(c,dtype=np.float64);assert c.shape[1]==8
    m=len(c); z=np.empty(m)
    f(m,c.ctypes.data,k,d,150,1,z.ctypes.data,z.ctypes.data)
    if diag:return z
    P=np.empty((m,m));z/=2
    f(m,c.ctypes.data,k,d,n,0,P.ctypes.data,z.ctypes.data)
    np.fill_diagonal(P,2*z)
    return P
def params(b,arm,mode):
    G,rho,planes,cells=read()[1][b]
    k=K[arm];d=0
    c=np.c_[cells[arm],np.zeros(len(cells[arm]))]
    i,j=np.tril_indices(len(G)-1);x=(G[i]+G[i+1])/2;y=(G[j]+G[j+1])/2
    if mode=='mid':
        c[:,6]=np.where(x<.065,-.53,np.where(y>.26,.035,0))

    if mode in ('smooth','adapt','opt'):
        # rescale nonzero amplitudes without changing any nonzero self-term
        f=np.where(c[:,6]<0,-.618,np.where(c[:,6]>0,.007,0))
        c[:,1:4]*=np.exp(.5*(c[:,6]**2-f**2))[:,None]
        c[:,6]=f
        if mode!='adapt':
            # Rank-one balanced two-class kernel, stored directly
            p=c[:,4].copy()
            c[:,4]=c[:,5]*np.sqrt((1-p)/p)
            c[:,5]=-c[:,5]*np.sqrt(p/(1-p))
            if mode=='opt':
                active=(x>.54)&(x<.71)&(y>.54)&(x*y<.458)&(x*y>.396)&(abs(x-y)<.05)
                t=(x+y-2*x*y)/(1-x*y)
                z=np.sqrt(np.maximum(0,4*.161597-t*t))
                c[active,4]=(z/t)[active];c[active,5]=(-z/(1-t))[active]
                c[active,0]=1.
                c[active,1:4]=(np.stack([x*(1-y),y*(1-x),(1-x)*(1-y)],axis=1)/(1-x*y)[:,None])[active]*np.exp(.195184721-.5*.007**2)

    if mode.startswith('fine'):
        f=c[:,6].copy()
        center=.647
        r=np.sqrt(((x-center)**2+(y-center)**2)/2)
        f[f>0]=np.clip(.007+.038*(r[f>0]/.083)**2,.007,.045)
        f[f<0]=-np.clip(.6175-2.1*(x+y)[f<0],.48,.6175)
        c[:,1:4]*=np.exp(.5*(c[:,6]**2-f**2))[:,None]
        c[:,6]=f
        if mode.endswith('r'):
            p=c[:,4].copy()
            c[:,4]=c[:,5]*np.sqrt((1-p)/p)
            c[:,5]=-c[:,5]*np.sqrt(p/(1-p))
    if mode in ('high','high2','high3','high4'):
        f=c[:,6].copy()
        r=np.sqrt(((x-.646)**2+(y-.646)**2)/2)
        vmax={'high':.018,'high2':.024,'high3':.024,'high4':.016}[mode]
        f[f>0]=np.clip(.007+(vmax-.007)*(r[f>0]/.05)**2,.007,vmax)
        if mode in ('high3','high4'):
            f[f<0]=-np.maximum(.49,.58-1.6*(x+y)[f<0])
        c[:,1:4]*=np.exp(.5*(c[:,6]**2-f**2))[:,None]
        c[:,6]=f
    if mode=='boost':
        f=np.where(c[:,6]<0,-.469,np.where(c[:,6]>0,.09,0))
        c[:,1:4]*=np.exp(.5*(c[:,6]**2-f**2))[:,None]
        c[:,6]=f
    if mode.startswith('as'):
        d=int(mode[2:])*.01
        z=c[:,1:3].sum(1)/c[:,1:4].sum(1)
        r=(c[:,1]-c[:,2])/c[:,1:4].sum(1)
        c[:,7]=np.sqrt(np.tanh(.25*np.log(2)*d/k))*np.minimum(1,abs(r)/.55)
    return c,k,d
if __name__=='__main__':
    b,arm=map(int,sys.argv[1:3]);mode=sys.argv[3]
    c,k,d=params(b,arm,mode)
    t=time.time();P=norms(c,k,d);print(b,arm,mode,len(c),'seconds',time.time()-t,flush=True)
    np.save('N%d%d%s'%(b,arm,mode),P.astype('f'))
