"""Exact primal/dual checks after numerical LP discovery on finite join semilattices."""
import csv
import gzip
import itertools
import json
from fractions import Fraction as F
from scipy.linalg import qr
from pathlib import Path
import numpy as np
from scipy.optimize import linprog

HERE = Path(__file__).resolve().parent
def rat(x):
    return F(float(x)).limit_denominator(10**7)

def recover_vertex(matrix,rhs,guess):
    """Select independent active rows numerically, then solve that square system exactly."""
    active=np.flatnonzero(np.abs(guess)>1e-10)
    residual=matrix @ guess-rhs
    tight=np.flatnonzero(np.abs(residual)<1e-8)
    reduced=matrix[tight][:,active]
    _,_,pivots=qr(reduced.T,pivoting=True,mode='economic')
    rows=tight[pivots[:len(active)]]
    grid=[[F(int(matrix[i,j])) for j in active]+[F(int(rhs[i]))] for i in rows]
    for j in range(len(active)):
        pivot=next(k for k in range(j,len(grid)) if grid[k][j])
        grid[j],grid[pivot]=grid[pivot],grid[j]
        div=grid[j][j]
        grid[j]=[v/div for v in grid[j]]
        for k in range(len(grid)):
            if k!=j and grid[k][j]:
                t=grid[k][j]
                grid[k]=[v-t*u for v,u in zip(grid[k],grid[j])]
    result=[F(0)]*len(guess)
    for i,row in zip(active,grid): result[i]=row[-1]
    return result

def closure(generators):
    rows = {0}
    for a in generators:
        rows |= {a | b for b in rows}
    return sorted(rows)

def small(n):
    for code in range(1, 1 << (1 << n)):
        rows = [a for a in range(1 << n) if code >> a & 1]
        if all((code >> (a | b)) & 1 for i,a in enumerate(rows) for b in rows[:i]):
            yield str(code), rows

def fixtures():
    data = json.loads((HERE.parent / 'coupling_dual_anatomy/stationary_frequencies.json').read_text())
    for label in ['cycle5_uniform','cycle6_uniform','M3_uniform','family235_uniform']:
        yield label, data[label]['words']
    # Wave 3 hidden-hole construction on bits 3,4 (X), 5,6 (Y), and 7 (z).
    subsets=lambda m:[a for a in range(m+1) if a&m==a]
    holes=[subsets(24|128),subsets(96|128),[u|v for u in [0,8,16] for v in [0,32,64]]]
    yield 'wave3_35',closure([(248^h)|(1<<i) for i,H in enumerate(holes) for h in H])
    yield 'C4_with_chord5',closure([3,6,12,9,17,5])
    yield 'two_disjoint_triangles',closure([3,6,5,24,48,40])
    yield 'three_disjoint_edges',closure([3,12,48])
    yield '235_x_chain',closure([1,6,3,5,8,24,56])
    yield 'two_forks_6',closure([3,5,24,40])
    # A six-point cube over a five-point row, with only the last coordinate new at the top.
    yield 'cube5_top6',list(range(32))+[63]
    for filename in ['adversarial_selected.json','order_witnesses.json']:
        for label,words in json.loads((HERE/filename).read_text()).items():
            yield label,words

class Geometry:
    def __init__(self,rows,n):
        key=lambda a:(a.bit_count(), tuple(i for i in range(n) if a>>i&1))
        self.rows=sorted(rows,key=key)
        self.m=len(rows)
        self.n=n
        self.bits=np.array([[(a>>i)&1 for i in range(n)] for a in self.rows],dtype=int)
        self.deg=self.bits.sum(axis=0)
        self.edges=[]
        for i,a in enumerate(self.rows):
            upper=[j for j,b in enumerate(self.rows) if b!=a and a&b==a]
            self.edges.extend((i,j) for j in upper if not any(k!=j and self.rows[k]&self.rows[j]==self.rows[k] for k in upper))
        self.D=np.zeros((self.m,len(self.edges)),dtype=int)
        for t,(i,j) in enumerate(self.edges):
            self.D[i,t]=1
            self.D[j,t]=-1
        self.single=[e for e,(i,j) in enumerate(self.edges) if (self.rows[i]^self.rows[j]).bit_count()==1]
        self.up=np.array([sum(a&b==a for b in self.rows) for a in self.rows],dtype=int)

    def solve(self, kind, wfix=None):
        # All columns have integer coefficients. First block is a coordinate simplex.
        W=self.bits.copy()
        D=self.D
        if kind=='element':
            W=2*W
            for t in self.single:
                i,j=self.edges[t]
                W[:,(self.rows[i]^self.rows[j]).bit_length()-1]+=D[:,t]
            main=W; denom=2
        else:
            denom=1
            if kind=='unit': cols=D[:,self.single]
            elif kind=='cone':
                cols=(D @ np.array([self.up[j] for i,j in self.edges],dtype=int)).reshape(-1,1)
            elif kind=='routed':
                tails=sorted(set(i for i,_ in self.edges))
                cols=np.zeros((self.m,len(tails)),dtype=int)
                for t,(i,j) in enumerate(self.edges):
                    cols[:,tails.index(i)]+=D[:,t]*self.up[j]
            else: cols=D
            if wfix is not None:
                W=(W @ wfix).reshape(-1,1); denom=sum(wfix); cols=cols*denom
            main=np.column_stack([W,cols])
        nweights=W.shape[1]
        eq=np.r_[np.ones(nweights),np.zeros(main.shape[1]-nweights+1)]
        A=np.column_stack([-main,np.full(self.m,denom)])
        opt=linprog(np.r_[np.zeros(main.shape[1]),-1],A_ub=A,b_ub=np.zeros(self.m),A_eq=[eq],b_eq=[1],
                    bounds=(0,None),method='highs')
        assert opt.success,opt.message
        x=[rat(z) for z in opt.x[:-1]]
        c=rat(opt.x[-1])
        if max(x+[c],key=lambda z:z.denominator).denominator>100000 or any(abs(v*denom-rat(v*denom))>1e-12 for v in opt.ineqlin.marginals):
            *x,c=recover_vertex(np.vstack([A,eq]),np.r_[np.zeros(self.m),1],opt.x)
        # Verify for every template the two optimizers against the full integer matrix.
        p=[rat(-v*denom) for v in opt.ineqlin.marginals]
        if sum(p)!=1 or max(p,key=lambda z:z.denominator).denominator>100000:
            active_w=np.arange(main.shape[1])<nweights
            mat=np.column_stack([main.T,-denom*active_w.astype(int)])
            mat=np.vstack([mat,np.r_[np.ones(self.m),0]])
            *p,upper=recover_vertex(mat,np.r_[np.zeros(main.shape[1]),1],np.r_[-opt.ineqlin.marginals*denom,opt.x[-1]])
            assert upper==c
        assert sum(x[:nweights])==sum(p)==1 and min(x+p)>=0
        for row in main:
            assert sum(int(row[i])*x[i] for i in np.flatnonzero(row))>=denom*c
        for i,col in enumerate(main.T):
            assert sum(int(col[k])*p[k] for k in np.flatnonzero(col)) <= (denom*c if i<nweights else 0)
        return c,x,p

    def test(self):
        ans={}
        for kind in ('full','unit','element','cone','routed'):
            c,x,p=self.solve(kind)
            ans[kind]=c
            if kind=='full':
                cert=dict(rows=self.rows,w=[str(v) for v in x[:self.n]],law=[str(v) for v in p],
                          edges=[[self.rows[i],self.rows[j],str(v)] for (i,j),v in zip(self.edges,x[self.n:]) if v])
                cert['order']=sorted(range(self.n),key=lambda i:(-self.deg[i],i))
        # For each degree threshold, take a uniform coordinate weight above it.
        candidates=[]
        for d in set(self.deg):
            if d>0: candidates.append((self.solve('fixed',(self.deg>=d).astype(int))[0],int(d)))
        ans['prefix'],cert['prefix_degree']=max(candidates,default=(F(0),0))
        ans['uniform']=F(max(self.deg),self.m)
        return ans,cert

def tau(rows,n):
    if max(rows)==0:return 0
    return min(a.bit_count() for a in range(1<<n) if all(a&b for b in rows if b))

def main():
    allcases=[(n,k,r) for n in (1,2,3,4) for k,r in small(n)]
    assert [sum(n==a for n,_,_ in allcases) for a in (3,4)]==[121,4959]
    allcases += [(max(r).bit_length(),k,r) for k,r in fixtures()]
    named={}
    with open('flow_census.csv','w',newline='') as f,gzip.open('flow_optima.jsonl.gz','wt') as archive:
        out=csv.writer(f)
        out.writerow('n id rows tau full unit element cone routed prefix uniform'.split())
        for n,label,rows in allcases:
            g=Geometry(rows,n); ans,cert=g.test()
            out.writerow([n,label,len(rows),tau(rows,n),*ans.values()])
            record=dict(n=n,id=label,c=str(ans['full']),**cert)
            archive.write(json.dumps(record)+'\n')
            if not label.isdigit(): named[label]=record
            if not label.isdigit(): print(n,label,len(rows),tau(rows,n),{k:str(v) for k,v in ans.items()},flush=True)
        print('Verified all',len(allcases),'cases',flush=True)
    (HERE/'named_optima.json').write_text(json.dumps(named,indent=2)+'\n')
if __name__=='__main__': main()
