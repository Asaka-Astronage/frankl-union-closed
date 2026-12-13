"""Validate full partition coverage from logs and reconstruct each printed
sharp example via physical generator unions, independently of the filters.
Python 3 standard library.  No mathematical conclusion from a partial run.
"""
from pathlib import Path
import sys
from fractions import Fraction as Q
folder=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent
def need(t):
    if not t:raise ArithmeticError('failed check')
def sharp(line):
    left,values=line.split('partners')
    args={k:int(v) for k,v in (q.split('=') for q in left.split()[1:])}
    masks=[args['pivot']]+[int(x) for x in values.split()]
    need(len(masks)==len(set(masks)) and all(0<v<512 for v in masks))
    gens=[sum(1<<j for j,v in enumerate(masks) if v>>i&1) for i in range(9)]
    need(min(gens)>0)
    F={0}
    for g in gens:F|={g|t for t in F}
    N=len(F)
    need(N==args['N']==257 and sum(not(t&1) for t in F)==args['a'])
    degrees=[sum(t>>i&1 for t in F) for i in range(len(masks))]
    need(max(degrees)==degrees[0] and args['a']>1)
    D=min(Q(2*sum(not((1|(1<<i))&t) for t in F)+abs(degrees[i]-degrees[0]),2*N) for i in range(1,len(masks)))
    need(D==Q(64,257) and args['score']==1)
expected={
    'first9': (1, 652571054, 98941608946, 652571053, 1749436957, 277237, 0),
    'rest9_0': (5159350, 1058217226, 159256528854, 1053057876, 4147102922, 225444, 13),
    'rest9_1': (5159351, 1917207689, 291608062832, 1912048338, 5503862239, 337909, 252),
    'rest9_2': (5159350, 1100264828, 165039520209, 1095105478, 3975484292, 239513, 246),
    'audit9_0': (4054771, 1418101626, 212359824102, 1414046855, 24509250477, 409466, 9),
    'audit9_1': (4054771, 2247744840, 314727478923, 2243690069, 31397864644, 554370, 249),
    'audit9_2': (4054771, 669921859, 94815892239, 665867088, 9834888412, 58124, 253),
}
def read(name,mod,rem,start,end):
    lines=(folder/(name+'.log')).read_text().splitlines()
    need(lines[-1]==f'DONE k=9 mod={mod} rem={rem} range=[{start},{end})')
    data=dict(x.split('=') for x in lines[-2].split())
    fields='processed nodes attempts steps pivots eq tight violations unfair nonboolean'
    values=tuple(int(data[k]) for k in fields.split())
    if name in expected:need(values[:7]==expected[name])
    need(values[0]==len(range(start+(rem-start)%mod,end,mod)))
    need(values[1]==values[0]+values[3] and values[-3:]==(0,0,0))
    records=[x for x in lines if x.startswith('record')]
    need(len(records)==min(values[6],3))
    for x in records:sharp(x)
    print(name,*values)
    return values
def run(audit):
    print('name processed nodes attempts steps pivots eq tight violations unfair nonboolean')
    if audit:
        n=12164313
        parts=[read('audit9_'+str(i),3,i,0,n) for i in range(3)]
    else:
        n=15478052
        parts=[read('first9',1,0,0,1)]+[read('rest9_'+str(i),3,i,1,n) for i in range(3)]
    out=tuple(map(sum,zip(*parts)))
    need(out[0]==n and out[6]>0 and out[5]>0)
    print('alternate9' if audit else 'original9',*out)
    return out
if __name__=='__main__':
    run(False)
    if '--both' in sys.argv:run(True)
    print('All requested checks passed.')
