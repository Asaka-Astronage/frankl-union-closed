"""Note 44. By default check constants and log consistency only.
--prepare DIR checks the source edits and runs both tiny-range tests.
--replay DIR additionally builds and reruns every pair test (several minutes).
DIR must contain the three unmodified files of the pinned Long revision.
"""
from decimal import Decimal, localcontext
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse, re, subprocess, sys

HERE = Path(__file__).resolve().parent
PINS = {
    'check.cpp':'65f44564b0668ae2ac239f883cedd2317902a67ffa0e0886927429a9aa5c1405',
    'tiny.py':'72e59aa9be5f3b49083dba7b003c5a8aa77ed53ba1c64f17bb567550e5b770e0',
    'weights.txt':'f54baf1222a616656fc5529d70a16731f463694f5723c368a92aca28dc4a56bb',
    'check876.cpp':'2dfa32f0f11432afea31f12f0137743c52173a416ac3cd0c5767995de821bab4',
    'tiny876.py':'608fc1991a2d554cce95d77b99a710c5e2a51d0eb7e0cdaaa8cbe4e9d47d816a'
}
def check(ok, *data):
    if not ok: raise ArithmeticError(data)

def decimal(x):
    with localcontext() as ctx:
        ctx.prec=22
        return Decimal(x.numerator)/Decimal(x.denominator)

def constants():
    c,k0,k1,s,eps=map(Q,('.40166','.764','.85','.022','.00000876'))
    D=1+k0+s*(1+k1)
    A=D-(1+s)/2
    d=eps/A
    r=1-d
    check(D==Q('1.8047') and A==Q('1.2937'))
    check(0<d<c and c/r<1/2)
    check(c/r==Q(259813771,646845620))
    check((1+s)*(1-(d+d*d)/2)+(k0+s*k1)*(1-d*d)==r*(D+eps))
    check(2*(1-c)*(k0+Q(3,4))-D-eps-Q(25,4000)==Q(20369,25000000))
    for bit in (0,1):
        mean=11*(c-d*bit)/r
        check(4<mean<5 and d*bit+r*mean/11==c)
    for m in range(3):
        for a in ([11] if m else range(4,11)):
            for b in ([0] if m==2 else [4,5] if m else range(4,11)):
                check(int(a==11)+int(b==0)==m)
        check(Q(m*m,4)==Q(m,4)+Q(int(m==2),2))
    print('D',D,'A',A,'delta',d)
    print('Note 44',c/r,decimal(c/r),'gain in percentage points vs Note 42',
          decimal(100*(c/r-Q(259813771,646847500))))
    print('Note 46 direct threshold',decimal(Q(8033271,20000000)),
          'gain in percentage points vs Note 42',decimal(100*(Q(8033271,20000000)-Q(259813771,646847500))))

def logs():
    before=(HERE.parent/'ceiling/long.log').read_text()
    expected=before.replace('20463/25000000','20369/25000000').replace('epsilon = 500/','epsilon = 876/')
    observed=(HERE/'replay876.log').read_text()
    check(observed==expected)
    pairs=list(map(int,re.findall(r'(\d+) pairs,',observed)))
    tests=list(map(int,re.findall(r'(\d+) interval tests,',observed)))
    check(len(pairs)==len(tests)==8)
    print('PASS saved-log comparison, pairs',sum(pairs),'interval tests',sum(tests))
    return observed

def external(src, run, recorded):
    def pinned(name,data):
        check(sha256(data).hexdigest()==PINS[name],name)
        return data
    def change(data,x,y):
        check(data.count(x)==1,x)
        return data.replace(x,y)
    source={n:pinned(n,(src/n).read_bytes()) for n in ('check.cpp','tiny.py','weights.txt')}
    cpp=change(source['check.cpp'],b'eps = 500;',b'eps = 876;')
    tiny=change(source['tiny.py'],b'F(1, 200000)',b'F(876, 100000000)')
    shift=change(change(source['tiny.py'],b'F(1, 200000)',b'F(1, 100000000)'),
                 b'F(59834, 100000)',b'F(11966729, 20000000)')
    with TemporaryDirectory() as d:
        tmp=Path(d)
        (tmp/'check876.cpp').write_bytes(pinned('check876.cpp',cpp))
        (tmp/'tiny876.py').write_bytes(pinned('tiny876.py',tiny))
        (tmp/'tinyshift.py').write_bytes(shift)
        prefix=subprocess.check_output([sys.executable,'-IB','tiny876.py'],cwd=tmp).decode()
        check(recorded.startswith(prefix))
        second=subprocess.check_output([sys.executable,'-IB','tinyshift.py'],cwd=tmp).decode()
        check(second.endswith('4063803/5000000000\n'))
        print('PASS pinned inputs and edits, tiny876.py and tinyshift.py')
        print('Note 46',second.strip().replace('\n',' | '),flush=True)
        if run:
            subprocess.run(['clang++','-O3','-std=c++20','-fsanitize=undefined,float-cast-overflow',
                            '-fno-sanitize-recover=all','check876.cpp','-o','check876'],cwd=tmp,check=True)
            result=subprocess.check_output([str(tmp/'check876')],cwd=tmp,input=source['weights.txt']).decode()
            check(prefix+result==recorded)
            print('PASS complete replay matches replay876.log byte for byte')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    g=p.add_mutually_exclusive_group()
    g.add_argument('--prepare',type=Path)
    g.add_argument('--replay',type=Path)
    a=p.parse_args()
    constants()
    log=logs()
    if a.prepare or a.replay: external(a.prepare or a.replay,bool(a.replay),log)
    else: print('No external code executed')
