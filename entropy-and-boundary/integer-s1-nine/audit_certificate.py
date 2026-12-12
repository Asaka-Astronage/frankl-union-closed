"""Assemble coverage ledgers. Reject a missing shard, case, open index or retry."""
import json
from pathlib import Path

def indices(stem):
    vals=list(map(int,Path(stem+'.open').read_text().split()))
    assert len(vals)==len(set(vals))
    return set(vals)

def shard(stem,lo,hi):
    lines=Path(stem+'.log').read_text().splitlines()
    rows=[list(map(int,l.split())) for l in lines[1:-1]]
    assert len(rows)==36 and [r[2] for r in rows]==list(range(36))
    assert all(r[:2]==[lo,hi] and r[3]==36 and r[4]==len(range(r[2],183231,36)) for r in rows)
    totals=[sum(r[j] for r in rows) for j in range(4,11)]
    assert lines[-1]=='totals '+' '.join(map(str,totals))
    opened=indices(stem)
    assert all(0<=i<183231 for i in opened)
    assert all(sum(i%36==r[2] for i in opened)==r[6] for r in rows)
    return opened,totals[3]

def retry(stem,parents,lo,hi,kind):
    seen=set();left=set();nodes=0
    for l in Path(stem+'.log').read_text().splitlines():
        v=l.split();i=int(v[0]);assert i not in seen and list(map(int,v[1:3]))==[lo,hi];seen.add(i)
        if kind=='orders':
            assert v[3:6]==['0','1','1']
            open_=int(v[7]);nodes+=int(v[8])
        else:
            assert v[3:5]==['templates','1']
            open_=int(v[v.index('unfinished')+1]);nodes+=int(v[v.index('nodes')+1])
        assert open_ in (0,1)
        if open_:left.add(i)
    assert seen==parents and left==indices(stem)
    return left,nodes

def initial_templates(stem,count,lo,hi):
    s=Path(stem+'.log').read_text().split()
    assert list(map(int,s[:2]))==[lo,hi] and int(s[s.index('templates')+1])==count
    left=indices(stem)
    assert len(left)==int(s[s.index('unfinished')+1]) and all(0<=i<count for i in left)
    return left,int(s[s.index('nodes')+1])

def lineage(stems,lo,hi,kind,count=None):
    if kind=='orders':left,visits=shard(stems[0],lo,hi)
    else:left,visits=initial_templates(stems[0],count,lo,hi)
    layers=[[stems[0],len(left),visits]]
    for s in stems[1:]:
        left,visits=retry(s,left,lo,hi,kind)
        layers.append([s,len(left),visits])
    return left,layers

def main():
    out={}
    for lo in (1,2,4,8,16,32):
        hi=2*lo-1;stems=[f'cert_{lo}_{hi}_10000_tight']
        if lo==32:stems.append('cert_lower_final')
        left,layers=lineage(stems,lo,hi,'orders');assert not left;out[f'{lo}-{hi}']=layers
    left,layers=lineage(['cert_64_127_10000','cert_full_retry','cert_full_deep','cert_full_tight','cert_full_strong','cert_full_last'],64,127,'orders')
    assert left=={0,1};out['64-127 orders']=layers
    left,layers=lineage(['pairs_full','pairs_full_retry','pairs_full_deep'],64,127,'pairs',1180488)
    assert not left;out['64-127 order 0']=layers
    left,layers=lineage(['joint_1','joint_1_retry','joint_1_deep','joint_1_last'],64,127,'joint',42486)
    assert not left;out['64-127 order 1']=layers
    for lo in (1,2,4,8,16,32,64):
        hi=2*lo-1;stems=[f'cert_{lo}_{hi}_{50000 if lo<64 else 40000}_pure3']
        if lo==64:stems.append('cert_pure_retry')
        left,layers=lineage(stems,lo,hi,'orders');assert not left;out[f'pure {lo}-{hi}']=layers
    print(json.dumps(out,indent=1))
if __name__=='__main__':main()
