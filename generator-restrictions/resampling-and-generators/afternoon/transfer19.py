"""Note 55. Exact transfer of the means in the local Phase 19 certificate.
Run python3 -IB transfer19.py [phase19-directory] [--full].
--full also replays the pinned pointwise inequalities (2 worker threads).
"""
from pathlib import Path
from fractions import Fraction as Q
from hashlib import sha256
from tempfile import TemporaryDirectory
import subprocess, sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'after-gemini'))
from move import H
P19=Path(__file__).resolve().parents[3]/'entropy-and-boundary/resampling-401706'
hashes={
    'cert.txt':'33eba76aad419539d40186a8a0fb6f0be4e397a2107e9542b7253bfbb47f94b9',
    'verify.cpp':'6bca3f9526d22c1f5680bc27393e96ad254c92ff4292b3b5c39a48862dfc2510',
    'tiny_verify.py':'10ab7bb19fce3ef1de6a50a79a6525afa4a079a0d2374e25d555df058d779d39',
    'PROOF.md':'827dd955c8f8e7f35bfed4981d86fe05f36283b937ef00dab07ff4f2e319041d'
}
q0=Q('0.5982945')
d=Q('0.00000102')
q=q0-d
D=Q(7241,4000)
eps=Q(1,10**9)
target=D+eps
lines={585:(-58403,-1459),590:(-58253,-1735)}
def shift(a):
    return a-Q('.0001') if Q('.003')<=a<Q('.12') else a

def verify(blob):
    t=iter(map(int,blob.split()))
    def read(n,scale=10**12):return [Q(next(t),scale) for _ in range(n)]
    def base(c,e):
        return c[0]+2*c[1]*q+c[2]*q*q+2*c[3]*e+2*c[4]*q*e+c[5]*e*e
    assert H(q)[1]<Q('.674') and 1-q==Q('.40170652')
    assert D==1+Q('.764')+Q('.025')*(1+Q('.85'))
    n=next(t)
    xs=read(n,10**9);ys=read(n)
    assert xs[0]==0 and xs[-1]==1 and all(x<y for x,y in zip(xs,xs[1:]))
    for x,s in zip(xs,ys):
        assert 0<=s<=Q('.9')*H(x)[0]+Q('.1')*x and s<=H(x)[0]+Q('.07')
    print('sigma nodes',n,'both envelopes passed')
    last=Q(0)
    low=[];old=[];cuts=[]
    for j in range(next(t)):
        n=next(t);a,b,lam=read(3,10**9)
        grid=read(n,10**9)
        c=read(10);w=read(n)
        read(2*n)
        assert c[5]<=0 and c[9]<=0 and set(xs)<=set(grid)
        l,r=shift(a),shift(b)
        assert last==l<r
        last=r
        if r!=b:cuts.append(b)
        def surplus(e,z):
            return (base(c,e)+2*z*(c[6]+c[7]*q+c[8]*e)+c[9]*z*z-2*d*max(w))/e-target
        for e in (Q('.0001'),Q('.366')):
            for z in (a,b):old.append((surplus(e,z),j,e,z))
        start=Q('.01') if l>=Q('.09') else Q('.0001')
        if start==Q('.01'):assert l>=start+Q('.07')
        for e in (start,Q('.366')):
            for z in (l,r):low.append((surplus(e,z),j,e,z))
    assert len(low)==96 and last>=Q('.9')*Q('.366')+Q('.1')*q
    print('unaltered rectangle test: failed lower estimates',sum(x[0]<0 for x in old),'of',len(old))
    print('adjusted internal boundaries',len(cuts))
    print('low mean checks',len(low),'minimum (surplus, index, e, z)',*min(low))
    assert min(low)[0]>Q(1,10**5)
    last=366
    high=[];seen=set()
    for _ in range(next(t)):
        n,rho,m=next(t),next(t),next(t)
        xs=read(n,10**9)
        for _ in range(m):
            a,b=next(t),next(t)
            assert a==last<b
            last=b
            c=read(6)
            w,pos,neg,_,_=[read(n) for _ in range(5)]
            assert c[5]<=0 and min(pos+neg)>=0
            if a in lines:
                assert b==a+5
                u,v=(Q(s,10000) for s in lines[a])
                assert all(u+v*x>=y for x,y in zip(xs,w))
                seen.add(a)
            else:u,v=max(w),0
            for endpoint in (a,b):
                e=Q(endpoint,1000)
                high.append(((base(c,e)-2*d*(u+v*q))/e-target,a,endpoint))
        for _ in range(7*n*(n-1)):next(t)
    assert len(high)==68 and last==674 and next(t,None) is None and seen==set(lines)
    print('high mean checks',len(high),'minimum (surplus, left, endpoint)',*min(high))
    assert min(high)[0]>Q(3,10**9)
    print('mean transfer passed, q',q,'frequency',1-q,'epsilon',eps,flush=True)

def main():
    if not __debug__:raise RuntimeError('assertions required')
    args=[s for s in sys.argv[1:] if s!='--full']
    src=Path(args[0]) if args else P19
    blobs={}
    for f,pin in hashes.items():
        raw=(src/f).read_bytes()
        assert sha256(raw).hexdigest()==pin,f
        blobs[f]=raw
    verify(blobs['cert.txt'])
    small=blobs['tiny_verify.py'].decode()
    for a,b in [('q=F(1196589,2000000)',f'q=F({q.numerator},{q.denominator})'),
                ('eps=F(26550632383127709,10400000000000000000000)','eps=F(1,1000000000)')]:
        assert small.count(a)==1
        small=small.replace(a,b)
    with TemporaryDirectory() as tmp:
        subprocess.run([sys.executable,'-IB','-'],input=small.encode(),check=True,cwd=tmp)
        if '--full' in sys.argv:
            code=blobs['verify.cpp']
            old=b'hardware_concurrency(),1u,16u'
            assert code.count(old)==1
            (Path(tmp)/'point.cpp').write_bytes(code.replace(old,b'hardware_concurrency(),1u,2u'))
            subprocess.run(['clang++','-O3','-pthread','-std=c++20','-fsanitize=undefined',
                            '-fno-sanitize-recover=all','point.cpp','-o','point'],cwd=tmp,check=True)
            print('Rechecking Phase 19 at its original pointwise center',q0,flush=True)
            subprocess.run([str(Path(tmp)/'point')],input=blobs['cert.txt'],cwd=tmp,check=True)
    print('The transfer uses the unchanged pointwise bounds in the pinned certificate.')
if __name__=='__main__':main()
