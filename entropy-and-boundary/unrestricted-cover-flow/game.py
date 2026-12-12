"""All accepted game bounds use integers or fractions. HiGHS only guesses bases."""
from fractions import Fraction as Q
from math import gcd,lcm
from collections import deque
from itertools import combinations
from functools import reduce
from operator import or_
import numpy as np
from scipy.optimize import linprog

def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x-=b

def close(gen):
    F={0}
    for a in gen:
        F|={a|x for x in F}
    return sorted(F)

def integral(w):
    d=lcm(*(x.denominator for x in w))
    a=[int(x*d) for x in w]
    return primitive(a)

def primitive(a):
    z=gcd(*a)
    return [x//z for x in a]

def normal(a):
    z=sum(a)
    return tuple(Q(x,z) for x in a)

def cut(B,E):
    """Maximize sum B in a closed set containing the last vertex. Return its indices."""
    m=len(B)
    S=m
    T=m+1
    adj=[[] for _ in range(m+2)]
    to=[];cap=[]
    def arc(i,j,c):
        adj[i].append(len(cap));adj[j].append(len(cap)+1)
        to.extend((j,i));cap.extend((c,0))
    inf=1+sum(map(abs,B))
    arc(S,m-1,inf)
    for i,x in enumerate(B):
        if x>0:arc(S,i,x)
        if x<0:arc(i,T,-x)
    for i,j in E:arc(i,j,inf)
    def push(i,x):
        if i==T:return x
        while it[i]<len(adj[i]):
            e=adj[i][it[i]]
            j=to[e]
            if cap[e] and lev[j]==lev[i]+1:
                d=push(j,min(x,cap[e]))
                if d:
                    cap[e]-=d;cap[e^1]+=d
                    return d
            it[i]+=1
        return 0
    while True:
        q=deque([S]);lev=[-1]*(m+2);lev[S]=0
        while q:
            i=q.popleft()
            for e in adj[i]:
                j=to[e]
                if cap[e] and lev[j]<0:
                    lev[j]=lev[i]+1;q.append(j)
        if lev[T]<0:
            return tuple(i for i in range(m) if lev[i]>=0)
        it=[0]*(m+2)
        while push(S,inf):pass

def linear(A,b):
    B=[list(map(Q,row))+[Q(v)] for row,v in zip(A,b)]
    n=len(A[0]); k=0
    for j in range(n):
        t=next((i for i in range(k,len(B)) if B[i][j]),None)
        if t is None:raise ArithmeticError('incomplete LP basis')
        B[t],B[k]=B[k],B[t]
        B[k]=[x/B[k][j] for x in B[k]]
        for i,row in enumerate(B):
            if i!=k and row[j]:
                B[i]=[x-row[j]*y for x,y in zip(row,B[k])]
        k+=1
    return [row[-1] for row in B[:n]]

def master(C):
    """Columns correspond to coordinates, constraints to uniform filter laws."""
    n=len(C[0])
    if len(C)==1:
        v=max(C[0])
        return v,normal([int(x==v) for x in C[0]]),[Q(1)]
    a=np.asarray(C,dtype=float)
    for pre in (True,False):
        sol=linprog([0]*n+[-1],A_ub=np.column_stack((-a,np.ones(len(C)))),
                    b_ub=np.zeros(len(C)),A_eq=[[1]*n+[0]],b_eq=[1],
                    method='highs-ds',options={'presolve':pre,'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
        if not sol.success:continue
        y=-sol.ineqlin.marginals
        for tol in (1e-8,1e-10,1e-6):
            I=np.flatnonzero(sol.x[:-1]>tol).tolist()
            J=np.flatnonzero(y>tol).tolist()
            L=np.flatnonzero(sol.slack<tol).tolist()
            K=np.flatnonzero(sol.lower.marginals[:-1]<tol).tolist()
            try:
                x=linear([[1]*len(I)+[0]]+[[C[j][i] for i in I]+[-1] for j in L],[1]+[0]*len(L))
                z=linear([[1]*len(J)+[0]]+[[C[j][i] for j in J]+[-1] for i in K],[1]+[0]*len(K))
            except ArithmeticError:continue
            v=x[-1]
            if v!=z[-1] or min(x+z)<0:continue
            w=[Q(0)]*n;lam=[Q(0)]*len(C)
            for i,t in zip(I,x):w[i]=t
            for i,t in zip(J,z):lam[i]=t
            if (sum(w)==sum(lam)==1 and
                all(sum(w[i]*r[i] for i in I)>=v for r in C) and
                all(sum(lam[j]*C[j][i] for j in J)<=v for i in range(n))):
                return v,tuple(w),lam
    raise ArithmeticError('uncertified master',C)

class Game:
    def __init__(self,F,check=True):
        R=self.R=sorted(set(F));m=self.m=len(R)
        self.n=R[-1].bit_length()
        if check:
            S=set(R)
            assert all((x|y) in S for i,x in enumerate(R) for y in R[i+1:])
        self.cols=[tuple(bits(x)) for x in R]
        # Ancestor bitsets for transitive reduction in inclusion order.
        down=[]; E=self.E=[]; atoms=[]; gen=[]; h=[]
        for j,y in enumerate(R):
            D=sum(1<<i for i in range(j) if R[i]&y==R[i])
            down.append(D|1<<j)
            pred=[]
            while D:
                i=D.bit_length()-1;E.append((i,j));pred.append(i);D&=~down[i]
            h.append(0 if not y else 1+max([h[i] for i in pred] or [0]))
            if y and h[-1]==1:atoms.append(j)
            if y and reduce(or_,(R[i] for i in pred),0)!=y:gen.append(j)
        self.h=h[-1];self.atoms=atoms;self.gen=gen
        self.all=tuple(range(m));self.d=self.count(self.all)
        self.cache={}
    def count(self,U):
        d=[0]*self.n
        for i in U:
            for k in self.cols[i]: d[k]+=1
        return d
    def pay(self,U):
        return tuple(Q(x,len(U)) for x in self.count(U))
    def worst(self,w):
        a=tuple(integral(w))
        if a in self.cache:return self.cache[a]
        assert min(a)>=0 and sum(a)>0
        m=self.m
        G=[sum(a[k] for k in C) for C in self.cols]
        v=sum(G);d=m
        for _ in range(m+2):
            U=cut([(v-d*x)*(m+1)-1 for x in G],self.E)
            u=sum(G[i] for i in U);e=len(U)
            assert e and u*d<=v*e
            if u*d==v*e:
                S=set(U)
                assert all(i not in S or j in S for i,j in self.E)
                ans=Q(u,e*sum(a)),U
                self.cache[a]=ans
                return ans
            v,d=u,e
        raise AssertionError('parametric cut did not terminate')
    def solve(self,cols=None):
        I=tuple(range(self.n)) if cols is None else tuple(cols)
        cuts=[self.all];C=[];tr=[]
        while True:
            r=self.pay(cuts[-1])
            C.append([r[i] for i in I])
            v,w,l=master(C)
            W=[Q(0)]*self.n
            for i,x in zip(I,w):W[i]=x
            a,U=self.worst(W)
            tr.append((v,a))
            assert a<=v
            if a==v:
                return v,integral(W),U,[(x,u) for x,u in zip(l,cuts) if x],tr
            assert U not in cuts
            cuts.append(U)
    def candidates(self,steps=8):
        yield 'uniform',[int(x>0) for x in self.d]
        yield 'atom',self.count(self.atoms)
        yield 'join',self.count(self.gen)
        yield 'tilt',[1<<(16*x//self.m) if x else 0 for x in self.d]
        a=[int(x>0) for x in self.d]
        for _ in range(steps):
            _,U=self.worst(a)
            a=primitive([x*(len(U)+t) for x,t in zip(a,self.count(U))])
        yield 'mwu8',a
    def match(self,L):
        """Injection from rows avoiding L to rows containing L along inclusion."""
        R=self.R
        T=[y for y in R if y&L==L];D=[x for x in R if not x&L]
        if len(D)>len(T):return None
        M={}
        def add(x,S):
            for y in T:
                if x&y==x and y not in S:
                    S.add(y)
                    if y not in M or add(M[y],S):
                        M[y]=x
                        return True
            return False
        if all(add(x,set()) for x in reversed(D)):return M
    def witness(self,U):
        setU=set(U)
        incoming={j for i,j in self.E if i in setU}
        return [self.R[i] for i in U if i not in incoming]

def cert(game,sol):
    v,w,U,law,tr=sol
    return dict(V=str(v),w=w,T=game.witness(U),law=[[str(x),game.witness(u)] for x,u in law],
                path=[[str(x),str(y)] for x,y in tr])
