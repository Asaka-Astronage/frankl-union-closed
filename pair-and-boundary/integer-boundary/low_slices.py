"""Candidate singleton-free low slices of a sparse seven-point extremizer."""
from pathlib import Path
import os
import subprocess
import tempfile
root=Path(__file__).resolve().parent
src=(Path(__file__).resolve().parents[2] / 'two-point-avoidance/check_p2.c').read_text()
record=r"""
static int B(int m) {if(!m)return 0; int k=31-__builtin_clz((unsigned)m);return (k+2)*m-(2<<k);}
static int cap[65];
static void record(uint64_t f,int order) {
    for(int i=0;i<n;i++)if(f&bit(1<<i))return;
    int b=pop(f)+1;
    if(cap[b]<0)return;
    int c=0;
    for(int i=0;i<n;i++) {int t=1<<i;c+=b-1-pop(f&avoid_point[i])+pop(((f&avoid_point[i])<<t)&f);}
    if(c-B(b)>cap[b])return;
    printf("%" PRIu64 " %d %d\n",f+1,b,c);
}
"""
src=src[:src.index('static void record')]+record+src[src.index('static void enumerate'):]
pos=src.index('    uint64_t eligible = bit(top)')
src=src[:pos]+"""
    for(int b=0;b<=64;b++){
        cap[b]=-1;
        for(int N=2;N<64;N++){
            int a=N-b;if(a<1 || b<1)continue;
            int v=(6*B(N))/7-B(a)-B(b);
            if(v>cap[b])cap[b]=v;
        }
    }
"""+src[pos:]
src=src[:src.index('    printf("%" PRIu64 " %" PRIu64 " %" PRIu64')]+ '    return 0;\n}\n'
with tempfile.TemporaryDirectory(dir=root) as td:
    c=Path(td)/'score.c'
    exe=Path(td)/'score'
    c.write_text(src)
    subprocess.run(['cc','-O3',str(c),'-o',str(exe)],env=dict(os.environ,TMPDIR=td,CLANG_MODULE_CACHE_PATH=td),check=True)
    for n in range(2,7):
        with (root/f'low_slices{n}.txt').open('w') as out:subprocess.run([str(exe),str(n)],stdout=out,check=True)
