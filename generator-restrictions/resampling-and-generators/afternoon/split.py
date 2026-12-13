"""Note 69. Run the weighted half test with certified lower bounds."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
import sys,re
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT))
from height3 import F,lo2,hi2,log_bounds

def floor(x):
    return x.numerator//x.denominator
def ceil(x):
    return -floor(-x)
def logs(N,bits):
    s=1<<bits
    table=[(0,0),(0,0)]
    for a in range(2,N+1):
        L,H=log_bounds(a)
        table.append((floor(L*s*a/hi2),ceil(H*s*a/lo2)))
    return table

def prepare(N,bits,targets):
    table=logs(N,bits)
    lines=[str(N)]+[f'{i} {j}' for i,j in table[1:]]
    lines.extend(f'{k} {v}' for k,v in targets)
    return ('\n'.join(lines)+'\n').encode()

def compile_cpp(tmp,ubsan):
    exe=Path(tmp)/'split'
    run(['clang++','-O3','-std=c++20']+
        (['-fsanitize=undefined','-fno-sanitize-recover=all'] if ubsan else [])+
        [str(ROOT/'split.cpp'),'-o',str(exe)],check=True)
    return exe

def execute(exe,N,bits,targets,mode,show=False):
    result=run([str(exe),str(mode)]+(['rows'] if show else []),
               input=prepare(N,bits,targets),capture_output=True)
    if result.returncode:
        print(result.stderr.decode())
        result.check_returncode()
    lines=result.stderr.decode().splitlines()
    assert len(lines)==len(targets)
    counts={}
    for (b,t),line in zip(targets,lines):
        m=re.fullmatch(r'N=(\d+) D=(\d+) visits=(\d+) steps=(\d+) depth=(\d+) cube=(\d+) other=(\d+)',line)
        assert m and int(m[1])==b
        counts[b]=(int(m[6]),int(m[7]))
        print(line,flush=True)
    return counts,result.stdout

def main():
    mode=1 if '--direct' in sys.argv else 2 if '--reverse' in sys.argv else 0
    N=21 if mode==1 else 32
    bits=[30,28,29][mode]
    table=logs(N,bits)
    targets=[(a,1+ceil(F(a*table[a][1],2))) for a in range(2,N+1)]
    print('mode',mode,'size through',N,'log scale 2^',bits,'UBSan',mode==1,flush=True)
    with TemporaryDirectory() as tmp:
        counts,buf=execute(compile_cpp(tmp,mode==1),N,bits,targets,mode)
    assert not buf
    for a in range(2,N+1):
        assert counts[a]==(int((a&(a-1))==0),0), (a,counts[a])
    print('PASS. Equality only for cubes after omitting constant and duplicate columns.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    main()
