"""Independent exact counts, finite bounds, and checks on actual set families."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, lcm
import numpy as np

from bounds import bounds, counts
from search import closure, quotient, matrices, run


def layer_counts(kind,t,k,s):
    # Fix the first data coordinate and first marker. Sum over support sizes.
    total = t*s
    data = t*s
    tag = t*s-1
    singleton_for_one_label = None
    for r in range(1,t+1):
        variables = (t-r)*k if kind=='B' else (k if r==1 else 0)
        choices = 2**variables
        total += comb(t,r)*choices
        for has_j in (False,True):
            num = comb(t-1,r-int(has_j)) if r-int(has_j)<=t-1 else 0
            if has_j:
                tag += num*choices
            forced = has_j if kind=='B' else (r>1 or not has_j)
            data += num*(choices if forced else choices//2)
        if r==1:
            singleton_for_one_label = choices
    return total,singleton_for_one_label,data,tag


def binomial_bound(trials, prob, high, tags):
    # Round success probability DOWN, then sum the decreasing function of Z.
    # Every positive summand is independently rounded UP to a multiple of 10^-12.
    den = 2**19
    a = (prob.numerator*den)//prob.denominator
    norm = den**trials
    acc = 0
    for z in range(trials+1):
        num = comb(trials,z)*a**z*(den-a)**(trials-z)*high
        div = norm*(high+tags*z)
        acc += (num*10**12+div-1)//div
    return Q(acc,10**12)


def finite():
    cases = [('A',12,20,16384,80,Q(1,4)),('B',6,9,256,26,Q(17,50)),
             ('B',12,8,1024,80,Q(1,4)),('B',64,12,8192,512,Q(1,4))]
    for kind,t,k,s,n,c in cases:
        nums = layer_counts(kind,t,k,s)
        assert nums == counts(kind,t,k,s)
        m,a,d,w = nums
        alpha,pd,pw = Q(a,m),Q(d,m),Q(w,m)
        if kind=='A':
            hit = (t-1)*alpha
            plus = binomial_bound(n,alpha,n*t*k,s)
            minus = max(binomial_bound(r,hit,r*k,s) for r in range(1,n+1))
            data_bound = pd-(1-c)*hit+(1-c)*max(plus,minus)
        else:
            plus = binomial_bound(n-1,alpha,n*k,s)
            minus = Q(k,s+k)
            data_bound = pd-(1-c)*alpha*(1-max(plus,minus))
        exact_upper = max(data_bound,pw/c)
        assert exact_upper <= bounds(kind,t,k,s,n,c)[-1] < Q(1,2)
        print('independent binomial sum',kind,(t,k,s,n),'upper ceil / 10^9',
              -((-10**9*exact_upper.numerator)//exact_upper.denominator))


def family(kind,t,k,s):
    high = (1<<(t*k))-1
    top = (1<<(t*(k+s)))-1
    gen = [top^(1<<i) for i in range(t*k,t*(s+k))]
    for j in range(t):
        group = ((1<<k)-1)<<(j*k)
        fixed = high^group if kind=='A' else group
        base = fixed | (((1<<s)-1)<<(t*k+j*s))
        gen.append(base)
        gen.extend(base|(1<<i) for i in range(t*k) if not (fixed>>i&1))
    rows=set(gen)
    while True:
        extra={a|b for a in rows for b in rows}-rows
        if not extra: break
        rows.update(extra)
    return sorted(rows)


def blocks(x,rows,n):
    groups={}
    under=[z for z in rows if (z&x)==z]
    for i in range(n):
        if x>>i&1:
            key=tuple((z>>i)&1 for z in under)
            groups[key]=groups.get(key,0) | (1<<i)
    return list(groups.values())


def full_cube(rows,n):
    """Integer rebuild using full membership columns and all possible cuts."""
    cols=[sum(1<<j for j,z in enumerate(rows) if z>>i&1) for i in range(n)]
    src=Counter()
    for x in rows:
        lower=sum(1<<j for j,z in enumerate(rows) if z&x==z)
        part={}
        for i,col in enumerate(cols):
            if x>>i&1:
                key=col&lower
                part[key]=part.get(key,0)|(1<<i)
        src.update(part.values())
    return cuts(rows,n,src)


def cuts(rows,n,src):
    scale=lcm(*range(1,n+1))
    # Group the resulting blocks over all probes, then add their outer products.
    signatures={}
    for b,weight in src.items():
        for yidx,y in enumerate(rows):
            for part in (b&y,b&~y):
                if part:
                    if part not in signatures:
                        signatures[part]=np.zeros(len(rows),dtype=np.int64)
                    signatures[part][yidx]+=weight
    out=np.zeros((len(rows),n,n),dtype=np.int64)
    for b,weights in signatures.items():
        v=np.array([(b>>i)&1 for i in range(n)],dtype=np.int64)
        out+=weights[:,None,None]*(scale//b.bit_count())*np.outer(v,v)
    return out/(scale*len(rows))


def products_test():
    for mode in 'AB':
        t,k,s=3,1,2
        q=t*(k+s)
        f=family(mode,t,k,s)
        m,a,d,w=layer_counts(mode,t,k,s)
        assert (len(f),sum(x&1 for x in f),sum(x>>(t*k)&1 for x in f))==(m,d,w)
        assert len(quotient(f,q)[1])==q
        hi=(1<<(t*k))-1
        filt={}
        for x in f:
            lower=[z for z in f if z&x==z]
            core=x
            for z in lower: core &=z
            remaining=[z for z in blocks(x,f,q) if z!=core]
            filt[x]=(core,remaining)
            if mode=='B':
                assert not core or (
                    (core&hi).bit_count()==k and (core&~hi).bit_count()==s)
        for g in range(t):
            tag=((1<<s)-1)<<(t*k+g*s)
            branch=[x for x in f if x&~hi==tag]
            assert len(branch)==a
            forced=((1<<k)-1)<<(g*k)
            if mode=='A': forced=hi^forced
            assert all(filt[x][0]==forced|tag for x in branch)
        hist=Counter()
        pair_rows=[]
        for x,z in product(f,repeat=2):
            u,b=filt[x]
            v,e=filt[z]
            pair_rows.append(x|(z<<q))
            hist.update(b)
            hist.update(c<<q for c in e)
            if u|v:hist[u|(v<<q)]+=1
        factorized=cuts(pair_rows,2*q,hist)
        direct=full_cube(pair_rows,2*q)
        assert np.array_equal(factorized,direct)
        # Both bounds on high fractions are also checked on every X,Y of F^2.
        tags=[((1<<s)-1)<<(t*k+j*s) for j in range(t)]
        for y,z in product(f,repeat=2):
            probes=(y,z)
            anchors=[next(tag for tag in tags if tag&probe==tag) for probe in probes]
            for x,v in product(f,repeat=2):
                data=tag_count=0
                matched=0
                neg_data=neg_tags=0
                for row,probe,anchor in zip((x,v),probes,anchors):
                    core=filt[row][0]
                    data+=(core&probe&hi).bit_count()
                    tag_count+=(core&probe&~hi).bit_count()
                    matched+=int(row&~hi==anchor)
                    neg_data+=(core&~probe&hi).bit_count()
                    neg_tags+=(core&~probe&~hi).bit_count()
                cap=2*(t*k if mode=='A' else k)
                assert data<=cap and tag_count>=matched*s
                if mode=='B':
                    assert neg_data*s<=neg_tags*k
                else:
                    active=[j for j in range(2) if hi&~probes[j]]
                    matched=sum(int(((x,v)[j]&~hi) in tags and
                                     ((x,v)[j]&~hi)&probes[j]==0) for j in active)
                    assert neg_data<=len(active)*k and neg_tags>=matched*s
        print('actual product',mode,'rows',len(pair_rows),'q',2*q,
              'all probes agree; optimized eigenvalue',np.linalg.eigvalsh(direct)[:,-1].max())


def two_rows():
    families=coordinates=0
    for mask in range(1,1<<16):
        f=[j for j in range(16) if mask>>j&1]
        if any(not (mask>>(x|y)&1) for x,y in combinations(f,2)):continue
        f, reps=quotient(f,4)
        n=len(reps)
        if not n:continue
        cols=[{j for j,x in enumerate(f) if x>>i&1} for i in range(n)]
        all_edges=set()
        birth_edges=set()
        for x in f:
            for part in blocks(x,f,n):
                all_edges.update(combinations([i for i in range(n) if part>>i&1],2))
            previous=0
            for z in f:
                if z!=x and z&x==z:
                    previous |= z
            birth_edges.update(combinations([i for i in range(n) if (x&~previous)>>i&1],2))
        assert all_edges==birth_edges
        primitive=0
        for i,col in enumerate(cols):
            others=set().union(*(v for v in cols if v<col))
            if col==others:continue
            # Choose witnesses directly from all possible signed differences.
            options=[(x,y) for x in f for y in f if x&~y==1<<i]
            if options:
                x,y=options[0]
            else:
                assert len(col)==len(f) and (1<<i) in f
                x=y=1<<i
            cell=0
            for j in range(n):
                if ((x>>j)&1,(y>>j)&1)==((x>>i)&1,(y>>i)&1):
                    cell |= 1<<j
            assert cell==1<<i
            primitive |= 1<<i
            coordinates+=1
        assert len({x&primitive for x in f})==len(f)
        families+=1
    print('two-probe witnesses',families,'labelled families with nonempty ground;',coordinates,'coordinates; birth graph equals local mixing graph throughout')


def controls():
    f=closure([0,1,2,4,8])
    assert np.allclose(matrices(f,f,4),np.eye(4)/2)
    original=family('B',3,1,2)
    dup=[x|((x&1)<<9) for x in original]
    assert quotient(dup,10)[0]==original
    r=3
    top=(1<<(r+1))-1
    f=[0,top]+[top^(1<<j) for j in range(1,r+1)]
    # Only h has maximum frequency, so equality requires preserving e_h.
    for count in range(1,r+1):
        max_diag=Q(0)
        for ys in product(f,repeat=count):
            total=Q(0)
            for x in f:
                if not x&1:continue
                b=next(b for b in blocks(x,f,r+1) if b&1)
                for y in ys:b &= (y if y&1 else ~y)
                total+=Q(1,b.bit_count())
            max_diag=max(max_diag,total/len(f))
        print('maximal h diagonal',count,max_diag)
        assert (max_diag==Q(r+1,r+2))==(count==r)
    print('Boolean / twins / strict gap even for two probes: OK')


if __name__=='__main__':
    controls()
    finite()
    products_test()
    two_rows()
    print("Cross-checking all scored proposals against the full-column integer matrix.")
    run(check=full_cube)
