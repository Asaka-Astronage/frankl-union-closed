"""Verify rational stage data, all arities and edge input."""
from fractions import Fraction as F
from math import ceil,comb,isqrt
import sys
C={j:F(x) for j,x in enumerate(['2.147','2.629','3.078','3.50','3.91','4.30'],3)}
jobs=[('.42','.30'),('.39135','1/3'),('.38377','.35'),('.38238','.36'),('.38198','.37356'),('.38862','1/3'),('.38881','.3376')]
S=10**14
def build(i,output):
    p,B=map(F,jobs[i])
    g=F(isqrt(B*10**18//1)+1,10**9) if i!=5 else F(583333334,10**9)
    assert g*g>B and (i!=5 or g>F(7,12))
    w=1-p;d=1-F('1.61803398')*w
    assert d>0
    def step(line):
        m,k,c,lam,mode=map(int,line.split())
        n=F(m,10**9);f=F(k,10**5)
        a=(g-B)/n;b=g-w*a;t=(a+2*b-1)/a
        assert 0<a and 0<b and a+b<1 and 0<f<1 and w-n<w*w
        assert a*(w-n)+b==B and b+a*w==g
        for j in range(3,18):
            loss=0
            for l in range(3,j+1):
                z=1-C.get(l,0)*w**(l-1)
                assert z>=0
                loss+=comb(j,l)*a**l*b**(j-l)*z
            assert (a-(a+b)**j+b**j)*(1-f)>f*loss,(i,j,m,k)
        assert a*(1-f)>(a+b)**18
        assert mode in (0,1)
        return n,t,f,c,lam,mode
    with open('stage'+str(i)) as file:
        rows=[step(line) for line in file]
    print('table',i,'P',p,'B',B,'g',g,'stages',len(rows),'start',len(output))
    for j,(n,t,f,c,lam,mode) in enumerate(rows):
        if j==0:assert t<0
        else:assert t>0 and rows[j-1][0]<n and rows[j-1][2]<=f
        if n>p:
            assert j+1==len(rows) and c==lam==0
            continue
        if j+1<len(rows):r=rows[j+1][1]
        else:r=d
        T=ceil(S*(1+r*(1-f)/f))+100
        assert F(T,S)>1
        if j+1==len(rows):assert (F(T,S)-1+d)*f>d
        else:assert (F(T,S)-1)*f>rows[j+1][1]*(1-f)
        assert (p*S).denominator==(n*S).denominator==1
        A=2*n*n/p-F(c,10**8);L=F(lam,10**8)
        assert A>0 and 2*p*w>n
        charge=0
        # Bound L*z - A(v)*z^2 for z=x/v and v the mean binary variance.
        points=[F(t,1000) for t in range(101)]+[1]
        for x,y in zip(points,points[1:]):
            extra=2*max(0,n-min(p*w,2*p*w-n+y))**2/p
            z=max(x/min(p*w,2*p*w-n+x),L/(2*(A+extra)))
            charge=max(charge,L*z-(A+extra)*z*z)
        assert ceil(S*charge)*F(1,S)-F(c,10**8)<F('.10')
        output.append([int(p*S),int(n*S),T,c*10**6,lam*10**6,mode,ceil(S*charge)])
if __name__=='__main__':
    rows=[]
    for i in range(len(jobs)):build(i,rows)
    with open(sys.argv[1],'w') as out:
        print(len(rows),file=out)
        for row in rows:print(*row,file=out)
