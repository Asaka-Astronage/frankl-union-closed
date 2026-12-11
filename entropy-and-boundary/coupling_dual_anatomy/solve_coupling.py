"""Certified finite self-couplings. CLI input JSON: {"words":[0,1,3],"p":[0.64,0.09,0.27]}."""
import argparse
import json
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import accumulate
from pathlib import Path

import numpy as np
from scipy.optimize import linprog, nnls
from scipy.sparse import coo_matrix, csr_matrix, eye, hstack, vstack
from scipy.special import entr, logsumexp

OPTIONS = dict(dual_feasibility_tolerance=1e-10, primal_feasibility_tolerance=1e-10)


def normalized(weights):
    w = [F(str(v)) for v in weights]
    if min(w) <= 0:
        raise ValueError("supply exactly the positive support")
    total = sum(w)
    return [x / total for x in w]


def repair(raw, exact, forbidden):
    """Exact rational symmetric matrix. Fill deficits along diagonal or by a half-circle shift."""
    n = len(exact)
    matrix = [[F(str(max(0., x))) for x in row] for row in raw]
    rows = list(map(sum, matrix))
    scale = min([F(1)] + [x/y for x,y in zip(exact, rows) if y])
    if forbidden and max(exact) == F(1,2):
        i = exact.index(max(exact))
        return [[(exact[b] if a == i else exact[a]) if (a == i) != (b == i) else F(0)
                 for b in range(n)] for a in range(n)]
    if forbidden:
        # 2(p_i-s*r_i) <= 1-s*sum(r), including narrow feasibility margins.
        for x,y in zip(exact, rows):
            if sum(rows) > 2*y:
                scale = min(scale, (1-2*x)/(sum(rows)-2*y))
    deficits = [x-scale*y for x,y in zip(exact,rows)]
    matrix = [[scale*x for x in row] for row in matrix]
    if not forbidden:
        for i,d in enumerate(deficits):
            matrix[i][i] += d
    elif sum(deficits):
        ends = [F(0), *accumulate(deficits)]
        half = ends[-1]/2
        for i in range(n):
            for j in range(i+1,n):
                x = sum(max(F(0), min(ends[i+1], ends[j+1]+shift)
                            - max(ends[i], ends[j]+shift)) for shift in [-half,half])
                matrix[i][j] += x
                matrix[j][i] += x
    assert list(map(sum,matrix)) == exact
    if forbidden:
        assert all(matrix[i][i] == 0 for i in range(n))
    return matrix


def decimal(x):
    return D(x.numerator)/D(x.denominator)


def certify(matrix, exact, join, active, r, potentials):
    """Evaluate an analytic feasible upper bound with 70-digit decimal arithmetic."""
    with localcontext() as ctx:
        ctx.prec = 70
        n = len(exact)
        q = [F(0)]*n
        for i,row in enumerate(matrix):
            for j,x in enumerate(row):
                q[join[i,j]] += x
        r = normalized(r)
        logs = {k: -decimal(v).ln() for k,v in zip(sorted(set(join[active])), r)}
        u = [D(str(float(v))) for v in potentials]
        fix = max(logs[join[i,j]] - u[i]-u[j] for i,j in zip(*np.where(active)))
        # A conservative absolute guard for Decimal roundoff, checked magnitude regime.
        assert n <= 10000 and max(abs(x) for x in [*logs.values(),*u]) < 10000
        u = [v + fix/2 + D('1e-50') for v in u]
        upper = 2*sum(decimal(x)*y for x,y in zip(exact,u))
        lower = -sum(decimal(x)*decimal(x).ln() for x in q if x)
        gap = upper-lower+D('1e-48')
        assert gap >= 0
        return dict(q=[float(x) for x in q], psi=[float(-decimal(x).ln()) if x else None for x in q],
                    reference_r={str(k):str(v) for k,v in zip(logs,r)},
                    H_primal_decimal=str(lower), H_dual_decimal=str(upper),
                    dual_reference={str(k):str(logs[k]) for k in logs}, alpha=[str(v) for v in u],
                    beta=[str(v) for v in u], H=float(lower), gap_upper=str(gap))


class Transport:
    def __init__(self, words, weights, no_diagonal=False):
        self.words = list(map(int,words))
        self.exact = normalized(weights)
        n = len(words)
        if n != len(self.exact) or len(set(words)) != n or min(words)<0:
            raise ValueError("distinct nonnegative masks and one positive mass per mask required")
        index = {a:i for i,a in enumerate(words)}
        self.join = np.array([[index[a|b] for b in words] for a in words])
        self.p = np.array(list(map(float,self.exact)))
        self.no_diagonal = no_diagonal
        active = np.ones((n,n),bool)
        if no_diagonal:
            if max(self.exact)>F(1,2):
                raise ValueError("zero diagonal infeasible")
            np.fill_diagonal(active,False)
            if max(self.exact)==F(1,2):
                hub = self.exact.index(F(1,2))
                active &= (np.arange(n)[:,None]==hub) | (np.arange(n)==hub)
        self.active = active
        i,j = self.edges = np.where(np.triu(active))
        k = np.arange(len(i))
        self.rows = coo_matrix((np.full(2*len(i),.5),(np.r_[i,j],np.r_[k,k])),shape=(n,len(i))).tocsr()
        self.out, ix = np.unique(self.join[i,j],return_inverse=True)
        self.outputs = coo_matrix((np.ones(len(i)),(ix,k)),shape=(len(self.out),len(i))).tocsr()

    def matrix(self,x):
        a = np.zeros(self.join.shape)
        a[self.edges] = x*.5
        return a+a.T

    def linear(self,cost):
        return linprog(cost,A_eq=self.rows,b_eq=self.p,bounds=(0,None),options=OPTIONS)

    def slope(self):
        cost = np.log(self.p)[self.join[self.edges]]
        lp = self.linear(cost)
        if not lp.success:
            raise RuntimeError(lp.message)
        plan = repair(self.matrix(lp.x),self.exact,self.no_diagonal)
        with localcontext() as ctx:
            ctx.prec = 70
            logs = [decimal(x).ln() for x in self.exact]
            v = [D(str(float(y)))/2 for y in lp.eqlin.marginals]
            violation = max(v[i]+v[j]-logs[self.join[i,j]] for i,j in zip(*self.edges))
            v = [x-violation/2-D('1e-50') for x in v]
            base = sum(decimal(x)*y for x,y in zip(self.exact,logs))
            primal = sum(decimal(x)*logs[self.join[i,j]] for i,row in enumerate(plan) for j,x in enumerate(row) if x)
            dual = 2*sum(decimal(x)*y for x,y in zip(self.exact,v))
            return dict(D_plus=float(base-primal),D_gap_upper=str(primal-dual+D('1e-48')),
                        slope_potential=[str(x) for x in v],
                        slope_P=[[i,j,str(x)] for i,row in enumerate(plan) for j,x in enumerate(row) if x])

    def polish(self,x,r,u):
        """Newton on the affine output face, followed by separate feasibility and pricing LPs."""
        q0=self.outputs@x
        if min(q0)<=0: return None
        active=x>1e-13
        slack=2*(self.rows.T@u)+self.outputs.T@np.log(r)
        for edges in (active, active|(slack<1e-5), active|(slack<1e-4)):
            a=self.rows[:,edges].toarray()
            b=self.outputs[:,edges].toarray()
            ab=a@b.T
            gram=b@b.T-ab.T@np.linalg.pinv(a@a.T,hermitian=True)@ab
            values,basis=np.linalg.eigh(gram)
            basis=basis[:,values>1e-8]
            q=q0.copy()
            for _ in range(12):
                g=basis.T@np.log(q)
                if np.linalg.norm(g)<5e-14: break
                step=basis@np.linalg.solve(basis.T@(basis/q[:,None]),g)
                ratio=max(step/q)
                q-=step/max(1.,2*ratio)
            price=self.linear(self.outputs.T@np.log(q))
            if not price.success: continue
            v=-price.eqlin.marginals/2
            if 2*self.p@v-entr(q).sum()>1e-11: continue
            primal=linprog(np.zeros(len(x)),A_eq=vstack([self.rows,self.outputs]),
                           b_eq=1024*np.r_[self.p,q],options=OPTIONS)
            if primal.success:
                return primal.x/1024,q,v
        return None

    def solve(self,tol=7e-11):
        n=len(self.p)
        m,k = self.outputs.shape
        # First try the absolute ceiling on reachable output words.
        equal=linprog(np.zeros(k), A_eq=vstack([self.rows,self.outputs]),
                      b_eq=np.r_[self.p,np.full(m,1/m)],bounds=(0,None),options=OPTIONS)
        def finish(x,r,u):
            matrix=repair(self.matrix(x),self.exact,self.no_diagonal)
            cert=certify(matrix,self.exact,self.join,self.active,r,u)
            if float(cert['gap_upper'])>tol:
                return None
            cert.update(words=self.words, p=[str(x) for x in self.exact],
                        P=[[i,j,str(x)] for i,row in enumerate(matrix) for j,x in enumerate(row) if x])
            return cert
        if not self.no_diagonal and all(self.exact[i]<=self.exact[self.join[i,j]] for i,j in zip(*np.where(self.active))):
            x=np.where(self.edges[0]==self.edges[1],self.p[self.edges[0]],0.)
            result=finish(x,self.p,-np.log(self.p)/2)
            if result: return result
        if equal.success:
            result=finish(equal.x,np.ones(m),np.full(n,np.log(m)/2))
            if result: return result
        if not self.no_diagonal:
            # Relax to all upward mass transfers. Its Euclidean projection is isotone.
            transfers=[(i,j) for i in range(n) for j in range(n) if i!=j and self.join[i,j]==j]
            if transfers:
                incidence=np.zeros((n,len(transfers)))
                lo,hi=zip(*transfers)
                incidence[lo,range(len(lo))]=-1
                incidence[hi,range(len(hi))]=1
                flow,_=nnls(incidence,-self.p)
                pool=self.p+incidence@flow
                if min(pool)>0:
                    proposal=linprog(np.zeros(k),A_eq=vstack([self.rows,self.outputs]),
                                     b_eq=1024*np.r_[self.p,pool],options=OPTIONS)
                    if proposal.success:
                        result=finish(proposal.x/1024,pool,-np.log(pool)/2)
                        if result: return result
        # Kelley cutting planes for h(z)=-z log z. t+(1+log a)z <= a.
        eq=hstack([self.rows,csr_matrix((n,m))])
        planes=[]
        knots=[]
        def add(a):
            planes.append(hstack([self.outputs.multiply((1+np.log(a))[:,None]),eye(m)]))
            knots.append(a)
        for a in [np.full(m,1/m),np.maximum(self.p[self.out],1e-16)]:
            add(a)
        for _ in range(100):
            res=linprog(np.r_[np.zeros(k),-np.ones(m)], A_eq=eq,b_eq=1024*self.p,
                        A_ub=vstack(planes),b_ub=1024*np.concatenate(knots),
                        bounds=[(0,None)]*k+[(None,None)]*m,options=OPTIONS)
            if not res.success:
                raise RuntimeError(res.message)
            x=res.x[:k]/1024
            mu=-res.ineqlin.marginals.reshape(-1,m)
            s=(mu*(1+np.log(knots))).sum(axis=0)
            norm=logsumexp(s)
            r=np.exp(s-norm)
            u=(-res.eqlin.marginals+norm)/2
            q=self.outputs@x
            if (-entr(np.maximum(q,0)).sum()+2*self.p@u)<tol*2:
                polished=self.polish(x,r,u)
                if polished is not None:
                    result=finish(*polished)
                    if result: return result
                result=finish(x,r,u)
                if result: return result
            add(np.maximum(q,1e-18))
        raise RuntimeError("entropy certificate did not close")

def main():
    cli=argparse.ArgumentParser()
    cli.add_argument("input",type=Path)
    cli.add_argument("--no-diagonal",action="store_true")
    cli.add_argument("--output",type=Path)
    args=cli.parse_args()
    law=json.loads(args.input.read_text(),parse_float=str)
    problem=Transport(law["words"],law["p"],args.no_diagonal)
    result=problem.solve()
    if not args.no_diagonal: result.update(problem.slope())
    out=json.dumps(result,indent=2)
    if args.output: args.output.write_text(out+'\n')
    else: print(out)
if __name__=="__main__":
    main()
