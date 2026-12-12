"""Finite sign LP for the two source certificates with an optional row charge."""
import argparse
from pathlib import Path
import sys

SOURCE = Path(__file__).resolve().parent.parent / "yz_squeeze_hybrid"
sys.path.insert(0, str(SOURCE))
from shared import np, h, LN2
from record_game import ideal_pool
from scipy.optimize import brentq, linprog, minimize_scalar


class Game:
    def __init__(self, p, unit, grid):
        self.p = p
        self.m = m = 1 - p
        self.unit = unit
        self.a = a = np.r_[2.0 ** -np.arange(2, 19), 0.0]
        self.g = 2 * m - 1
        self.da = self.g - 2 * m * a
        qmax = brentq(lambda q: m * h(q) / q - .295, m, .99)
        self.q = q = np.linspace(m, min(.858, qmax) - 1e-7, grid)
        b = self.b = m / q
        v = b * b
        t = 2 * m * q / (m + q)
        e = b * h(q)
        u = v * h(q*q)
        self.base = u - e
        self.F = np.stack([ideal_pool(m, x, a) for x in q])
        self.F[:, 0] += (1-v)*((1-t/4)*h((.5-t/4)/(1-t/4)) - 3*t/4*h(1/3) - (1-t)*LN2)
        self.H = h(m*m + 2*a*m*(1-m)) - h(m)
        self.d0 = h(m*m) - h(m)
        self.cm = m*(1-q)*np.log(q/(1-q))
        orient = -2*e + 2*m*(1-m)*LN2 + u + v*(1-q*q)*h(2*q/(1+q)) + (1-v)*h(t)
        self.late = self.F - orient[:, None]*(1-h(a)/LN2)
        self.copied = (b*self.cm)[:, None]*(1-2*a)

    def solve(self, theta, charge, details=False, certificate=False):
        m, r, g, da = self.m, 1-theta, self.g, self.da
        # Stable secant, including the one-sided scaled hybrid limit at theta=1.
        y = m*m
        if r < 1e-6:
            jr = h(m)-h(y) - (m-y)*np.log((1-m)/m) - r*(m-y)**2/(2*m*(1-m))
        else:
            jr = (h(m-r*(m-y))-h(m))/r + h(m)-h(y)
        base = np.r_[self.d0, self.base, theta*self.d0+r*self.base]
        common = np.r_[self.d0+jr, self.cm, jr+self.base]
        ordinary = np.vstack([self.H, self.F, theta*self.H+r*self.F])
        cols = [ordinary + (r*common)[:, None]*da]
        coeff = [da/g]
        if self.unit:
            hybrid = np.vstack([np.zeros_like(da), self.copied, self.late])
            cols += [hybrid + common[:, None]*da]
            coeff = [r*da, da]
        cols.append((base+g*r*common)[:, None])
        A = np.column_stack(cols)
        coeff = np.r_[np.concatenate(coeff), r*g if self.unit else 1.]
        n = len(A)
        if charge == "sparse":
            # Four-symbol rails, nonzero-syndrome tags, and the live-tuple bank.
            sparse = np.maximum(.25, 1-self.b+self.b/16)
            phi = np.r_[0., sparse, sparse]
        else:
            phi = np.r_[0., np.full(n-1, float(charge))]
        # z is a sign certificate, including the B ray as a column.
        aub = np.vstack([np.c_[A.T, coeff, -np.ones(len(coeff))], np.r_[phi, 0., 0.]])
        lp = linprog(np.r_[np.zeros(n+1), 1.], A_ub=aub,
                     b_ub=np.r_[np.zeros(len(coeff)), self.p],
                     A_eq=[np.r_[np.ones(n), 0., 0.]], b_eq=[1.],
                     bounds=[(0,None)]*(n+1)+[(None,None)], method='highs',
                     options={'dual_feasibility_tolerance':1e-10,'primal_feasibility_tolerance':1e-10})
        assert lp.success, lp.message
        if certificate:
            return lp.x[:n], lp.x[n], -lp.ineqlin.marginals
        if not details:
            return lp.fun
        mu = lp.x[:n]
        upper = np.max(mu@A + lp.x[n]*coeff)
        assert abs(upper-lp.fun)<2e-8 and abs(mu.sum()-1)<1e-9 and mu@phi<=self.p+1e-9
        # Opposite LP bound from HiGHS column prices, including the budget price.
        prices = -lp.ineqlin.marginals
        x, beta = prices[:-1], prices[-1]
        assert min(prices)>=-1e-9 and abs(x.sum()-1)<1e-8 and coeff@x>=-1e-8
        lower = np.min(A@x + beta*phi) - beta*self.p
        assert abs(upper-lower)<2e-8
        labels = ['hom']+[f'{tag}@{q:.9f}' for tag in ('copied','unexposed') for q in self.q]
        return dict(upper=float(upper),lower=float(lower),spent=float(mu@phi),
                    multiplier=float(lp.x[n]),budget_price=float(beta),
                    active=[(labels[i], round(float(mu[i]),10)) for i in np.flatnonzero(mu>1e-8)])

    def best(self, charge):
        ts = np.linspace(0,1,25)
        vs = [self.solve(t,charge) for t in ts]
        cand = list(zip(vs,ts))
        for i in range(1,len(ts)-1):
            if vs[i]>=max(vs[i-1],vs[i+1]) and vs[i]>min(vs[i-1],vs[i+1])+1e-12:
                opt = minimize_scalar(lambda t:-self.solve(t,charge),
                                      bounds=(ts[i-1],ts[i+1]),method='bounded',
                                      options={'xatol':1e-11})
                cand.append((-opt.fun,opt.x))
        return max(cand)


def main():
    pa = argparse.ArgumentParser()
    pa.add_argument('--grid',type=int,default=71)
    pa.add_argument('--charges', nargs='+', default=['0', 'sparse', '.5', '1'])
    args=pa.parse_args()
    for unit in (False,True):
        for charge in args.charges:
            def value(p):
                return Game(p,unit,args.grid).best(charge)[0]
            lo,hi=.3889,.415
            if value(lo)*value(hi)>0:
                print('no sign bracket',unit,charge,value(lo),value(hi),flush=True)
                continue
            root=brentq(value,lo,hi,xtol=5e-13)
            print('game',('unit' if unit else 'ordinary'),'charge',charge,'grid',args.grid,
                  'crossing',f'{root:.12f}',flush=True)
            for p in [root-1e-7,root,root+1e-7,.3892,.391,.4]:
                game=Game(p,unit,args.grid)
                z,t=game.best(charge)
                print(f' p={p:.12f} theta={t:.9f} sign={z:+.10g}',game.solve(t,charge,True),flush=True)

if __name__ == '__main__':
    main()
