"""Note 53. D=3 verification. Use python3 -IB tier3.py [--direct].
Only Python's standard library, clang++ and local files are used.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha256
from collections import Counter
import subprocess, sys, json
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from six import get,test,cover,finish
from tier5 import data
from tier4 import logarithms,compile_cpp
import three,fiber

def certificates():
    mixed={}
    for row in (HERE/'mix3.jsonl').read_text().splitlines():
        code,pairs,local=json.loads(row)
        assert code not in mixed and code not in fiber.cases and (pairs or local)
        assert all(0<=i<j<6 for i,j in pairs)
        assert all(isinstance(k,int) and k>0 for _,_,k in local)
        mixed[code]=pairs,local
    assert len(mixed)==29
    return mixed

def main():
    if not __debug__:raise RuntimeError('assertions required')
    direct='--direct' in sys.argv
    print('mode','additional row checks' if direct else 'union of masks',flush=True)
    logs=logarithms()
    with TemporaryDirectory() as tmp:
        tier,wt,expand3=(compile_cpp(tmp,name) for name in ['tier','wt','expand3'])
        def stage(name,cmd,table):
            z=subprocess.run(cmd,input=table,check=True,capture_output=True)
            print(name,z.stderr.decode().strip())
            print('sha256',sha256(z.stdout).hexdigest(),flush=True)
            return z.stdout
        left=stage('initial',[tier,'3']+(['direct'] if direct else []),data())
        left=stage('weighted core',[wt],logs+left)
        left=stage('restore and prune',[expand3],logs+left)
    special=certificates()
    three.certs.update(special)
    tags=Counter()
    last=set()
    for line in left.decode().splitlines():
        code,u,j,l,w=line.split()
        P=int(code,16)
        S,H=get(P)
        X=frozenset.union(*S)
        assert len(H)==int(l)==int(u,16).bit_count()
        assert P==sum(1<<y for y in X)
        assert int(j,16)==sum(1<<y for y in X if y.bit_count()==3)
        assert max(y.bit_count() for y in X)==3
        unused={sum(1<<i for i,s in enumerate(S) if not s<=r) for r in H}
        assert sum(1<<x for x in unused)==int(u,16)
        t=test(S,H)
        if t=='unresolved':
            if cover(S,H):t='local'
            elif finish(S,H):t='multiple'
            else:
                assert code not in last
                last.add(code)
                if code in special:
                    d,L=three.verify(code)
                    t='mixed'
                    print(t,code,'l',l,'d',d,'common multiplier',L)
                else:
                    assert code in fiber.cases,code
                    size,score,multiplier=fiber.verify(code)
                    t='fiber'
                    print(t,code,'l',size,'score',score,'multiplier',multiplier)
        tags[t]+=1
    assert last==set(special)|set(fiber.cases)
    assert sum(tags.values())==144102
    print('integer checks',sorted(tags.items()))
    print('D=3 complete. No unverified case.')
if __name__=='__main__':main()
