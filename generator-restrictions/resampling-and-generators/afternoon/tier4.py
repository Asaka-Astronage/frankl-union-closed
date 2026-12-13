"""Note 52. D=4 verification. Use python3 -IB tier4.py [--direct].
Requires the scripts and C++ sources of Notes 50, 51, 52 in this directory.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha256
from collections import Counter
import subprocess, sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from six import get,test,cover,finish
from tier5 import data
import three

def logarithms():
    entries=[]
    for x in range(1,65):
        xpower=x**32768
        a=xpower.bit_length()-1
        b=a+int((1<<a)<xpower)
        assert (1<<a)<=xpower<=(1<<b) and b<=6*32768
        entries.append(f'{a} {b}\n')
    return ''.join(entries).encode()

def compile_cpp(tmp,name):
    target=Path(tmp)/name
    subprocess.run(['clang++','-std=c++20','-O3','-fsanitize=undefined',
                    '-fno-sanitize-recover=all',str(HERE/(name+'.cpp')),'-o',str(target)],check=True)
    return target

def main():
    if not __debug__:raise RuntimeError('assertions required')
    direct='--direct' in sys.argv
    print('mode','additional row checks' if direct else 'union of masks',flush=True)
    logs=logarithms()
    with TemporaryDirectory() as tmp:
        tier,wt,expand=(compile_cpp(tmp,name) for name in ['tier','wt','expand'])
        def stage(name,cmd,table):
            z=subprocess.run(cmd,input=table,check=True,capture_output=True)
            print(name,z.stderr.decode().strip())
            print('sha256',sha256(z.stdout).hexdigest(),flush=True)
            return z.stdout
        left=stage('initial',[tier,'4']+(['direct'] if direct else []),data())
        left=stage('weighted core',[wt],logs+left)
        left=stage('actual points',[expand,'4'],left)
        left=stage('weighted full',[wt],logs+left)
    tags=Counter()
    last=set()
    for line in left.decode().splitlines():
        code,u,j,l,w=line.split()
        P=int(code,16)
        S,H=get(P)
        assert len(H)==int(l)==int(u,16).bit_count()
        assert P==sum(1<<y for y in frozenset.union(*S))
        assert int(j,16)==sum(1<<y for y in frozenset.union(*S) if y.bit_count()==4)
        assert max(y.bit_count() for y in frozenset.union(*S))==4
        # Verify the entire correspondence with unused-generator sets.
        check={sum(1<<i for i,s in enumerate(S) if not s<=r) for r in H}
        assert sum(1<<x for x in check)==int(u,16)
        t=test(S,H)
        if t=='unresolved':
            if cover(S,H):t='local'
            elif finish(S,H):t='multiple'
            else:
                assert code in three.certs and code not in last
                d,L=three.verify(code)
                print('mixed',code,'l',l,'d',d,'common multiplier',L)
                t='mixed'
                last.add(code)
        tags[t]+=1
    assert last==set(three.certs)
    assert sum(tags.values())==10278
    print('integer checks',sorted(tags.items()))
    print('D=4 complete. No unverified case.')
if __name__=='__main__':main()
