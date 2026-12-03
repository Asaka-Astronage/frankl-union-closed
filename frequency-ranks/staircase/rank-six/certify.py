"""Build in the working directory and reproduce the two enumeration tables."""
import argparse
import os
import subprocess
from concurrent.futures import ThreadPoolExecutor
from math import comb
from pathlib import Path
from tempfile import TemporaryDirectory

from bounds import degree_cutoff, degrees

ROOT = Path(__file__).resolve().parent
PROFILE_HEADER = ('b s d_max d_after_star d_after_top hist_tested hist_open '
                  'hist_degree_pairs row_type_multisets sorted_profiles restoration_reps').split()
RESTORE_HEADER = ('b s stride offset depth inputs eliminated nodes_1 pass_1 nodes_2 '
                  'pass_2 nodes_3 pass_3 final_degree_pairs first_state').split()
# (depth, stride) in the deterministic order of detailed.cpp, starting at offset zero.
RESTORE = {(11,5):(2,1), (11,6):(3,1), (11,7):(1,1),
           (12,4):(2,1), (12,5):(2,20000)}


def intervals(numbers):
    pieces = []
    start = end = None
    for n in numbers:
        if end is not None and n!=end+1:
            pieces.append(str(start) if start==end else f'{start}-{end}')
            start = None
        if start is None:
            start = n
        end = n
    if start is not None:
        pieces.append(str(start) if start==end else f'{start}-{end}')
    return ','.join(pieces) or '-'


def build(work, env):
    for name, sources in [('profiles',['profiles.cpp']),
                          ('detailed',['detailed.cpp','marked.cpp'])]:
        subprocess.run([os.environ.get('CXX','c++'), '-O3', '-std=c++17',
                        *(str(ROOT/source) for source in sources), '-o', str(work/name)],
                       env=env,check=True)


def scan(work, b, s):
    high = degree_cutoff(b)
    delta = s*(s-1)-(s-2)*(1 << (s-1))-1
    star = [d for d in range(b,high+1) if (33+b)*d//b+1<=32+b+s*(d-b)+delta]
    ds = degrees(b,s)
    counts = [0]*6
    restoration = None
    if ds:
        raw = work/f'profiles-{b}-{s}'
        with raw.open('w') as out:
            subprocess.run([work/'profiles',str(b),str(s)],input=' '.join(map(str,ds)),
                           text=True,stdout=out,check=True)
        histograms = pairs = 0
        with raw.open() as inp:
            for line in inp:
                if line.startswith('hist '):
                    histograms += 1
                    pairs += len(line.split('|')[1].split())
                elif line.startswith('total '):
                    counts[:3]=map(int,line.split()[1:])
        assert counts[:3]==[comb(5+b,s), histograms, pairs]
        if histograms:
            options = RESTORE.get((b,s))
            args = [work/'detailed',str(b),str(s)]
            if options:
                depth,stride = options
                args.extend(map(str,(depth,stride,0)))
            with raw.open() as inp:
                lines = subprocess.check_output(args,stdin=inp,text=True).splitlines()
            detail_counts = list(map(int,lines[-1].split()))
            got, counts[3:] = detail_counts[0], detail_counts[1:]
            assert got==histograms and counts[-2]>=counts[-1]>=counts[3]>=histograms
            if options:
                nodes = [0]*6
                example = '-'
                for line in lines[:-1]:
                    parts = line.split()
                    if parts[0]=='first':
                        example=line.removeprefix('first ')
                    elif parts[0]=='profiles':
                        selected,eliminated = int(parts[1]),int(parts[3])
                    elif parts[0]=='pairs':
                        final_pairs = int(parts[1])
                    elif parts[0]=='level':
                        i = int(parts[1])-1
                        nodes[2*i:2*i+2] = int(parts[3]),int(parts[5])
                assert selected==(counts[-1]+stride-1)//stride
                if b==11 or (b,s)==(12,4):
                    assert selected==eliminated and final_pairs==0
                restoration = [b,s,stride,0,depth,selected,eliminated,*nodes,final_pairs,example]
    if b<=10:
        assert not counts[1]
    return [b,s,high,intervals(star),intervals(ds),*counts], restoration


def tsv(header, rows):
    return '\n'.join('\t'.join(map(str,row)) for row in [header,*sorted(rows)])+'\n'


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--scope',choices=['bound','open','all'],default='all')
    parser.add_argument('--jobs',type=int,choices=range(1,5),default=4)
    parser.add_argument('--write',action='store_true',help='regenerate both complete tables')
    args=parser.parse_args()
    if args.write and args.scope!='all':
        parser.error('--write requires --scope all')
    bs={'bound':(9,10,11),'open':(12,),'all':(9,10,11,12)}[args.scope]
    with TemporaryDirectory(prefix='.certificate-',dir=ROOT) as tmp:
        work=Path(tmp)
        build(work,{**os.environ,'TMPDIR':tmp})
        tasks=[(b,s) for b in bs for s in range(1,b+1)]
        heavy=[(11,6),(12,8),(12,7),(12,6),(11,5),(12,5)]
        tasks.sort(key=lambda t:heavy.index(t) if t in heavy else len(heavy))
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            results=list(pool.map(lambda t:scan(work,*t),tasks))
    for path,header,rows in [('profiles.tsv',PROFILE_HEADER,[x for x,_ in results]),
                             ('restoration.tsv',RESTORE_HEADER,[x for _,x in results if x])]:
        result=tsv(header,rows)
        file=ROOT/path
        if args.write:
            file.write_text(result)
        else:
            lines=file.read_text().splitlines()
            wanted=[lines[0],*(l for l in lines[1:] if int(l.split('\t',1)[0]) in bs)]
            if result!='\n'.join(wanted)+'\n':
                raise ValueError(f'{path} differs\n{result}')
        print(f'{path}: {len(rows)} rows verified')


if __name__=='__main__':
    main()
