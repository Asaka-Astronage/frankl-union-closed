"""Score every exact-support union-closed family, using the archived orbit traversal."""
import json
import os
import subprocess
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[3]
BASE = Path(__file__).resolve().parents[2] / 'two-point-avoidance/check_p2.c'
REFERENCE = HERE / 'exact6.json'
LABELS = 'classes twin_free below_half weighted_families weighted_pairs contraction_pairs plain_pairs tiny_pair_at_cap sharp_s1_fail split_bound_fail twin_free_sparse twin_free_sparse_L4_fail visible_cap_plain_pairs weighted_hidden_conditional_above_global singleton_joint_weighted_pairs singleton_joint_below_half'.split()

CALLBACK = r"""
static uint64_t tally[2][16];
static void record(uint64_t family, int stab) {
    ++all_iso;
    all_labeled += factorial/stab;
    int size=pop(family), d[MAX_N], edges=0, weight=0, singleton=0, maxd=0;
    int twins=0, pair00[MAX_PAIRS], pair11[MAX_PAIRS];
    for (int i=0;i<n;++i) {
        int b=1<<i;
        d[i]=size-pop(family & avoid_point[i]);
        weight+=d[i];
        if (d[i]>maxd) maxd=d[i];
        singleton+=!!(family&bit(b));
        edges+=pop(((family&avoid_point[i])<<b)&family);
    }
    int joint[MAX_N][MAX_N]={0};
    for (int i=0,p=0;i<n;++i) for(int j=i+1;j<n;++j,++p) {
        pair00[p]=pop(family&avoid_pair[p]);
        pair11[p]=pair00[p]+d[i]+d[j]-size;
        joint[i][j]=joint[j][i]=pair11[p];
        twins |= d[i]+d[j]==2*pair11[p];
    }
    int best_neighbor[MAX_N], first_count[MAX_N], second_count[MAX_N];
    for (int i=0;i<n;++i) {
        int best=-1, first=0, second=0;
        for(int j=0;j<n;++j) if(i!=j) {
            const int value=joint[i][j];
            if(value>first) {second=first; first=value; best=j;}
            else if(value>second) second=value;
        }
        best_neighbor[i]=best; first_count[i]=first; second_count[i]=second;
    }
    for(int e=0;e<2;++e) {
        int N=size+e, E=edges+e*singleton, k=31-__builtin_clz((unsigned)N);
        int sparse=2*N<(1<<n);
        int B=(k+2)*N-(1<<(k+1));
        uint64_t *t=tally[e];
        ++t[0]; t[1]+=!twins; t[2]+=2*maxd<N; t[8]+=weight+E<B;
        t[10]+=!twins && sparse;
        int squares=0;
        for(int i=0;i<n;++i) squares+=(N-2*d[i])*(N-2*d[i]);
        // L4 iff 2*N^2 log2(N) >= n*N^2+2*N*E - squares.
        t[11]+=!twins && sparse && n*N*N+2*N*E-squares>logfloor[N];
        int any=0;
        for(int i=0,p=0;i<n;++i) for(int j=i+1;j<n;++j,++p) {
            int a=pair00[p]+e, z=pair11[p], b=d[i]-z, c=d[j]-z;
            int plain=4*a<=N, weighted=4*a+2*abs(d[i]-d[j])<=N;
            any |= weighted; t[4]+=weighted;
            t[5]+=weighted && z<d[i] && z<d[j];
            t[6]+=plain; t[7]+=plain && 10000*maxd<=3851*N;
            t[12]+=plain && 10000*d[i]<=3851*N && 10000*d[j]<=3851*N;
            int hi=(best_neighbor[i]==j?second_count[i]:first_count[i]);
            int hj=(best_neighbor[j]==i?second_count[j]:first_count[j]);
            t[13]+=weighted && (hi*N>d[i]*maxd || hj*N>d[j]*maxd);
            t[14]+=weighted && z==1;
            t[15]+=weighted && z==1 && 2*maxd<N;
            int bound=harper[a]+harper[b]+harper[c]+harper[z]
                      +min2(a,b)+min2(a,c)+min2(b,z)+min2(c,z);
            t[9]+=E>bound;
        }
        t[3]+=any;
    }
}
"""

def main():
    ref = json.loads(REFERENCE.read_text())
    core = BASE.read_text()
    tables = {'logfloor': [(N**(2*N*N)).bit_length()-1 for N in range(65)],
              'harper': [sum(i.bit_count() for i in range(N)) for N in range(65)]}
    header = ''.join(f'static const int {key}[65]={{'+','.join(map(str, vals))+'};\n'
                     for key, vals in tables.items())
    start = core.index('static void record')
    end = core.index('static void enumerate', start)
    source = (core[:start]+header+'static int min2(int a,int b){return a<b?a:b;}\n'
              +CALLBACK+core[end:])
    source = source[:source.index('    for (int m = 1; m <= top;')]+r"""
    for(int e=0;e<2;++e) {
        for(int j=0;j<16;++j) printf("%" PRIu64 " ",tally[e][j]);
        puts("");
    }
    return 0;
}
"""
    out = {}
    with tempfile.TemporaryDirectory(dir=HERE) as temp:
        path = Path(temp)
        (path/'score.c').write_text(source)
        env = dict(os.environ, TMPDIR=temp, CLANG_MODULE_CACHE_PATH=temp)
        subprocess.run(['cc','-O3','-std=c11',str(path/'score.c'),'-o',str(path/'score')],env=env,check=True)
        for n in range(2,7):
            lines = subprocess.check_output([str(path/'score'),str(n)],text=True).splitlines()
            iso, labelled, _ = map(int, lines[0].split())
            assert (iso, labelled)==(ref[str(n)]['iso'],ref[str(n)]['labeled'])
            out[n] = {'labelled_per_convention':labelled}
            for e in (0,1):
                row = dict(zip(LABELS,map(int,lines[1+e].split()),strict=True))
                assert row['classes']==iso and not row['split_bound_fail']
                out[n][str(e)] = row
            print(n, out[n]['1'], flush=True)
    (HERE/'enumeration.json').write_text(json.dumps(out,indent=2)+'\n')

if __name__=='__main__':
    main()
