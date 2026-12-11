"""Independent B.6 proof checks on the calibrated .38880 low-fit profile."""
from scalar_checks import *
import itertools,math
profile=json.loads(Path('replay_run/computation/max2_38880_low_fit_low.json').read_text())
f=list(map(I,profile['low']['F']));g=list(map(I,profile['low']['G']))
assert list(map(lambda z:z.lo,f))==list(map(D,'-.3030050278887938432 1.5447806312126960 -1.607644351759 -1.3862748119160 .996946416599 .432523054443 .258652926850 -.817905726769'.split()))
assert list(map(lambda z:z.lo,g))==list(map(D,'.082253478458 -.209040534007 0 -.270000000000'.split()))
ref=I('.6116');sigma=ref.sq();rho=(1-ref)/(1+ref);adapt=I('.30')
def poly(cs,x):
    v=I(0)
    for c in reversed(cs):v=v*x+c
    return v
def dpoly(cs):return [i*v for i,v in enumerate(cs) if i]
def pooled(p,t,z):return 1-(1-p)*(1-z+z*t)
def div(x,y):return -h(x)-x*y.log()-(1-x)*(1-y).log()
def val(p,t):
    gp=poly(g,p)
    return (1-p)*(A*div(t,rho)-gp*(t-rho))-poly(f,p)-sum(w*div(pooled(p,t,z),pooled(sigma,rho,z)) for z,w in arms)
def slope(p,t):
    return A*(h1(rho)-h1(t))-poly(g,p)+sum(w*z*(h1(pooled(sigma,rho,z))-h1(pooled(p,t,z))) for z,w in arms)
def channel():
    floor=D('.000017847276');least=1;count=0
    queue=[I(D(i)/32,D(i+1)/32) for i in range(32)]
    while queue:
        p=queue.pop()
        if p.hi==1:
            tvals=[val(p,I(D(j)/16,D(j+1)/16)).lo for j in range(16)]
            v=min(tvals)
        else:
            lo,hi=D(0),D(1);pc=I((p.lo+p.hi)/2)
            for _ in range(12):
                zz=(lo+hi)/2
                if slope(pc,I(zz)).lo>0:hi=zz
                else:lo=zz
            t=I((lo+hi)/2)
            v=(val(p,t)-(1-p)*slope(p,t).sq()/(8*(A-a))).lo
        if v>floor:
            count+=1;least=min(least,v)
        else:
            assert p.hi-p.lo>D('1e-13'),(p,v)
            queue.extend(halve(p))
    print('channel tiles',count,'floor',least,flush=True)
def joint():
    least=100
    for j in range(24):
        m=I(D('.6112')+D('.0178')*j/24,D('.6112')+D('.0178')*(j+1)/24);chi=1/m-1-rho
        for l in range(64):
            p=I(D(l)/64,D(l+1)/64)
            gp=poly(dpoly(g),p);gpp=poly(dpoly(dpoly(g)),p)
            for v,t in itertools.product([0,1],repeat=2):
                sm=(1-p)*(v-rho)+chi*p+m-1+rho
                rhs=1-p*(1-a)+p*(1-p)*(2*gp*(t-rho-chi)+(1-p)*(v-t)*gpp)+(1-p)/(2*adapt)*(gp-2*adapt*sm).sq()
                least=min(least,(hist+1-rhs).lo)
    assert least>8
    # m0=s on the whole low band. A rational perturbation of the mean is not needed.
    diag={}
    for j in range(2,8):
        gj=g[j] if j<len(g) else 0;prev=g[j-1] if j<=len(g) else 0
        diag[j]=hist/(j*(j-1))-f[j]-(1-rho)*gj-(1+rho)*prev
    z=adapt/s.sq();u=[-2*s,1,0]
    mat=[[(diag[i+2] if i==j else (g[3] if {i,j}=={1,2} else I(0)))+z*u[i]*u[j] for j in range(3)] for i in range(3)]
    piv=[]
    for j in range(3):
        piv.append(mat[j][j].lo)
        for k0 in range(j+1,3):
            for l in range(j+1,3):mat[k0][l]-=mat[k0][j]*mat[j][l]/mat[j][j]
    piv.extend(diag[j].lo for j in range(5,8))
    assert min(piv)>D('.00278')
    assert (s*a0(I('.629'))).lo>D('.30')
    print('Hessian all endpoints',least,'Gram pivot/diagonal minimum',min(piv),'s*A0(.629)',(s*a0(I('.629'))).lo,flush=True)
if __name__=='__main__':joint();channel()
