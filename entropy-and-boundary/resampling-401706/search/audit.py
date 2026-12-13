"""Re-evaluate the old polynomial margins and rank-restricted support LPs."""
from model import *
from fractions import Fraction as F
import frozen
def find(G,q,e,J,D):
    i,j=np.tril_indices(len(G)-1,-1)
    i+=1;j+=1
    X=G[i];Y=G[j]
    det=X*h(Y)-Y*h(X)
    a=(q*h(Y)-Y*e)/det
    b=(X*e-q*h(X))/det
    c=1-a-b
    f=(a*a*J[i,i]+b*b*J[j,j]+c*c*J[0,0]+2*a*b*J[i,j]+2*c*(a*J[i,0]+b*J[j,0]))/e-D
    k=np.argmin(np.where(np.minimum.reduce([a,b,c])>=0,f,np.inf))
    return float(f[k]),G[[0,j[k],i[k]]],np.array([c[k],b[k],a[k]]),[0,j[k],i[k]]
def rank(J,m,V):
    # C=u+u'+sum theta_i v_i v_i' <= J with theta_i nonnegative.
    n=len(m); i,j=np.tril_indices(n);T=np.eye(n)
    for r in range(V.shape[1]+1):
        B=V[:,:r]
        res=linprog(-np.r_[2*m,(m@B)**2],np.c_[T[i]+T[j],B[i]*B[j]],J[i,j],
                    bounds=[(None,None)]*n+[(0,None)]*r,
                    options={'primal_feasibility_tolerance':1e-10,'dual_feasibility_tolerance':1e-10})
        if not res.success:raise ArithmeticError(res.message)
        print('rank',r,'loss vs product',m@J@m+res.fun)
def show():
    old=read()[1]
    al=[]
    for b,block in enumerate(old):
        G,r,planes,cells=block
        for l,(plane,_,_,A,B) in enumerate(cached(block)):
            lo,hi,(u,v),_,c,_=plane
            Q=F(29917,50000)
            for end in [lo,hi]:
                e=F(round(end*1000),1000)
                val=sum(F(round(z*1e10),10**10)*m for z,m in zip(c,[1,2*Q,Q*Q,2*e,2*Q*e,e*e]))/e-F(18047,10000)
                al.append((val,b,l,e))
                if end in (.48,.585,.595,.600,.605,.61,.67,.674):
                    print('old',b,l,end,float(val))
                if lo==.60 and end==lo:
                    f,x,m,i=find(G,q0,end,A+S*B,1.8047)
                    print('old law',f,x,m)
                    rank(B[np.ix_(i,i)],m,np.c_[v[i],x,x*x])
    print('minimum',min(al))
    data=list(frozen.blocks())[3];G,r,planes,cells=data
    for l,(lo,hi,c,w) in enumerate(planes):
        if lo!=.585:continue
        A,T,B,(d0,d1)=frozen.surface(data,l)
        J=lower(G,score(G,cells[1],.85,kernel(G,r))-d1)
        f,x,m,i=find(G,frozen.q,lo,A,frozen.D)
        print('grid near-minimizer',f,x,m)
        x=np.array([0,.657,.663]);i=[int(np.argmin(abs(G-t))) for t in x]
        m=np.linalg.solve(np.stack([np.ones(3),x,h(x)]),[1,frozen.q,lo])
        print('new law',x,m)
        print('experiment 1 matrix',J[np.ix_(i,i)])
        rank(J[np.ix_(i,i)],m,np.c_[w[-1,i],x,x*x])
if __name__=='__main__':show()
