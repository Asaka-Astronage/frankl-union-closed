"""Homogeneous LPs and product-fit deletion thresholds (nats)."""
import os
for name in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS"):
    os.environ[name] = "1"
from math import log
import warnings
from scipy.optimize import brentq, linprog as scipy_linprog, OptimizeWarning
import numpy as np
from scipy.special import xlogy, xlog1py

LN2 = log(2)


def linprog(*args, **kwargs):
    """Pass the one-thread option through SciPy to HiGHS."""
    with warnings.catch_warnings():
        warnings.filterwarnings("ignore", message="Unrecognized options detected.*", category=OptimizeWarning)
        return scipy_linprog(*args, **kwargs, options={"threads": 1})


def h(x):
    x = np.clip(x, 0, 1)
    return -xlogy(x, x) - xlog1py(1-x, -x)


def constants(p, js):
    s = 1-p
    gamma = 1-2*p
    a = np.exp2(-np.asarray(js, dtype=float))
    nu = (2*s/gamma)*a-1
    return s, gamma, a, nu, h(a)/LN2


def opt(p, js, policy="B", k=2, fixed=False):
    s, g, a, nu, A = constants(p, js)
    d0 = h(s*s)-h(s)
    theta = (0.5-s**k)/(s-s**k)
    if fixed:
        theta -= .014
    gain = h(theta*s+(1-theta)*s**k)-h(s)
    ret = h(s*s+2*a*s*p)-h(s)
    coeff = np.r_[ret+nu*d0, d0+g*gain]
    if fixed:
        return coeff @ [.03,.97,9.55]
    floor = np.zeros_like(a)
    if policy == "orientation":
        floor = A
    if policy == "charge":
        floor = (np.array(js)-1)*(1+2*a)
    result = linprog(-coeff, A_ub=[np.r_[floor-nu,-1]],
                     b_ub=[0], A_eq=[np.r_[np.ones(len(a)),0]], b_eq=[1],
                     bounds=(0,None), method="highs")
    if result.status == 3:
        return np.inf, None
    assert result.success, result.message
    return -result.fun, result.x


def run():
    fixed = brentq(lambda p: opt(p,[2,3],fixed=True),.388,.40)
    print("fixed root",fixed)
    for pol in ("B","orientation","charge"):
        for js in ([2,3], list(range(2,21))):
            root = brentq(lambda p: opt(p,js,pol)[0],.388,.43)
            _, x = opt(root,js,pol)
            s,g,a,nu,A = constants(root,js)
            print(pol,js[-1],root,"weights", [(j,w) for j,w in zip(js,x) if w>1e-9],
                  "T, theta, nu, sigma, B", x[-1], (.5-s*s)/(s*(1-s)),
                  nu@x[:-1], a@x[:-1]*(1-g)/g, x[-1]+nu@x[:-1])
    for j in range(2,11):
        root = brentq(lambda p: opt(p,[j],"charge")[0],.387,.411)
        print("single B.2 charge",j,root)
    for p in (.3888,.391,.392,.395,.39739318588045,.400,.413):
        print("p",p, "C0 fixed/B/A/charge", opt(p,[2,3],fixed=True),
              *[opt(p,list(range(2,21)),pol)[0] for pol in ("B","orientation","charge")])
        s=1-p
        for e in (.295,.350):
            q=brentq(lambda q: s*h(q)/q-e,s,1)
            ratio=s*h(q*q)/(q*h(q))
            print("  e, q, min u/e at m=s", e,q,ratio)
    for e in (.295,.350):
        def diff(p):
            s=1-p
            q=brentq(lambda x:s*h(x)/x-e,s,1)
            return s*h(q*q)/(q*h(q))-1
        print("deletion fit u/e=1",e,brentq(diff,.388,.401))


if __name__=="__main__":
    run()
