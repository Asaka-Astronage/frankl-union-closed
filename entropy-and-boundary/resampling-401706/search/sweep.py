from search_lp import *
def charges(data,idx,change,slope=0,offset=1,small=0,adjust=0):
    G,planes,Z,M=data
    a,b,(u,v),*_=P=planes[idx]
    Q,C=evalplane(G,P)
    i,j=indices(G);x=G[i].mean(0);y=G[j].mean(0)
    d0,d1=(Z[0]+(S*C-Q)[i,j]).min(0),(Z[1]-C[i,j]).min(0)
    t=gett(a,b,q0)
    w=np.exp(np.minimum(np.hypot(np.minimum(x,abs(x-t)),np.minimum(y,abs(y-t)))*slope,13))
    w[x<.1]*=offset
    d0-=change*np.clip((.03-x)/.015,0,1)
    if small:d0-=np.maximum(0,small-(abs(x-t)+abs(y-t))*.001)
    if adjust:d1+=np.minimum(0,.5*np.diag(M[1]))
    return [fix(N,c,w) for N,c in zip(M,[d0,d1])]
if __name__=='__main__':
    mode=sys.argv[1];idx=int(sys.argv[2]);arm=sys.argv[3] if len(sys.argv)>3 else 'orig'
    data=loadset(3,[mode,arm])
    for slope,offset in [(0,1),(40,1),(60,2),(60,20),(120,20),(100,500)]:
        for change in [.001,.002,.003]:
            p=charges(data,idx,change,slope,offset,0,arm!='orig')
            val,sol,v,err=direct(data,idx,p,s=.02255)
            print(idx,mode,arm,slope,offset,change,round(val*1e6,3),flush=True)
