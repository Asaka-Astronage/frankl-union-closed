"""Fit piecewise transfer multipliers against a finite grid. Discovery only."""
import json
import warnings
import numpy as np
from scipy.optimize import linprog, OptimizeWarning
from scipy.special import xlogy
from certify_exponent import archive, Q

knots = np.array(list(range(50,101,2)) + [55,61,65,83,97])
knots.sort()
cuts = np.arange(50, 99) / 100
h = lambda x: -xlogy(x,x)-xlogy(1-x,1-x)
def discover():
    archive.prepare()
    archive.tighter_lines()
    archive.original.ELL = list(map(Q, ['.01','.02','.04','.06','.08','.1','.12','.16','.2','.25','.3','.4','.6','.8','1','1.5','2','3','4','6','10']))
    archive.original.coeffs.cache_clear()
    means = np.unique(np.r_[np.linspace(.5,.99999,501), knots/100, cuts, cuts[1:]-1e-8,1-10.**-np.arange(2,10)])
    ratios = np.unique(np.r_[np.linspace(0,1,151),np.geomspace(1e-6,.25,60)])
    m,r,rev=np.meshgrid(means,ratios,[False,True],indexing='ij')
    m,r,rev=m.ravel(),r.ravel(),rev.ravel()
    j,k=np.where(rev,r,1.),np.where(rev,1.,r)
    A,B=.381967*m,.381967*(1-m)
    for _,s,t in archive.original.ALL_LINES:
        A=np.minimum(A,float(s)*m+float(t))
    for c,l in archive.original.coeffs():
        A=np.minimum(A,float(c)*m+float(l)*j*h(m))
        B=np.minimum(B,float(c)*(1-m)+float(l)*k*h(m))
    A=np.maximum(A,0)*j/(j+k); B=np.maximum(B,0)*k/(j+k)
    j,k=j/(j+k),k/(j+k)
    kn=knots/100
    nk,nc=len(kn),len(cuts)
    # Variables v, nu, late suffix increments, early/late transfer for A and B, and reciprocal exponent.
    sa=slice(2+nc,2+nc+nk)
    sb=slice(sa.stop,sa.stop+nk)
    dim=sb.stop+2
    x=np.zeros(dim); x[0]=1.86
    bias=(2*m-1)*(j-k)
    rows=[]; bounds=[]
    with warnings.catch_warnings():
        warnings.simplefilter('ignore', OptimizeWarning)
        for it in range(900):
            tr=x[1]*(j-k)+j*np.interp(m,kn,x[sa])+k*np.interp(m,kn,x[sb])
            eta=np.cumsum(x[2:2+nc])[np.searchsorted(cuts,m,side='right')-1]
            violation=[]
            for late in [False,True]:
                d=(1 if late else -1)*x[-2]
                coeff=np.ones_like(m)*(x[0]-1+d)
                if late: coeff-=4.236*eta
                # Max over actual norm up to its envelope, concave in the norm when coeff < 0.
                norm=np.sqrt(A)
                neg=coeff < 0
                norm[neg]=np.minimum(norm[neg],np.sqrt(B[neg])/(-coeff[neg]))
                val=(2-x[0])*bias+coeff*norm**2+(x[0]-1-d)*B+2*norm*np.sqrt(B)-d*(2*m-1)
                val+=eta*j-tr if late else tr
                i=val.argmax()
                violation.append(val[i])
                if val[i] < x[-1]+2e-9: continue
                c=norm[i]**2; d=B[i]; sign=-1 if late else 1
                row=np.zeros(dim)
                row[:2]=[c+d-bias[i],sign*(j[i]-k[i])]
                if late: row[2:2+nc]=(j[i]-4.236*c)*(cuts<=m[i])
                t=min(np.searchsorted(kn,m[i],side='right')-1,nk-2)
                u=(m[i]-kn[t])/(kn[t+1]-kn[t]); weights=np.array([1-u,u])
                for sl,size in [(sa,j[i]),(sb,k[i])]:
                    row[sl.start+t:sl.start+t+2]=sign*size*weights
                row[-2]=-sign*(c-d-(2*m[i]-1))
                row[-1]=-1
                rows.append(row); bounds.append(-(2*bias[i]-c-d+2*np.sqrt(c*d)))
            if max(violation)<=x[-1]+2e-9: break
            out=linprog(np.r_[np.zeros(dim-1),1],A_ub=rows,b_ub=bounds,
                        bounds=[(1.05,1.99),(-.2,.2)]+[(0,.3)]*(dim-4)+[(-.4,.4),(.2,.5)],
                        options={'dual_feasibility_tolerance':1e-10,'primal_feasibility_tolerance':1e-10})
            assert out.success,out.message
            x=out.x
    def round6(v): return [int(round(t*1e6)) for t in v]
    result=dict(asym=round6(x[-2:-1])[0],v=round6(x[:1])[0],nu=round6(x[1:2])[0],knots=knots.tolist(),cuts=round6(cuts),
                eta=round6(x[2:2+nc]),sa=round6(x[sa]),sb=round6(x[sb]),ell=[str(v) for v in archive.original.ELL])
    print('grid exponent',1/max(violation),'iterations',it)
    with open('multipliers_dense.json','w') as f: json.dump(result,f,indent=2)
if __name__=='__main__': discover()
