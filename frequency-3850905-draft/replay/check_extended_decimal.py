"""Rebuild the active signed spectral and low-entropy Farkas certificate using standard Python only.

No numerical search code, NumPy, or parent verifier is imported.  The
atanh-series logarithm comes from our earlier independent rank-3 audit.
"""
from bisect import bisect_left
from collections import Counter
from fractions import Fraction as F
from functools import cache
from hashlib import sha256
from itertools import combinations_with_replacement
from math import isqrt
from pathlib import Path
import json
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent/'arithmetic'/'decimal'))
if not __debug__:
    raise RuntimeError('Assertions required')
from replay_dual import D, h

C=10**16  # outward rounding applies to signed multiplier times matrix entry
FEATURE=10**14

@cache
def hb(q):
    v=h(q.numerator,q.denominator)
    return F(v.lo,D),F(v.hi,D)

def feat(q):
    flo=(hb(q)[0]*FEATURE).__floor__()
    return F(isqrt(flo*FEATURE),FEATURE)

def phase_grid(x,amps,pairs):
    banks=[(F('.49657477'),[t*(1-t) for t in x])]
    for a in amps:
        assert F(1,2)<=a<=1
        banks.append((F(1),[min((1-a)*t/a,1-t) for t in x]))
    out=[]
    for vol,amp in banks:
        f=[feat(t*t+vol*b*b) for t,b in zip(x,amp)]
        assert all(b>=0 and vol*b*b<=min(t,1-t)**2 for t,b in zip(x,amp))
        for i,j in pairs:
            t=x[i]*x[j]+vol*amp[i]*amp[j]
            assert 0<=t<=1 and hb(t)[0]>=f[i]*f[j],('scalar-pair',len(out),i,j)
        out.append(f)
    return out

def signed_kernel(x,unit,wire,pairs):
    assert wire.get('channel','sign')=='sign'
    c,v,b=wire['c'],wire['v'],wire['b']
    for row in [c,b,*v]:
        assert len(row)==len(x) and all(type(a)is int for a in row)
    assert all(0<=F(a,unit)<=min(t,1-t) for t,a in zip(x,b))
    out=[]
    for i,j in pairs:
        z=F(c[i]+c[j],unit)-F(sum((u[i]-u[j])**2 for u in v),2*unit**2)
        q=x[i]*x[j]+F(b[i]*b[j],unit**2)
        assert hb(q)[0]>=z,('gram-pair',i,j)
        out.append(z)
    return out

def verify(file, overlay=None, *, medium_component=False):
    raw=file.read_bytes();d=json.loads(raw)
    if overlay is not None:
        extra=overlay.read_bytes()
        replacement=json.loads(extra)
        assert set(replacement)=={'target','leq','eq'}
        d.update(replacement)
        print('row-list sha256',sha256(extra).hexdigest(),flush=True)
    unit=d['unit'];mp=d['scale'];S=d['stages'];B=d['nprefix']
    assert unit in (10**8,2*10**8) and mp==10**11 and type(S) is int and S>=2 and B>0
    compact=d.get('compact',False)
    proto=d.get('protocols',{})
    assert (compact is True and not proto) or (S>=2 and set(proto)==set(map(str,range(1,S))) and all(m in ('gram','pair','triple') for m in proto.values()))
    weights=d.get('highWeights',[1]*S)+[1]
    assert len(weights)==S+1 and all(type(t) is int and t>0 for t in weights)
    assert not compact or weights==[1]*(S+1)
    weighted='clockLengths' in d
    if weighted:
        ticks=d['clockLengths']
        assert compact and len(ticks)==S and 'highWeights' not in d
        assert all(type(t)is int and t>0 for t in ticks)
        weights=[F(t*S,sum(ticks)) for t in ticks]+[1]
    s=1-F(d['target']);z=F(d['peel']);tiny=F(d['tiny'])
    assert F(1,2)<=s<1 and 0<tiny<z<F('.69')
    x=[F(a,unit) for a in d['grid']];N=len(x);yr=[F(i,B) for i in range(B+1)]
    assert x==sorted(set(x)) and x[0]==0 and x[-1]==1
    pairs=list(combinations_with_replacement(range(N),2));P=len(pairs)
    marg=[[] for i in x]
    for k,(i,j) in enumerate(pairs):
        marg[i].append((k,j,F(1) if i==j else F(1,2)))
        if i!=j:marg[j].append((k,i,F(1,2)))
    Hn=[hb(q)[0] for q in x];err=[F(0)]*N
    for i,(a,b) in enumerate(zip(x,x[1:])):
        seg=b-a;bound=2*seg
        if 0<a<b<1:bound=min(bound,seg**2/(8*min(a*(1-a),b*(1-b))))
        err[i]=max(err[i],bound);err[i+1]=max(err[i+1],bound)
    Hup=[hb(q)[1]+e for q,e in zip(x,err)]
    gap=max(b-a for a,b in zip(Hn,Hup))
    assert gap<tiny
    def av(row):return [F(row[i]+row[j],2) for i,j in pairs]
    E,Ep,mean=(av(v) for v in (Hn,Hup,x))
    xy=[x[i]*x[j] for i,j in pairs]
    U=[hb(q)[0] for q in xy]
    phases=phase_grid(x,list(map(F,d['amps'])),pairs)
    print('scalar node pairs',P*len(phases),flush=True)
    W=[[0]*P for b in range(S+1)];gvals=[0]*(S+1);lo=[0]*4
    gamma={(j,b):[[0]*N for i in yr] for j in ([] if compact else range(1,S)) for b in range(j,S)}
    rval={(j,b,t):[0]*(B+1) for j,b in gamma for t in (0,1)}
    m=F('.6171147404');q=2*m-1;rhs=0
    def coeff(a,v):
        if type(a)is int:return C*v*a
        return (C*v*a.numerator)//a.denominator
    def add(dst,src,v):
        for i,a in enumerate(src):dst[i]+=coeff(a,v)
    def constant(dst,a,v):
        z=coeff(a,v)
        for i in range(len(dst)):dst[i]+=z
    def new_bank(stored):
        assert type(stored)is int and 0<=stored<len(d['finiteGlobal'])
        _,wire=d['finiteGlobal'][stored]
        return signed_kernel(x,unit,wire,pairs)
    source=cache(new_bank)
    spectral_cache={}
    afe=d.get('affines',[])
    acols=[[F(0)]*N for _ in range(S+1)]
    relay={(j,b):0 for j in range(S) for b in range(j,S)} if afe else {}
    improved={}
    if 'affineLift' in d:
        threshold=F(d['affineLift'])
        assert F(1,2)<=threshold<=1
        for node in range(N):
            if x[node]>=threshold:
                improved[node]=[(2*10**10*hb(x[node]*yj)[0]).__floor__() for yj in x]
    @cache
    def proposed(k):
        assert 0<=k<len(afe)
        tag=afe[k]
        if tag==['zero']:return [0]*N
        if tag[0]=='phase':
            _,ix,t=tag;t=F(t);assert t>=0 and 0<=ix<len(phases)
            values=[2*t*f-t*t for f in phases[ix]]
        else:
            assert tag[0]=='finite'
            _,ix,tan=tag;source(ix)
            wire=d['finiteGlobal'][ix][1]
            assert len(tan)==len(wire['v'])
            values=[F(2*wire['c'][i],unit)-F(sum((rr[i]-z)**2 for z,rr in zip(tan,wire['v'])),unit**2) for i in range(N)]
        down=[(10**10*z).__floor__() for z in values]
        out=down[:]
        for i,caps in improved.items():
            z=caps[i]//2
            for upper,prior in zip(caps,down):
                z=min(z,upper-(prior+1))
            if z>out[i]:out[i]=z
        return out
    @cache
    def envelope(k,alts):
        # Construct supporting chords independently from right to left. A chord must
        # lie below every input value it spans, and consecutive slopes must increase.
        grid=d['grid']
        face_table=[]
        for m0 in alts:
            delta=[b-a for b,a in zip(proposed(m0),proposed(k))]
            stack=[]
            for i in reversed(range(N)):
                while len(stack)>=2:
                    c0,b0=stack[-2:]
                    if (delta[b0]-delta[i])*(grid[c0]-grid[b0])<(delta[c0]-delta[b0])*(grid[b0]-grid[i]):break
                    stack.pop()
                stack.append(i)
            vertices=stack[::-1];face=[0]*N
            for l,r in zip(vertices,vertices[1:]):
                for i in range(l,r+1):
                    y=(grid[i]-grid[l])*delta[r]+(grid[r]-grid[i])*delta[l]
                    assert y<=(grid[r]-grid[l])*delta[i]
                    face[i]=y//(grid[r]-grid[l])
            face_table.append(face)
        face_table.append([0]*N)
        best=[max(range(len(face_table)),key=lambda j:face_table[j][i]) for i in range(N)]
        top=[face_table[j][i] for i,j in enumerate(best)]
        hh=top.copy()
        for i in range(N-1):
            a,bb=best[i:i+2]
            loss=min(top[i]-face_table[bb][i],top[i+1]-face_table[a][i+1])
            flag=d.get('sharpHull',False);assert type(flag)is bool
            if flag and a!=bb:
                dl=top[i]-face_table[bb][i];dr=top[i+1]-face_table[a][i+1]
                if dl+dr:
                    location=F(dl,dl+dr)
                    loss=(location*dr).__ceil__()
            hh[i]=min(hh[i],top[i]-loss);hh[i+1]=min(hh[i+1],top[i+1]-loss)
        return hh
    edges=list(map(F,d['binEdges']))
    assert len(edges)==B+2 and edges==sorted(set(edges)) and edges[0]==0 and edges[-1]==1
    depth=d.get('sliceParts',0)
    assert type(depth)is int and (depth==0 or 2<=depth<=32)
    finecoef=[[[F(0) for _ in x] for _ in range(depth)] for _ in range(S)]
    policies=d.get('slicePolicies',[])
    @cache
    def detail(j):
        assert 0<=j<len(policies)
        b,m,k,idx,alts=policies[j]
        assert 0<=b<S-1 and len(idx)==S-b and all(type(t)is int for t in [b,m,k,*idx,*alts])
        from entropy_mesh import verify as mesh_verify
        inputs=[]
        for c in range(b,S+1):
            errors=mesh_verify(d['grid'],unit,d['meshProfiles']['profiles'][m][c])
            inputs.append([hb(xi)[1]+e for xi,e in zip(x,errors)])
        def vec(k):return [F(z,10**10) for z in proposed(k)]
        def extra(k):return [F(z,10**10) for z in envelope(k,tuple(alts))]
        Bvec=vec(k);lift=[F(0),F(0)]
        for n in range(2,N):
            rel=(x[n]-x[n-1])/(x[n-1]-x[n-2])
            a0=lift[-1]+rel*(lift[-1]-lift[-2])
            b0=a0+Bvec[n-1]+rel*(Bvec[n-1]-Bvec[n-2])-Bvec[n]
            lift.append(max(a0,b0))
        return b,inputs,Bvec,lift,extra(k),[vec(u) for u in idx],[extra(u) for u in idx]

    seen=set();counts=Counter();finite=0
    for iseq,entries in ((False,d['leq']),(True,d['eq'])):
        for tag,v in entries:
            ta=tuple(tag) if isinstance(tag,list) else (tag,)
            kind,*a=ta
            if weighted:
                assert kind in ('row','square','pairOrder','same','same2','entropy','mesh','meshUcurve','blend','finiteG','adaptiveCharge','terminalCharge','supportInterior','supportCharge','insideBudget','affineBudget','affineTail')
                if kind=='mesh':assert json.loads(a[1])[0]=='spectralBlend'
            key=(iseq,json.dumps(ta))
            assert key not in seen and type(v)is int and (iseq or v>=0)
            seen.add(key);counts[kind]+=1
            assert iseq==(kind in {'entropy','same','same2','gammaMarg','gammaEq','sliceEqual'})
            if kind=='sliceEqual':
                b,j,t=a
                assert compact and 0<=b<S and 0<=j<depth-1 and t in (0,1)
                for n,coef in enumerate(x if t else [1]*N):
                    finecoef[b][j][n]+=v*coef;acols[b][n]-=v*coef
                continue
            if kind=='sliceHinge':
                f,k=a
                assert compact and 0<=f<S*depth-1 and 0<k<N-1
                b,j=divmod(f,depth);c,l=divmod(f+1,depth)
                for n in range(k+1,N):
                    val=v*(x[n]-x[k])
                    finecoef[b][j][n]+=val;finecoef[c][l][n]-=val
                continue
            if kind=='sliceBudget':
                pol,j=a
                assert compact and 0<=j<depth
                b,inp,within,bend,cut,pols,caps=detail(pol)
                f=b*depth+j
                for n in range(N):
                    post=F(0)
                    for u in range(1,len(pols)):
                        acols[b+u][n]+=v*(pols[u][n]-inp[u][n])
                        post+=caps[u][n]
                    acols[S][n]-=v*inp[-1][n]
                    for l in range(j+1,depth):
                        finecoef[b][l][n]+=F(v,depth)*(pols[0][n]-inp[0][n])
                    post+=(F(depth-1-j,depth)*caps[0][n]+(within[n]-inp[0][n])/(2*depth))
                    finecoef[b][j][n]+=v*post
                    bnext,lnext=divmod(f+1,depth)
                    finecoef[bnext][lnext][n]-=F(v,8*depth)*bend[n]
                    if f:
                        bprev,lprev=divmod(f-1,depth)
                        finecoef[bprev][lprev][n]+=F(v,8*depth)*(4*cut[n]+bend[n])
                gvals[S]+=C*v;add(lo,[-1,0,1,0],v)
                continue
            if kind=='pairOrder':
                a0, a1, d1, k1, d2, k2 = a
                assert all(type(vv) is int for vv in a) and compact and 0 <= a0 < a1 < S
                def ramp(sign, index):
                    if sign == 0:
                        assert index == -1
                        return [1]*N
                    assert sign in {-1,1} and 0 <= index < N
                    origin = d['grid'][index]
                    span = origin if sign < 0 else unit - origin
                    assert span > 0
                    return [F(max(0, (node-origin)*sign),span) for node in d['grid']]
                first, second = ramp(d1,k1), ramp(d2,k2)
                if d1*d2 == 0:
                    for i, (left,right) in enumerate(zip(first,second)):
                        amount = v*left*right
                        acols[a0][i] += amount
                        acols[a1][i] -= amount
                else:
                    for i,(left,right) in enumerate(pairs):
                        value = F(first[left]*second[right]+first[right]*second[left],2)
                        W[a0][i] += coeff(value, v)
                        W[a1][i] += coeff(value, -v)
                continue
            if kind in ('adaptiveCharge','terminalCharge'):
                cut,prof,shift=a
                assert compact and (weighted or weights==[1]*(S+1))
                terminal=kind=='terminalCharge'
                assert (cut==S and 0<=F(d['absenceCap'])<=1) if terminal else 0<cut<S
                assert 0<=prof<len(d['meshProfiles']['profiles'])
                from replay_dual import minus_log
                from entropy_mesh import verify as mesh_verify
                for k in range(cut):
                    cap=max(F(1,100),min(F(4,5),2*F(d['survivalFit'][k+1])-1+F(shift)))
                    inv=1/(1+cap);left=minus_log(inv.numerator,inv.denominator)
                    neg=1-cap;right=minus_log(neg.numerator,neg.denominator)
                    if terminal:
                        charge=v*weights[k]*F(d['absenceCap'])*F(left.hi,D)
                        for n0 in range(N):acols[0][n0]-=charge
                    else:acols[cut][-1]-=v*(weights[k]+(weights[cut] if k==cut-1 else 0))*F(left.hi,D)
                    for i,node in enumerate(x):
                        if node<=F(1,2):value=0
                        elif node<=(1+cap)/2:value=hb(F(1,2))[0]-hb(node)[1]
                        else:value=(node*left.lo-(1-node)*right.hi)/D
                        gap=0
                        for cell in (i-1,i):
                            if 0<=cell<N-1 and 2*x[cell]<1+cap and 2*x[cell+1]>1:
                                gap=max(gap,(x[cell+1]-x[cell])**2/(2*(1-cap*cap)))
                        acols[k][i]+=v*(weights[k]+(F(weights[cut],2) if k==cut-1 and not terminal else 0))*(value-gap)
                for k in range(cut,S+1):
                    err=mesh_verify(d['grid'],unit,d['meshProfiles']['profiles'][prof][k])
                    for i,node in enumerate(x):
                        acols[k][i]-=weights[k]*(F(v,2) if k==cut and not terminal else v)*(hb(node)[1]+err[i])
                add(lo,[-1,0,0,0],v)
                continue
            if kind=='orderedCharge':
                cut,profile,token=a
                assert compact and weights==[1]*(S+1) and 0<cut<S
                assert 0<=profile<len(d['meshProfiles']['profiles'])
                b=F(token)
                assert 0<b<1
                from replay_dual import minus_log
                from entropy_mesh import verify as mesh_verify
                inv=1/(1+b); neg=1-b
                la=minus_log(inv.numerator,inv.denominator)
                ca=F(la.lo,D); cb=-F(minus_log(neg.numerator,neg.denominator).hi,D)
                pivot=next(i for i,xx in enumerate(x) if xx>=-cb/(ca-cb))
                for k in range(cut):
                    count=v*(1+(F(1,2) if k==cut-1 else 0))
                    for i in range(pivot+1,N):
                        acols[k][i]+=count*(ca-cb)*(x[i]-x[pivot])
                acols[cut][-1]-=(cut+1)*v*F(la.hi,D)
                for k in range(cut,S+1):
                    err=mesh_verify(d['grid'],unit,d['meshProfiles']['profiles'][profile][k])
                    count=F(v,2) if k==cut else v
                    for i,q in enumerate(x):acols[k][i]-=count*(hb(q)[1]+err[i])
                add(lo,[-1,0,0,0],v)
                continue
            if kind in ('supportCharge','supportInterior'):
                cut,stage,profile,raw_bias=a
                assert compact and (weighted or weights==[1]*(S+1)) and 1<=cut<=stage<S
                assert 0<=profile<len(d['meshProfiles']['profiles'])
                bias=F(raw_bias)
                assert 0<bias<1
                from replay_dual import minus_log
                from entropy_mesh import verify as mesh_verify
                plus=1/(1+bias)
                a0=F(minus_log(plus.numerator,plus.denominator).lo,D)
                minus=1-bias
                a1=-F(minus_log(minus.numerator,minus.denominator).hi,D)
                for n,node in enumerate(x):
                    acols[stage][n]+=v*sum(weights[:cut])*(a1*(1-node)+(a0*node if n<N-1 else 0))
                for k in range(cut,S+1):
                    e=mesh_verify(d['grid'],unit,d['meshProfiles']['profiles'][profile][k])
                    factor=F(v,2) if kind=='supportInterior' and k==cut else v
                    for n,node in enumerate(x):
                        acols[k][n]-=weights[k]*factor*(hb(node)[1]+e[n])
                if kind=='supportInterior':
                    assert cut==stage
                    if cut+1<S:
                        for n,node in enumerate(x):
                            g=a1*(1-node)+(a0*node if node<1 else 0)
                            acols[cut+1][n]+=weights[cut]*F(v,2)*g
                    else:
                        lower_d=max(F(0),(z-(1-s)*F(minus_log(2,3).hi,D))/F(minus_log(1,3).hi,D))
                        for n,node in enumerate(x):
                            acols[cut][n]+=weights[cut]*F(v,2)*(a1*(1-node)+lower_d*a0)
                add(lo,[-1,0,0,0],v)
                continue
            if kind=='insideBudget':
                j,prof,k,other=a
                assert compact and afe and all(type(t)is int for t in (j,prof,k)) and 0<=j<S-1
                assert type(other)is list and all(type(t)is int for t in other)
                from entropy_mesh import verify as mesh_verify
                for b in range(j,S+1):
                    errors=mesh_verify(d['grid'],unit,d['meshProfiles']['profiles'][prof][b])
                    weight=weights[b]*(F(v,2) if b==j else v)
                    for i,node in enumerate(x):
                        acols[b][i]-=weight*(hb(node)[1]+errors[i])
                    if j<b<S:
                        relay[j+1,b]+=C*v
                gvals[S]+=C*v
                add(lo,[-1,0,1,0],v)
                y=[F(z,10**10) for z in proposed(k)]
                neg=[F(0),F(0)]
                for i in range(2,N):
                    ratio=(x[i]-x[i-1])/(x[i-1]-x[i-2])
                    def extrapolate(z0,z1):return z1+ratio*(z1-z0)
                    neg.append(max(extrapolate(neg[-2],neg[-1]),
                                   extrapolate(neg[-2]+y[i-2],neg[-1]+y[i-1])-y[i]))
                caps=envelope(k,tuple(other)) if j else []
                for i in range(N):
                    acols[j][i]+=weights[j]*v*y[i]/2
                    acols[j+1][i]-=weights[j]*v*neg[i]/8
                    if j:acols[j-1][i]+=weights[j]*v*(F(caps[i],2*10**10)+neg[i]/8)
                continue
            if kind=='affineBudget':
                j,k=a
                assert compact and afe and 0<=j<S
                from entropy_mesh import verify as mesh_verify
                for b in range(j,S+1):
                    er=mesh_verify(d['grid'],unit,d['meshProfiles']['profiles'][k][b])
                    for i in range(N):acols[b][i]-=weights[b]*v*(hb(x[i])[1]+er[i])
                    if b<S:relay[j,b]+=C*v
                gvals[S]+=C*v;add(lo,[-1,0,1,0],v)
                continue
            if kind=='affineTail':
                j,b,k,alts=a
                assert compact and afe and 0<=j<=b<S
                for n,height in enumerate(proposed(k)):acols[b][n]+=weights[b]*F(v*height,10**10)
                if j:
                    for n,height in enumerate(envelope(k,tuple(alts))):acols[j-1][n]+=weights[b]*F(v*height,10**10)
                relay[j,b]-=C*v
                continue
            if kind=='compactTail':
                j,k,u,M,ids,ts=a
                assert compact and 0<=j<S and 0<u<N and M>0 and len(ids)==len(ts)==S-j
                from entropy_mesh import verify as mesh_verify
                prof=d['meshProfiles']['profiles'][k]
                assert len(prof)==S+1 and d['meshProfiles']['grid']==d['grid']
                for b in range(j,S+1):
                    er=mesh_verify(d['grid'],unit,prof[b])
                    ht=[hb(z)[1]+e for z,e in zip(x,er)]
                    add(W[b],av(ht),-v)
                penalty=F(0)
                for b,(ix,tt) in enumerate(zip(ids,ts),j):
                    assert 0<=ix<len(phases)
                    t=F(tt);f=phases[ix]
                    assert t>=2*M*x[u]>0 and all(fn<=M*xn for fn,xn in zip(f,x))
                    add(W[b],av([2*t*fn for fn in f]),v)
                    penalty+=t**2
                if j:
                    add(W[j-1],av([-penalty*min(1,xn/x[u]) for xn in x]),v)
                else:constant(W[0],-penalty,v)
                gvals[S]+=C*v;add(lo,[-1,0,1,0],v)
                continue
            if kind=='mesh':
                from entropy_mesh import verify as mesh_verify
                k,code=a;ms=d['meshProfiles'];assert ms['grid']==d['grid'] and 0<=k<len(ms['profiles'])
                ps=ms['profiles'][k];assert len(ps)==S+1
                orig=json.loads(code);ta=orig if type(orig)is list else [orig];kind,*a=ta
                assert not iseq and kind in ('V','spectralBlend','tailBest')
                first=a[0] if kind in ('tailBest','conditionalOutput') else 0
                for b in range(first,S+1):
                    er=mesh_verify(d['grid'],unit,ps[b])
                    diff=[old-hb(xx)[1]-q0 for old,xx,q0 in zip(Hup,x,er)]
                    add(W[b],av(diff),v*weights[b])
            if kind=='meshUcurve':
                from entropy_mesh import verify as mesh_verify,coupled_cost
                k,=a;ms=d['meshProfiles'];assert ms['grid']==d['grid'] and 0<=k<len(ms['profiles'])
                prof=ms['profiles'][k];assert len(prof)==S+1
                for b in range(S+1):
                    ee=mesh_verify(d['grid'],unit,prof[b]);cost=coupled_cost(x,ee)
                    delta=av([hb(t)[1]-h0 for t,h0 in zip(x,Hn)])
                    add(W[b],(u-err0-d0 for u,err0,d0 in zip(U,cost,delta)),v*weights[b])
                lo[1]+=v*C;rhs+=v
            elif kind=='entropy':
                rhs+=v
                for b,block in enumerate(W):add(block,E,v*weights[b])
                lo[0]+=C*v
            elif kind in {'U','V'}:
                rhs+=v;independent=kind=='U'
                row=[e-a+(u if independent else 0) for e,a,u in zip(E,Ep,U)]
                for b,block in enumerate(W):add(block,row,v*weights[b])
                lo[1 if independent else 2]+=C*v
                if not independent:add(gvals,weights,v)
            elif kind=='finiteG':
                ix,=a;st,wire=d['finiteGlobal'][ix]
                add(W[st],source(ix),v)
                gvals[st]-=C*v;finite+=1
            elif kind=='row':
                st,i,t=a;assert 0<=st<=S and 0<=i<N and 0<=t<=3
                low=z if st<S else tiny;top=F('.693148') if st<S else z
                for k,j,w in marg[i]:
                    funcs=(s-x[j],x[j]-1,low-Hup[j],Hn[j]-top)
                    W[st][k]+=coeff(w*funcs[t],v)
            elif kind=='same':
                j,t=a;assert 1<=j<S and t in (0,1)
                if t:add(W[0],mean,v);add(W[j],mean,-v)
                else:constant(W[0],1,v);constant(W[j],1,-v)
            elif kind=='same2':
                j,=a;assert 1<=j<S
                add(W[0],xy,v);add(W[j],xy,-v)
            elif kind=='square':
                st,idx=a;assert 0<=st<=S and 0<=idx<len(d['squares'])
                div=d['square_unit'];assert type(div)is int and div>0
                zf=d['squares'][idx];assert len(zf)==N and all(type(t)is int for t in zf)
                add(W[st],(F(-zf[i]*zf[j],div**2) for i,j in pairs),v)
            elif kind=='binDrift':
                j,i,t=a;assert j in range(1,S) and 0<=i<=B and t in (0,1)
                if t:add(gamma[j,j][i],(xx-edges[i+1] for xx in x),v)
                else:add(gamma[j,j][i],(edges[i]-xx for xx in x),v)
            elif kind=='binStop':
                j,u=a;u=F(u);assert 1<=j<S and 0<u<1
                old=[max(0,xx-u) for xx in x];k=bisect_left(x,u)
                if 0<k<N:
                    loss=(u-x[k-1])*(x[k]-u)/(x[k]-x[k-1]);old[k-1]-=loss;old[k]-=loss
                add(W[j-1],av(old),v)
                for i,(l,r) in enumerate(zip(edges,edges[1:])):
                    if l>=u:add(gamma[j,j][i],(u-xx for xx in x),v)
                    elif r>u:add(gamma[j,j][i],((l-xx)*(r-u)/(r-l) for xx in x),v)
            elif kind=='gammaFinite':
                j,b,i,k=a;assert 1<=j<=b<S and 0<=i<=B and 0<=k<len(d['gammaFinite'])
                assert proto[str(j)]=='gram'
                ix,tangent=d['gammaFinite'][k];source(ix)
                _,wire=d['finiteGlobal'][ix];bank=wire['v'];c=wire['c']
                assert len(tangent)==len(bank) and all(type(a0)is int for a0 in tangent)
                row=(F(2*c[l],unit)-F(sum((u[l]-a0)**2 for u,a0 in zip(bank,tangent)),unit**2) for l in range(N))
                add(gamma[j,b][i],row,v);rval[j,b,1][i]-=C*v
            elif kind=='blend':
                from tiny_blend import rows as blend_best
                kk,co=blend_best(s,tiny,F(1));assert a==[kk]
                add(lo,[2*s*co,-co,-1,0],v)
            elif kind=='spectralBlend':
                from verify_psd_transition import verify_witness
                ix=a[0];sp=d['spectralPlans']
                assert sp['grid']==d['grid'] and sp['unit']==unit and 0<=ix<len(sp['plans'])
                plan=sp['plans'][ix];assert len(plan)==S+1
                cap=F(*plan[0]['rho']);assert (1-F('.82114526'))/F('.82114526')<=cap<=1
                adjust=[e-eh for e,eh in zip(E,Ep)]
                for st,wire in enumerate(plan):
                    assert F(*wire['rho'])==cap and F(*wire.get('current_cap',wire['rho']))<=cap
                    key_wire=json.dumps(wire,sort_keys=True)
                    if key_wire not in spectral_cache:spectral_cache[key_wire]=verify_witness(d['grid'],unit,wire,[cap.numerator,cap.denominator])
                    den,zz,_=spectral_cache[key_wire]
                    add(W[st],adjust,v*weights[st]);add(W[st],(F(val,den) for val in zz),v*weights[st])
                from tiny_blend import rows as blend_best
                kk,co=blend_best(s,tiny,cap);assert a[1:]==[kk]
                add(lo,[2*s*co,-co,0,0],v)
                rhs+=v
            elif kind=='tailBest':
                j,t=a;assert 1<=j<S and t in (0,1)
                for b in range(j,S):add(W[b],Ep,-v*weights[b]);constant(rval[j,b,t],1,v*weights[b])
                add(W[S],Ep,-v);lo[0]-=C*v
                if proto[str(j)]!='triple':
                    gvals[S]+=C*v;lo[2]+=C*v
            elif kind=='gammaMarg':
                j,b,i=a;G=gamma[j,b]
                for row in G:row[i]+=C*v
                for k,_,w in marg[i]:W[b][k]+=coeff(-w,v)
            elif kind=='gammaEq':
                j,b,i,t=a;assert b>j and 0<=i<=B and t in (0,1)
                if t:add(gamma[j,b][i],x,v);add(gamma[j,j][i],x,-v)
                else:constant(gamma[j,b][i],1,v);constant(gamma[j,j][i],1,-v)
            elif kind=='tripleTangent':
                j,b,i,tt=a;t=F(tt)
                assert 1<=j<=b<S and 0<=i<=B and proto[str(j)]=='triple' and t>=0
                ff=[]
                for xn in x:
                    r=(2*xn)**3/2 if xn<F(1,2) else (1+(2*xn-1)**3)/2
                    cube_limit=(hb(r)[0]*FEATURE**3).__floor__()
                    lo0=0;up=FEATURE
                    while lo0+1<up:
                        mid=(lo0+up)//2
                        if mid**3<=cube_limit:lo0=mid
                        else:up=mid
                    ff.append(F(lo0,FEATURE))
                add(gamma[j,b][i],(3*t*t*f-2*t**3 for f in ff),v);rval[j,b,1][i]-=C*v
            elif kind=='tangent':
                j,b,t,i,ix,t0=a;t0=F(t0);assert t in (0,1) and t0>=0
                assert t==1 and (proto[str(j)]=='gram' or (proto[str(j)]=='pair' and ix==-1))
                ff=phases[ix] if ix>=0 else [feat(vv*vv) for vv in x]
                add(gamma[j,b][i],(2*t0*f-t0*t0 for f in ff),v);rval[j,b,t][i]-=C*v
            else:raise AssertionError(('unsupported row type',kind))
    if depth:
        for b,block in enumerate(finecoef):
            for n in range(N):acols[b][n]+=depth*min(row[n] for row in block)
    if afe:
        for b in range(S+1):add(W[b],av(acols[b]),1)
    gh=sum(min(W[b])+min(0,gvals[b]) for b in range(S))
    gh+=sum(min(t for row in mat for t in row) for mat in gamma.values())
    gh+=sum(min(0,min(vals)) for vals in rval.values())
    gh+=sum(min(0,v) for v in relay.values())
    if 'peerCap' in d:
        from rank_bound_decimal import lower as rank_lower
        gh+=rank_lower(d,W,x,Hup,s,z,C)-sum(min(row) for row in W[:S])
    md=min(W[S])+min(0,gvals[S])
    if medium_component:
        return F(md,mp*C)
    a0,u0,v0,b0=lo
    tinycost=a0+2*min(0,u0)+2*min(0,v0)+min(-m*b0,(1-m)*b0)
    def group_floor(cut):
        return max((cut-max(hi-a*lb for hi,lb in zip(Hup,Hn)))/a for a in [F(v0,1000) for v0 in (1000,1001,1002,1005,1010,1020,1050,1100,1200,1500,2000,3000,5000)])
    improved=min(F(0),F(gh)/(sum(weights[:-1])*group_floor(z)),F(md)/group_floor(tiny),tinycost)
    lower=improved
    print('independently checked unique finite sources',source.cache_info().currsize)
    print('sha256',sha256(raw).hexdigest(),'finite kernels',finite,'rows',len(seen),flush=True)
    print('normalized lower',lower/(mp*C),'RHS',F(rhs,mp),flush=True)
    assert rhs<0 and lower>rhs*C
    if 'peerCap' in d:print('CONDITIONAL on at most',d['peerCap'],'other high coordinates',flush=True)
    if 'absenceCap' in d:print('CONDITIONAL terminal true absence mass <=',d['absenceCap'],flush=True)
    print('strictly larger frequency than',1-s,flush=True)


if __name__=='__main__':
    assert __debug__
    assert len(sys.argv) in (2,3)
    verify(Path(sys.argv[1]), Path(sys.argv[2]) if len(sys.argv)==3 else None)
