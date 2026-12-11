"""One explicit fully disclosed, copied-prefix completion per archived R3 marginal."""
from pathlib import Path
import gzip,json
import numpy as np
from scipy.special import entr,xlogy
from games import h,LN2
path=Path(__file__).resolve().parents[2]/'pair-and-boundary/yang-zhang/cap-equal-s005.json.gz'
def main():
    data=json.loads(gzip.decompress(path.read_bytes()))
    m=1-float(data['p']);a,b,_=np.array(data['phases']).T/data['value_scale']
    p=np.stack((1-a,a-b,b),axis=1)
    x=np.stack((a*0,(m-b)/(a-b),a*0+1),axis=1)
    e=(p*h(x)).sum(axis=1)
    u=x[:,:,None]*x[:,None,:];v=x[:,:,None]+x[:,None,:]-2*u
    P=p[:,:,None]*p[:,None,:]
    # Chain support label 0,1,3; coordinate counts determine the unordered label pair.
    joined=0
    for z in range(3):
        keep=np.maximum.outer(np.arange(3),np.arange(3))==z
        size=np.sum(P*keep,axis=(1,2));om=(P*keep*u).sum(axis=(1,2))
        joined+=size*h(np.divide(om,size,where=size>0,out=np.zeros_like(om)))
    base=joined-e
    orient=2*(h(m)-e)-2*h(m)+2*m*(1-m)*LN2+(P*(entr(u)+entr(v)+entr(np.maximum(0,1-u-v)))).sum(axis=(1,2))
    scenarios=[(.4,.9210789919564641,.6835393721741071,2,[(2,.21078107148145855)],[(14,.7892189285185415)]),
               (.4,.9217268987544885,.6884644558091576,2,[(2,.2096281520258724)],[(14,.7903718479741276)]),
               (.391,.6497080117262739,3.143369882,3,[(3,1)],[]),
               (.391,.7577098017015869,1.9569105382403895,12,[(2,.49734909564779217),(3,.5026509043522078)],[])]
    for freq,t,T,k,ordinary,hybrid in scenarios:
        s=1-freq;g=2*s-1
        B=T+sum(w*(2*s*2**-j/g-1) for j,w in ordinary+hybrid)
        cm=0
        for row in range(3):
            q=x[:,row];v=q-q**k
            cm+=p[:,row]*(xlogy(v,q)-xlogy(v,1-q))
        total=B*base+g*T*(1-t)*cm
        for j,w in ordinary:
            a=2**-j;A=h(a)/LN2
            total+=w*((1-2*a)*base+(2*a-A)*orient+2*m*(1-m)*(h(a)-2*a*LN2))
        for j,w in hybrid:total+=w*(1-t)*(1-h(2**-j)/LN2)*orient
        print('p,k,count,three-atom,min e,min margin,index,max margin',freq,k,len(e),sum(p[:,2]>0),min(e),min(total),np.argmin(total),max(total))
if __name__=='__main__':main()
