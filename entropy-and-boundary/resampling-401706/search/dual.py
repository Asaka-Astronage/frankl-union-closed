"""Upper envelope from three self tests and one cross test on {0,x}."""
import numpy as np
from scipy.optimize import linprog,minimize_scalar,brentq
def h(x):return -x*np.log(x)-(1-x)*np.log(1-x)
def envelope(q,x,k,g,delta=0,r=0,detail=False):
    p=q/x
    a=p*p*g;u=p*p*(1-g);v=(1-p)**2
    C=2**(1/k)
    # t is the positive multiplier in (C1)
    t=v*(C-1)/u
    for _ in range(10):
        z=np.minimum(1,a*(C+2*t+t*t)/(a+u+v))
        t=2*v*(C-z)/(u-v+np.sqrt((u-v)**2+4*u*v*(C-z)))
    if np.any(r):t=r
    z=np.minimum(1,a*(C+2*t+t*t)/(a+u+v))
    m=np.log(2)/4+k*np.log(np.cosh(delta*np.log(2)/(4*k)))
    loss=(u+v)*np.log((C-z+2*t+t*t)/(u+v)**2)+2*u*np.log(u)+2*v*np.log(v/t)
    e=p*h(x)
    out=(k*(2*p*p*h(g)+a*np.log(z)+loss)+2*p*(1-p)*m)/e-1-k
    return (out,t,z) if detail else out
def inc(x,d):return np.minimum(x*(1-d),d*(1-x))**2/(d*(1-d))
q=.5982945
def test(x,q=q,k=.764,k1=.85,s=.025,d=.62,r=.225):
    return envelope(q,x,k,x*x)+s*envelope(q,x,k1,x*x+r*inc(x,d))
if __name__=='__main__':
 sol=minimize_scalar(test,bounds=(.626,.675),method='bounded',options={'xatol':1.e-14})
 print(sol)
 for x in [.637,.643,.645,.647,.649,.650,.651,.653,.655,.657,.66,.665,.67]:
    print(x,q/x,q*h(x)/x,test(x),envelope(q,x,.764,x*x,detail=True),envelope(q,x,.85,x*x+.225*inc(x,.62),detail=True))
