"""Note 14: exact grid, fibre, and physical-chain tests (standard Python)."""
from itertools import product
from math import prod
from random import Random

def require(ok,*info):
    if not ok:
        raise ArithmeticError(info)

def bits(m):
    while m:
        b=m&-m
        yield b.bit_length()-1
        m^=b

def grid(ds):
    return tuple(product(*map(range,ds)))

def join(x,y):
    return tuple(map(max,x,y))

def all_closed(V):
    # Adding i only forces i or larger indices in this lexicographic order.
    rows={x:1<<k for k,x in enumerate(V)}
    table=[[rows[join(x,y)] for y in V] for x in V]
    def extend(F,h):
        yield F
        for i in range(h,len(V)):
            if not (F>>i&1):
                G=F
                for j in bits(F):
                    G|=table[i][j]
                yield from extend(G,i+1)
    yield from extend(1,1)

def tables(ds):
    V=grid(ds)
    rows={x:1<<k for k,x in enumerate(V)}
    axes=[]
    for i,d in enumerate(ds):
        R=grid(ds[:i]+ds[i+1:])
        r={x:1<<k for k,x in enumerate(R)}
        up={x:sum(r[y] for y in R if join(x,y)==y) for x in R}
        simple=[rows[(0,)*i+(j,)+(0,)*(len(ds)-1-i)] for j in range(d)]
        enc=[(x[i],r[x[:i]+x[i+1:]],up[x[:i]+x[i+1:]]) for x in V]
        axes.append((simple,enc))
    return axes

def test_grid(ds):
    V=grid(ds);N=len(V);axes=tables(ds)
    count=qual=sharp=fibres=equations=unrestricted_equal=0
    for F in all_closed(V):
        count+=1
        m=F.bit_count()
        bad=[sum(not (F&b) for b in simple[1:]) for simple,_ in axes]
        eligible=sum(x>1 for x in bad)<=1
        qual+=eligible
        regular=[all(F&b for b in simple[2:]) for simple,_ in axes]
        left=left0=m**N
        right=right0=N**N
        for i,(simple,enc) in enumerate(axes):
            d=ds[i];k=N//d
            p=next((j-1 for j in range(1,d) if not F&simple[j]),d-1)
            layers=[0]*d;covered=[0]*d
            for bit in bits(F):
                j,r,u=enc[bit];layers[j]|=r;covered[j]|=u
            check_axis=all(regular[:i]+regular[i+1:])
            if check_axis:
                C=layers[0];l=m**N;r=C.bit_count()**k;equations+=1
            for j in range(1,d):
                h=covered[j].bit_count()
                u=d-j
                missed=k-h
                left*=pow(u+1,missed*(d-p));right*=pow(u,missed*(d-p))
                left0*=pow(u+1,missed*d);right0*=pow(u,missed*d)
                if check_axis:
                    A=C;B=layers[j];C=A|B
                    a=A.bit_count();b=B.bit_count();c=C.bit_count();e=a+b-c
                    require(c*h<=k*b and 2*a*h<=k*(b+e),ds,F,i,j)
                    l*=pow(u,d*h);r*=pow(u+1,d*h)*pow(c,k);fibres+=1
            if check_axis:
                require(l>=r,ds,F,i)
        if eligible:
            require(left>=right,ds,F)
            sharp+=left==right
        # Outside the proved scope, check only the unstrengthened conjecture.
        require(left0>=right0,ds,F)
        unrestricted_equal+=left0==right0
    print('grid',ds,'all',count,'covered_by_note',qual,'sharp',sharp,
          'all_equal_basic',unrestricted_equal,'fibre_pairs',fibres,
          'axis_inequalities',equations,flush=True)

def sample(ds,n):
    # Physical point masks give actual nested row lists via first entry times.
    # Check stepped changes directly. Other coordinates need not be binary.
    rng=Random(500000+len(ds));V=grid(ds);N=len(V);strict=total=0
    for _ in range(n):
        free=rng.randrange(len(ds))
        masks=set()
        for i,d in enumerate(ds):
            if i!=free:
                miss=rng.randrange(1,d)
                masks.update((0,)*i+(j,)+(0,)*(len(ds)-1-i)
                             for j in range(1,d) if j!=miss)
        for x in rng.sample(V[1:],rng.randrange(1,min(14,len(V)))):
            if sum(t>0 for t in x)>1:masks.add(x)
        masks=sorted(masks)
        rows=[[sum(1<<k for k,x in enumerate(masks) if s>=d-x[i])
                  for s in range(d)] for i,d in enumerate(ds)]
        def value(y):
            a=0
            for z,index in zip(rows,y):a|=z[index]
            return a
        out={y:value(y) for y in V}
        m=len(set(out.values()))
        F={(0,)*len(ds)}
        for z in masks:F|={join(y,z) for y in F}
        require(len(F)==m,ds,masks)
        l=m**N;r=N**N
        for i,d in enumerate(ds):
            p=next((j-1 for j in range(1,d) if (0,)*i+(j,)+(0,)*(len(ds)-1-i) not in F),d-1)
            miss=[0]*d
            for y,v in out.items():
                t=y[i]
                if t and v==out[y[:i]+(t-1,)+y[i+1:]]:miss[t]+=1
            for t in range(1,d):
                h=miss[t]*(d-p)
                l*=pow(t+1,h);r*=pow(t,h)
        require(l>=r,ds,masks)
        strict+=l>r;total+=1
    print('physical lists',ds,'trials',total,'strict',strict,flush=True)

def obstruction(k):
    # k equal pairs at levels 0/1 plus one all-2 row, dimension 2k.
    a=2**(k-1);b=2*a;m=b+1;D=3**(2*k)
    # S_i<0 iff m^D*2^(2D/3) < (a*b*m)^(D/3)*3^(2D/3)*2^3.
    require(m**D*2**(2*D//3)<(a*b*m)**(D//3)*3**(2*D//3)*2**3)
    require(m**D*2**(2*k*(2*D//3))>3**(2*k*(2*D//3))*2**(6*k))
    print('full-projection obstruction axes',2*k,'rows',m,
          'negative slack on every axis, positive total slack')

if __name__=='__main__':
    for ds in [(3,3,2),(4,3,2),(3,3,3)]:test_grid(ds)
    for ds,n in [((4,4,3,3),700),((5,4,3,3,2),300),((6,5,4,3,3),150)]:
        sample(ds,n)
    obstruction(5)
    print('PASS')
