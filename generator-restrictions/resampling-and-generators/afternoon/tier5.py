"""Note 51, exact verification for D=5. Use python3 -IB tier5.py [--direct]."""
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha256
from math import comb
import subprocess, sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from six import cutoffs, get, weighted
from itertools import permutations,product,combinations

def bases():
 for k in range(7):
    singles=sum(1<<(1<<x) for x in range(k))
    edges=[(1<<a)|(1<<b) for a,b in combinations(range(6),2) if b>=k]
    tr=[tuple(1<<sum(1<<p[i] for i in range(6) if j>>i&1) for j in edges)
        for u,v in product(permutations(range(k)),permutations(range(k,6))) for p in (u+v,)]
    seen=set()
    for m in range(1<<len(edges)):
        if m in seen:continue
        ids=tuple(i for i in range(len(edges)) if m>>i&1)
        orbit={sum(p[i] for i in ids) for p in tr}
        seen.update(sum(1<<i for i,j in enumerate(edges) if code>>j&1) for code in orbit)
        yield singles|min(orbit),720*len(orbit)//len(tr)
    assert len(seen)==1<<len(edges)

def table():
    for l in range(1,65):
        for n in range(1,9):
            for A in range(33):
                v=next((b for b in range(1,65) if l>=A and b**(l-A)>=n**l),65)
                assert v==65 or (l>=A and v**(l-A)>=n**l)
                yield str(v)

def data():
    z=list(bases())
    total=sum(comb(6,k)*2**(15-comb(k,2)) for k in range(7))
    assert len(z)==1543 and sum(w for code,w in z)==total
    print('base orbits',len(z),'labelled',total)
    return (' '.join(map(str,cutoffs()))+'\n'+' '.join(table())+'\n'+
            ''.join(f'{code:x} {w}\n' for code,w in z)).encode()

def main():
    if not __debug__:raise RuntimeError('assertions required')
    direct='--direct' in sys.argv
    print('mode', 'additional row checks' if direct else 'union of masks')
    inp=data()
    with TemporaryDirectory() as tmp:
        exe=Path(tmp)/'tier'
        src=Path(__file__).resolve().with_name('tier.cpp')
        subprocess.run(['clang++','-std=c++20','-O3','-fsanitize=undefined',
                        '-fno-sanitize-recover=all',str(src),'-o',str(exe)],check=True)
        z=subprocess.run([str(exe),'5']+(['direct'] if direct else []),
                         input=inp,capture_output=True,check=True)
    print(z.stderr.decode().strip())
    print('SHA256',sha256(z.stdout).hexdigest())
    count=forced=0
    for line in z.stdout.decode().splitlines():
        pp,uu,jj,l,w=line.split()
        p,u,j=int(pp,16),int(uu,16),int(jj,16)
        assert j and (u&j)==j and u.bit_count()==int(l)
        choices=[x for x in range(1,63) if j>>x&1]
        assert all(x.bit_count()==5 for x in choices)
        mandatory=p&j
        forced+=int(bool(mandatory))
        cases=[p] if mandatory else [p|1<<x for x in choices]
        for P in cases:
            S,H=get(P)
            assert len(H)==int(l)
            q={x:sum(x not in row for row in H) for x in frozenset.union(*S)}
            assert min(q.values())==2 and weighted(H,q,len(H)),line
            count+=1
    assert count==138
    print('rows with mandatory D=5',forced)
    print('weighted tests passed',count,'left 0')
if __name__=='__main__':main()
