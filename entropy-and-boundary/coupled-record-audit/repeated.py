"""Asymptotic entropy bounds for monotone tilts on repeated, fixed panels.
The marked family, deletion and channels are enumerated in tilt.py.
"""
from math import log, exp, fsum
from contextlib import redirect_stdout
import io
with redirect_stdout(io.StringIO()):
    import tilt
def audit(F,p,outputs,held):
    v=lambda x:x&63
    pv=tilt.project(p,v)
    get=lambda q,x:q.get(x,0.)
    def obs(q,f):return fsum(z*f(x) for x,z in q.items() if z)
    def h(z):return tilt.h(z)
    def present(q):return obs(q,lambda x:x>>6)
    def entropy(q):
        qv=tilt.project(q,v)
        ans=[0.,0.,0.]
        for x,m in qv.items():
            if not m or x not in F or (x|64) not in F:continue
            y=get(q,x|64)/m
            for i,val in enumerate((h(y),h(max(y,.5)),log(2))):ans[i]+=m*val
        return ans
    e=entropy(p)[0]
    upper=[-held]*3
    print('K',held,'e',e)
    for name,(w,q) in zip(('base','common','U2','U3'),outputs):
        r=entropy(q)
        print(name,'weight',w,'deleted presence',present(q),'H, monotone floor, CE0',*r)
        upper=[s+w*(e-x) for s,x in zip(upper,r)]
    print('absolute upper (free conditional, monotone), baseline',*upper)
    assert upper[1]<0 and upper[2]<=upper[1]+1e-10
    # R in the repeated-law limit for one shared increasing hinge.
    # search over small magnitudes and all interactions with one visible bit
    best=(0.,0.,0.,0)
    for i in range(7):
        for a in range(0,25):
            for c in ([0] if i==6 else range(0,25)):
                def f(x):return (a+c*((x>>i)&1))*(x>>6)/8.
                M=obs(p,lambda x:exp(f(x)))
                G=tilt.project({x:exp(f(x))*z for x,z in p.items()},v)
                g=lambda x:log(G[v(x)]/pv[v(x)])
                A=[(w,obs(q,f),obs(q,g)) for w,q in outputs]
                candidates=[log(M)+.0001]+[x for _,y,z in A for x in (y,z) if x>log(M)+.0001]
                for b in candidates:
                    r=sum(w*(max(0,y-b)-max(0,z-b)) for w,y,z in A)
                    if r>best[0]:best=(r,a/8,c/8,i,b)
    print('best R,a,c,i,threshold',best,'net',upper[2]+best[0])
    assert upper[2]+best[0]<=upper[1]+1e-9
if __name__=='__main__':
    for k in [4,10,11]:
        print('k',k)
        tilt.run(k,0,inspect=audit)
