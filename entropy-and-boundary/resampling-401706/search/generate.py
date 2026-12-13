"""Generate proposals, outside the trusted verification path."""
from search_lp import *
import pathlib
Path=pathlib.Path
# Keep the supplied fit snapshots intact when running a fresh LP search.
OUTPUT=Path('refit')
Q=.5982945;S1=.025
def fmt(ar,unit=10**12):
    return ' '.join(map(str,np.rint(np.asarray(ar).ravel()*unit).astype(np.int64)))+'\n'
def low_job(j):
    idx=max(j,0)
    for m in ([3,4] if idx<2 else [2,3] if idx<5 else [1,2,3] if idx<8 else [0,1,2]):
        mesh=trialmesh(m);g,s,_,L=mesh
        a,b,lam,c,w,aux=L[idx]
        if j==-1:a,b,lam=0,.0004,.00028
        if j==0:a,b,lam=.0004,.001,.00094
        L[idx]=(a,b,lam,c,w,aux)
        val,sol,v,pr,pr2,err=lowfit(mesh,idx,q=Q,s=S1,start=.0001)
        print('low',j,m,len(g),val,err,flush=True)
        if val>1.e-5+(2.1*err+1.e-9)/.0001:
            # absorb every LP residual, even if it occurred at a different node
            sol[0]-=2.1*err+1.e-9
            sol[3]-=1.1*err
            sol[10+len(g):-1]-=.51*err
            n=len(g)
            # low forecast mesh, sigma, lambda, polynomial, W, C terms
            e=f'{n} '+fmt([a,b,lam],10**9)+fmt(g,10**9)+fmt(s)
            e+=fmt(sol[:10])+fmt(sol[10:10+n])+fmt(sol[10+n:-1]/S1)+fmt(v)
            (OUTPUT/f'l{j}').write_text(e)
            return
    raise RuntimeError(f'No satisfactory low plane {j}')
@lru_cache(maxsize=1)
def inputset(b):
    return loadset(b,['high','orig'],rho=.225) if b==3 else data_for(b)
def high_job(t):
    b,idx=t;data=inputset(b);G,planes,Z,M=data
    a,c=planes[idx][:2];s=S1
    opts=[(0.,0)] if b<3 else [(.001,10 if idx==2 else 40),(.001,10),(0.,0),(.0007,40)]
    best=(-10,)
    for change,slope in opts:
        p=charges(data,idx,change,slope)
        for dx in ([.0007,0,-1] if b==3 else [-1,0]):
            z=p.copy()
            if dx>=0:
                i,j=indices(G);x=G[i].mean(0);y=G[j].mean(0)
                X=G[np.argmin(abs(G-gett(a,c,q0)))]
                close=np.hypot(x-X,np.minimum(y,abs(y-X)))
                d=p[0]-np.clip(1-close/.04,0,1)*(.06*dx)
                w=np.exp(np.minimum(close*130,17));w[x<.1]=20
                z[0]=fix(M[0],d,w)
            val,sol,v,err=direct(data,idx,z,q=Q,s=s,tol=2.5e-7)
            if err<5.e-8 and val>best[0]:best=val,sol,v,err,change,slope,dx
            if best[0]>6.e-6:break
        if best[0]>6.e-6:break
    val,sol,v,err,*p=best
    print('high',b,idx,val,err,p,flush=True)
    n=len(G)
    t=fmt([a,c],1000)+fmt(sol[:6])+fmt(sol[6:6+3*n].reshape(3,n))+fmt(sol[6+3*n:-1]/s)+fmt(v)
    (OUTPUT/f'h{b}_{idx}').write_text(t)
def finish(path='candidate.txt',folder=Path('build')):
    L,blocks=read()
    with open(path,'w') as f:
        f.write(str(len(L[0]))+' '+fmt(L[0],10**9)+fmt(L[1])+'24\n')
        for j in range(-1,23):
            lines=(folder/f'l{j}').read_text().splitlines()
            # room for integer evaluation of tiny square roots
            if j in (9,16,17,18,19):
                c=lines[3].split()
                c[0]=str(int(c[0])-(30000 if j==16 else 16000))
                lines[3]=' '.join(c)
                lines[5]=' '.join(str(int(x)-100000) for x in lines[5].split())
            del lines[2]  # sigma is defined globally on the coarse mesh
            f.write('\n'.join(lines)+'\n')
        f.write('4\n')
        for b,(G,r,planes,cells) in enumerate(blocks):
            if b==3:r=.225
            f.write(f'{len(G)} {round(r*1000)} {len(planes)}\n'+fmt(G,10**9))
            for idx in range(len(planes)):f.write((folder/f'h{b}_{idx}').read_text())
            for arm in range(2):
                x,k,d=params(b,arm,(['orig','mid','orig','high'][b] if not arm else 'orig'))
                assert d==0
                np.savetxt(f,np.rint(x[:,:7]*np.array([2**40]*5+[1024,10**8])).astype('int64'),fmt='%d')
if __name__=='__main__':

 if 'finish' in sys.argv:finish()
 else:
    OUTPUT.mkdir(exist_ok=True)
    with ProcessPoolExecutor(11) as pool:
        jobs=[pool.submit(low_job,j) for j in range(-1,23)]
        jobs.extend([pool.submit(high_job,(b,i)) for b in [3,0,1,2] for i in range([8,5,4,17][b])])
        for job in jobs:job.result()
