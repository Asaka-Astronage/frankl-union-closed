"""Read only cert.txt. Search the limiting local score after exact corner normalization."""
from model import *
from fractions import Fraction as F
q=.5982945;s=.025;D=1.81025
def blocks():
    X=iter(map(int,open('cert.txt').read().split()))
    def t(n,d=1):return np.array([next(X) for i in range(n)],dtype=np.int64)/d
    t(2*next(X))
    for _ in range(next(X)):
        n=next(X);t(3+n*4+10)
    for b in range(next(X)):
        n=next(X);r=next(X)/1000;m=next(X);g=t(n,1e9)
        planes=[]
        for j in range(m):
            a,c=t(2,1000);u=t(6);w=t(n*5,1e12).reshape(5,-1)
            planes.append((a,c,u,w))
        cells=t(7*n*(n-1)).reshape(2,-1,7)/np.array([2**40]*5+[1024,10**8])
        yield g,r,planes,cells
def surface(block,idx):
    g,r,planes,cells=block
    a,b,c,(w,f,l,u,v)=planes[idx]
    c=c/1e12
    z=h(g)
    t=(c[0]/2+c[1]*g+c[3]*z-a*f+b*l)[None,:]+c[2]*np.outer(g,g)/2+c[4]*np.outer(g,z)+c[5]*np.outer(z,z)/2+np.outer(w,g-q)+np.outer(f-l,z)
    B=t+t.T;C=u[None,:]+u[:,None]+np.outer(v,v)
    i,j=indices(g)
    Z0=score(g,cells[0],.764);Z1=score(g,cells[1],.85,kernel(g,r))
    d0=(Z0+(s*C-B)[i,j]).min(0)
    d1=(Z1-C[i,j]).min(0)
    A0=lower(g,Z0-d0);A1=lower(g,Z1-d1)
    return A0+s*A1,A0+s*C,B,(d0,d1)
def mean(block,idx):
    a,b,c,_=block[2][idx]
    Q=F(1196589,2000000)
    def ev(e):
        return sum(F(int(x),10**12)*y for x,y in zip(c,[1,2*Q,Q*Q,2*e,2*Q*e,e*e]))/e-F(7241,4000)
    return min((ev(t),t) for t in [F(round(a*1000),1000),F(round(b*1000),1000)])
def gridmin(block,idx):
    G,r,planes,cells=block;a,b=planes[idx][:2]
    A,T,B,_=surface(block,idx)
    Y=h(G)
    # at interval endpoints a,b try every extremal law on {0,x,y}
    X=G[1:-1];HX=Y[1:-1]
    best=(np.inf,)
    for e in [a,b]:
        i,j=np.tril_indices(len(X),-1);i+=1;j+=1
        det=G[i]*Y[j]-G[j]*Y[i]
        w=(q*Y[j]-G[j]*e)/det;v=(G[i]*e-q*Y[i])/det;z=1-v-w
        ok=(w>=0)&(v>=0)&(z>=0)
        if not ok.any():continue
        i,j,w,v,z=[t[ok] for t in [i,j,w,v,z]]
        def gap(M):
            return (M[i,i]*w*w+M[j,j]*v*v+M[0,0]*z*z+2*(M[i,j]*v*w+M[0,i]*z*w+M[0,j]*z*v))/e-D
        k=np.argmin(gap(A))
        vals=tuple(map(float,[gap(A)[k],e,G[i[k]],G[j[k]],w[k],v[k],z[k],gap(T)[k],gap(B)[k]]))
        best=min(best,vals)
    return best
if __name__=='__main__':
 extrem=[]
 for b,block in enumerate(blocks()):
    for idx in range(len(block[2])):
        y=mean(block,idx);w=gridmin(block,idx);extrem.append((y,b,idx))
        print(b,idx,float(y[0]),w)
 print(min(extrem))
