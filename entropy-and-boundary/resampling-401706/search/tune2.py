from search_lp import *
def test(t):
    idx,slope,change,rho=t
    data=data_for(3) if rho==.22 else loadset(3,['high','orig'],rho=rho)
    p=charges(data,idx,change,slope)
    val,sol,v,err=direct(data,idx,p,s=.025,q=.59830,show=False)
    print(idx,slope,change,rho,round(val*1e6,4),flush=True)
if __name__=='__main__':
 with ProcessPoolExecutor(10) as pool:
    list(pool.map(test,[(i,z,w,r) for i in [2,3,4,5,1] for z,w in [(40,.001),(10,.001),(50,.0007)] for r in [.225,.23,.235]]))
