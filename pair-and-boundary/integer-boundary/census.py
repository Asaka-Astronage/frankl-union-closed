"""Extract exact orbit representatives using the Wave 1 canonical enumerator."""
import json
import os
import subprocess
import tempfile
from pathlib import Path

here = Path(__file__).resolve().parent
base = Path(__file__).resolve().parents[2] / 'two-point-avoidance/check_p2.c'
source = base.read_text()
callback = r"""
static void record(uint64_t family,int order) {
    all_iso++;
    all_labeled+=factorial/order;
    int N=pop(family), C=0, singles=0;
    for(int i=0;i<n;i++){
        int b=1<<i;
        C+=N-pop(family&avoid_point[i])+pop(((family&avoid_point[i])<<b)&family);
        singles+=!!(family&bit(b));
    }
    for(int e=0;e<=1;e++){
        int m=N+e,k=31-__builtin_clz((unsigned)m);
        int slack=C+e*singles-(k+2)*m+(1<<(k+1));
        if(n<=5 || slack<=0) printf("%" PRIu64 " %d %d\n",family+e,slack,order);
    }
}
"""
source = source[:source.index('static void record')]+callback+source[source.index('static void enumerate'):]
source = source[:source.index('    for (int m = 1; m <= top;')]+ '    return 0;\n}\n'
with tempfile.TemporaryDirectory(dir=here) as td:
    cfile = Path(td)/'run.c'
    exe = Path(td)/'run'
    cfile.write_text(source)
    subprocess.run(['cc','-O3',str(cfile),'-o',str(exe)],check=True,
                   env=dict(os.environ,TMPDIR=td,CLANG_MODULE_CACHE_PATH=td))
    for n in range(2,7):
        lines = subprocess.check_output([str(exe),str(n)],text=True).splitlines()
        total = list(map(int,lines.pop().split()))
        assert total[:2] == {2:[3,4],3:[14,45],4:[165,2271],5:[14480,1373701],6:[108281182,75965474236]}[n]
        rows = [list(map(int,line.split())) for line in lines]
        data = dict(n=n,orbit_count=total[0],labelled_count=total[1],rows=rows)
        (here/f'census{n}.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
        print(n,total,len(rows),flush=True)
