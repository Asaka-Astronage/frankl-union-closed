"""Notes 59 and 60. Run python3 -IB ramp.py [--direct]. C++20 / UBSan."""
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha256
from functools import lru_cache
from fractions import Fraction
import subprocess,sys

HERE=Path(__file__).resolve().parent
S=32768

@lru_cache(None)
def log2bounds(i):
    x=i**S
    a=x.bit_length()-1
    c=a+int(x!=1<<a)
    assert (1<<a)<=x<=(1<<c)
    return a,c

def inputs(b,alternate):
    f=[(0,0)]+[(i*lo,i*hi) for i in range(1,b*b+1) for lo,hi in [log2bounds(i)]]
    P=1618033
    M=10**6
    assert (2*P-M)**2<5*M*M<(2*P+2-M)**2
    goal=max((2*M-x)*b*b*log2bounds(b)[1]+x*b*(b+3)*log2bounds(3)[1]
             for x in (P,P+1))
    data=[f'{u} {v}' for u,v in f[1:]]
    data.append(str(b*(b+3)*log2bounds(3)[1]))
    for j in range(1,b):
        for m in range(j*j+1):
            # Minimum mean of the k's over an initial part of the tail.
            t=min(range(1,b-j+1),key=lambda q:Fraction((j+q)**2-m,q))
            v=(j+t)**2-m
            assert all(v*q<=t*((j+q)**2-m) for q in range(1,b-j+1))
            if j+t<b:assert v<=t*(2*(j+t)+1)
            if alternate:
                # Bound the same logarithm via its exact rational power.
                low=ratio_floor(v,t)
                tail=v*low
            else:
                tail=v*(log2bounds(v)[0]-log2bounds(t)[1])
            tail+=sum(f[2*r-1][0] for r in range(j+t+1,b+1))
            data.append(str((goal+M-1)//M-tail))
    return ('\n'.join(data)+'\n').encode()

@lru_cache(None)
def ratio_floor(v,t):
    assert v>=t
    q=(v**S)//(t**S)
    k=q.bit_length()-1
    assert t**S<<k <=v**S <t**S<<(k+1)
    return k

def compile_source(tmp,stem):
    exe=Path(tmp)/stem
    subprocess.run(['clang++','-std=c++20','-O3','-fsanitize=undefined',
                    '-fno-sanitize-recover=all',str(HERE/(stem+'.cpp')),'-o',str(exe)],check=True)
    return exe

def main():
    if not __debug__:raise RuntimeError("assertions required")
    alternate='--direct' in sys.argv
    print('mode', 'descending ties, telescope, rational log' if alternate else 'ascending ties, splits, difference of logs')
    assert 21**5334*2**2135>3**16000
    print('b>=21: final integer test passed')
    with TemporaryDirectory() as tmp:
        exe=compile_source(tmp,'ramp')
        for b in range(5,21):
            buf=inputs(b,alternate)
            run=subprocess.run([exe,str(b)]+(['alt'] if alternate else []),
                               input=buf,capture_output=True,check=True)
            print(run.stderr.decode().strip(),flush=True)
            assert run.stderr.decode().strip().endswith(f'residual={len(run.stdout.splitlines())}')
            if b>=14:assert not run.stdout
            if run.stdout:
                print('residual sha256',sha256(run.stdout).hexdigest())
                finish(b,run.stdout,alternate)
    print('PASS. No remaining size or order.')
def finish(b,buf,alternate):
    from lift import finish_orders
    finish_orders(b,buf,alternate)
if __name__=='__main__':
    sys.path.insert(0,str(HERE))
    main()
