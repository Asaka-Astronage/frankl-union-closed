"""Reuse the repository's isomorph-free enumerator; replace its scoring callback."""
import json
import os
from pathlib import Path
import subprocess
import tempfile

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
BASE=ROOT/'two-point-avoidance/check_p2.c'
TOTAL=[(0,0),(0,0),(3,4),(14,45),(165,2271),(14480,1373701),(108281182,75965474236)]

SCORER=r"""
static uint64_t number[2][12];
static void record(uint64_t family, int stab)
{
    ++all_iso;
    all_labeled += factorial/stab;
    int members=pop(family), total_cost=0, misses[MAX_N], eligible=1, singletons=0;
    for(int i=0;i<n;++i) {
        int b=1<<i;
        misses[i]=pop(family & avoid_point[i]);
        if (!misses[i]) eligible=0;
        // Shift the lower endpoints by the subset-mask increment 2^i.
        total_cost += members-misses[i]+pop(((family&avoid_point[i])<<b)&family);
        singletons += (family & bit(b))!=0;
    }
    for(int e=0;e<=1;++e){
        int N=members+e, c=total_cost+e*singletons;
        uint64_t *v=number[e];
        v[0]++;
        int floorlog=31-__builtin_clz((unsigned)N);
        int sharp=N*(floorlog+2)-(1<<(floorlog+1));
        v[10]+=c<sharp;
        v[11]+=c==sharp;
        v[1]+=c<ceil_cost[N];
        v[2]+=(N==(1<<floorlog) && c==N*floorlog);
    }
    if(!eligible) return;
    eligible_labeled += factorial/stab;
    int best=999,best_w=999,best_dom=999, minmiss=members;
    for(int i=0;i<n;++i) if(misses[i]<minmiss) minmiss=misses[i];
    for(int i=0,p=0;i<n;++i) for(int j=i+1;j<n;++j,++p) {
        int a=4*pop(family&avoid_pair[p]);
        int w=a+2*abs(misses[i]-misses[j]);
        if(a<best) best=a;
        if(w<best_w) best_w=w;
        if((misses[i]==minmiss || misses[j]==minmiss) && w<best_dom) best_dom=w;
    }
    for(int e=0;e<=1;++e){
        int N=members+e;
        uint64_t *v=number[e];
        v[3]++;
        v[4]+=best+4*e>N;
        v[5]+=best+4*e==N;
        v[6]+=best_w+4*e>N;
        v[7]+=best_w+4*e==N;
        v[8]+=best_dom+4*e>N;
        v[9]+=best_dom+4*e==N;
    }
}
"""

def main():
    source=BASE.read_text()
    table=','.join(str((k**k-1).bit_length()) for k in range(65))
    begin=source.index('static void record')
    end=source.index('static void enumerate',begin)
    source=source[:begin]+f'static const int ceil_cost[65]={{{table}}};\n'+SCORER+source[end:]
    source=source[:source.index('    for (int m = 1; m <= top;')]+r"""
    for(int e=0;e<=1;++e){
        for(int j=0;j<12;++j) printf("%" PRIu64 " ",number[e][j]);
        puts("");
    }
    return 0;
}
"""
    out={}
    labels='all s1_bad s1_equal tau2 p2_bad p2_equal weighted_bad weighted_equal dominant_bad dominant_equal sharp_bad sharp_equal'.split()
    with tempfile.TemporaryDirectory(dir=OUT) as td:
        t=Path(td)
        (t/'scorer.c').write_text(source)
        env=dict(os.environ,TMPDIR=td,CLANG_MODULE_CACHE_PATH=td)
        subprocess.run(['cc','-O3','-std=c11',str(t/'scorer.c'),'-o',str(t/'scorer')],check=True,env=env)
        for n in range(2,7):
            lines=subprocess.check_output([str(t/'scorer'),str(n)],text=True).splitlines()
            iso,labeled,eligible=map(int,lines[0].split())
            assert (iso,labeled)==TOTAL[n]
            entry=dict(iso=iso,labeled=labeled,tau2_labeled=eligible)
            for e in range(2):
                entry[str(e)]=dict(zip(labels,map(int,lines[1+e].split()),strict=True))
            out[n]=entry
            print(n,entry['1'],flush=True)
    (OUT/'exact6.json').write_text(json.dumps(out,indent=1)+'\n')

if __name__=='__main__':
    main()
