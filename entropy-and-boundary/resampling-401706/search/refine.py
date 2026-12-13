from search_lp import *
def study(t):
    idx,rho=t
    data=loadset(3,['high','orig'],rho=rho)
    G,planes,Z,M=data
    p=charges(data,idx,.001,10 if idx==2 else 40)
    a,b=planes[idx][:2]
    xx=np.argmin(abs(G-gett(a,b,q0)))
    # avoid poor off-support allocation with smaller active face
    i,j=indices(G);x=G[i].mean(0);y=G[j].mean(0)
    vals=[]
    for r in [0,1]:
        for dx in [0,.0004,.0007,.0011,.0016]:
            if r==1 and dx==0:continue
            z=p.copy()
            d=p[r].copy()
            close=np.hypot(x-G[xx],np.minimum(y,abs(y-G[xx])))
            d-=np.clip(1-close/.04,0,1)*(dx if r else .06*dx)
            w=np.exp(np.minimum(close*130,17));w[x<.1]=20
            z[r]=fix(M[r],d,w)
            val,sol,v,err=direct(data,idx,z,s=.025)
            vals.append(round(val*1e6,3))
    print(idx,rho,vals,flush=True)
if __name__=='__main__':
 with ProcessPoolExecutor(8) as pool:list(pool.map(study,[(idx,rho) for idx in [2,3,4,5] for rho in [.225,.23]]))
