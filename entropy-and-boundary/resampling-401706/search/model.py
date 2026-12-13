import numpy as np
from scipy.special import entr, xlogy
from scipy.optimize import linprog, minimize, minimize_scalar
def h(x):return entr(np.clip(x,0,1))+entr(np.clip(1-x,0,1))
def read():
    X=iter(map(int,open("base.txt").read().split()))
    def get():return next(X)
    def take(n,d=1.):return np.array([get() for i in range(n)])/d
    def grid():return take(get(),1e8)
    def kn():return take(get()).astype(int)
    g=grid();s=grid();k=kn()
    low=[]
    for _ in range(get()):
        l,r,lam=take(3,1e8)
        c=take(10,1e10);v=take(len(k),1e10)
        aux=take(2*len(g),1e10).reshape(2,-1)
        low.append((l,r,lam,c,v,aux))
    blocks=[]
    for _ in range(get()):
        G=grid();rho=get()/1e8;n=get()
        planes=[]
        for __ in range(n):
            a,b=take(2,1e3);aux=take(2*len(G),1e10).reshape(2,-1)
            ks=kn();c=take(6,1e10);w=take(3*len(ks),1e10).reshape(3,-1)
            planes.append((a,b,aux,ks,c,w))
        cells=take(len(G)*(len(G)-1)*7).reshape(2,-1,7)/np.array([2**40]*5+[1024,100])
        blocks.append((G,rho,planes,cells))
    assert next(X,None)==None
    return (g,s,k,low),blocks
q0=.59834;K=(.764,.85);S=.022
def kernel(G,rho,d=.62):
    v=np.minimum(G*(1-d),(1-G)*d)
    return rho*np.outer(v,v)/(d*(1-d))
def indices(G):
    i,j=np.tril_indices(len(G)-1)
    return np.array([i,i,i+1,i+1]),np.array([j,j+1,j,j+1])
def score(G,cells,k,inc=0):
    i,j=indices(G);x=G[i];y=G[j];g=(np.outer(G,G)+inc)[i,j]
    p=np.array([g,x-g,y-g,1-x-y+g]).clip(0,1)
    return 2*k*(entr(p)+p*np.log(cells[:,:4].T[:,None,:])).sum(axis=0)
def lower(G,z):
    i,j=indices(G)
    m=np.full((len(G),len(G)),1e5)
    np.minimum.at(m,(i,j),z)
    return np.minimum(m,m.T)
def evalplane(G,P,q=q0):
    a,b,(u,v),ks,c,w=P
    C=u[:,None]+u[None,:]+np.outer(v,v)
    W,f,g=np.array([np.interp(G,[0]+list(G[ks])+[1],[0]+list(A)+[0]) for A in w])
    t=h(G)
    B=(c[0]/2+c[1]*G+c[3]*t-a*f+b*g)[None,:]+c[2]*np.outer(G,G)/2+c[4]*np.outer(G,t)+c[5]*np.outer(t,t)/2+np.outer(W,G-q)+np.outer(f-g,t)
    return B+B.T,C
def cached(block):
    G,rho,planes,cells=block;i,j=indices(G)
    z0=score(G,cells[0],K[0]);z1=score(G,cells[1],K[1],kernel(G,rho))
    for P in planes:
        B,C=evalplane(G,P)
        d0=(z0+(S*C-B)[i,j]).min(axis=0)
        d1=(z1-C[i,j]).min(axis=0)
        yield P,d0,d1,lower(G,z0-d0),lower(G,z1-d1)
if __name__=='__main__':
    low,blocks=read()
    for block in blocks:
        G,rho,planes,cells=block
        print(G)
        for P,d0,d1,A,B in cached(block):
            a,b=P[:2]
            x=minimize_scalar(lambda t:abs(q0/t*h(t)-(a+b)*.5),bounds=[q0,1],method='bounded').x
            j=np.argmin(abs(G-x));t=G[j];p=q0/t
            def show(A):
                u,v,w=A[0,0],A[j,0],A[j,j]
                return np.round([u,v,w,u-2*v+w,(u*(1-p)**2+v*2*p*(1-p)+w*p**2)/(p*h(t))],6)
            if p<1: print(a,round(t,5),round(p,6),show(A),show(B))
        for x,y in [(0,0),(.643,0),(.643,.643),(.8,0),(.8,.8),(.6,.6),(.7,.6)]:
            i,j=np.tril_indices(len(G)-1);l=np.argmin((G[i]-x)**2+(G[j]-y)**2);print(x,y,cells[:,l,:].round(5))
