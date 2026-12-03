import sys, numpy as np
from scipy.sparse import lil_matrix
from scipy.sparse.linalg import eigs
def T(a,z):
    L=2*a; N=1<<L; M=lil_matrix((N,N))
    for s in range(N):
        for b in (0,1):
            g=lambda i: ((s>>i)&1) if i<L else b
            x=a; wx=g(x)
            ok = (wx==0) or (g(x+1) and g(x+a)) or (g(x-1) and g(x-1+a)) or (g(x-a) and g(x-a+1))
            if ok: M[s,(s>>1)|(b<<(L-1))]+= z if wx else 1
    return M.tocsr()
def lam(a,z): return abs(eigs(T(a,z),k=1,which='LM',tol=1e-13)[0][0])
for a in map(int,sys.argv[1:]):
    h=1e-5; l1=lam(a,1.0); print(a, l1, (lam(a,1+h)-lam(a,1-h))/(2*h)/l1, flush=True)
