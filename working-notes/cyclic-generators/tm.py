# {0,1,a} の平行移動で生成される Z/n 上の和閉族（∅込み）: 点0の頻度の n→∞ の極限を転送行列で
import sys, numpy as np, itertools
def T(a,z):
    L=2*a; N=1<<L; M=np.zeros((N,N))
    for s in range(N):
        for b in (0,1):
            w=[(s>>i)&1 for i in range(L)]+[b]   # positions x-a .. x+a, x at index a
            x=a; ok = (w[x]==0) or (w[x] and w[x+1] and w[x+a]) or (w[x-1] and w[x] and w[x-1+a]) or (w[x-a] and w[x-a+1] and w[x])
            if ok:
                t=(s>>1)|(b<<(L-1)); M[s,t]+= z if w[x] else 1
    return M
def lam(a,z):
    return max(abs(np.linalg.eigvals(T(a,z))))
def exact_cycle(n,a):
    tot=0; c0=0
    for A in range(1<<n):
        ok=True
        for x in range(n):
            if A>>x&1:
                if not any(all(A>>((i+d)%n)&1 for d in (0,1,a)) for i in (x,x-1,x-a)): ok=False;break
        if ok: tot+=1; c0+=A&1
    return c0/tot, tot
a=int(sys.argv[1]); h=1e-6
l1=lam(a,1.0); rho=(lam(a,1+h)-lam(a,1-h))/(2*h)/l1
print('a',a,'lambda',l1,'density',rho)
if a<=4:
    for n in range(2*a+1, 2*a+12): print(' n',n,exact_cycle(n,a))
