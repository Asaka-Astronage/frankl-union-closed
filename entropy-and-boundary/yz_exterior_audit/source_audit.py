from pathlib import Path
import hashlib, json, re
from collections import deque
anc = Path('upstream/anc')
idx = json.loads((anc/'proof/records.json').read_text())
rec = {k:v for file in (anc/'proof').glob('records-*.json') for k,v in json.loads(file.read_text()).items()}
assert set(rec)==set(idx['records'])
manifest=json.loads((anc/'checksums.json').read_text())
assert all(hashlib.sha256((anc.parent/n).read_bytes()).hexdigest()==h for n,h in manifest.items())
print('verified manifest entries',len(manifest))
labels = dict(idx['supplementary_records'], **{f'B{i}':k for i,k in enumerate(idx['appendix_records'],1)})
for tag,k in labels.items():
    v=rec[k]
    Path('records',tag+'.txt').write_text('\n\n'.join(str(v[f]) for f in v))
print('record fields',rec[labels['S1']].keys())
def closure(root):
    parent={root:None}
    todo=deque([root])
    while todo:
        k=todo.popleft()
        for child in rec[k]['references']:
            if child not in parent:
                parent[child]=k
                todo.append(child)
    return parent
parents={label:closure(k) for label,k in labels.items()}
missing={}
for k,v in rec.items():
    for n in re.findall(r'(?:computation/)([a-zA-Z0-9_.-]+\.(?:py|log))\b',json.dumps(v)):
        if not (Path('replay_run/computation')/n).exists():
            missing.setdefault(n,set()).add(k)
print('records',len(rec),'root reachability',len(set().union(*parents.values())))
for name,starts in sorted(missing.items()):
    print('absent',name,','.join(sorted(starts)))
for k in ['247b832feaf7eb42','32fab3b739801756','a1b073c2968bc005']:
    missing[k]={k}
for name,starts in sorted(missing.items()):
    paths=[]
    for label,tree in parents.items():
        for k in sorted(starts & tree.keys()):
            p=[k]
            while tree[p[-1]]: p.append(tree[p[-1]])
            paths.append([label,*reversed(p)])
    if paths:
        print('reachable',name,'shortest',min(paths,key=len),'roots',','.join(dict.fromkeys(p[0] for p in paths)))
# TeX-escaped underscores are common inside the proofs.
catalog=json.loads((anc/'data/index.json').read_text())
available={f.name for f in Path('replay_run').rglob('*.py')}
absent={}
for k,v in rec.items():
    body=(v['statement']+'\n'+v['proof']).replace(r'\_', '_')
    for n in re.findall(r'[a-zA-Z0-9_./-]+\.py\b',body):
        if Path(n).name not in available:absent.setdefault(n,set()).add(k)
assert len(absent)==8
for k in ['247b832feaf7eb42','32fab3b739801756','a1b073c2968bc005']:
    s=rec[k]['proof']
    n,digest=re.search(r'(computation/[\w.-]+\.log)\}[^\n]{0,70}?([0-9a-f]{64})',s).groups()
    actual=catalog['historical.log'][n]['sha256']
    assert actual==hashlib.sha256((Path('replay_run')/n).read_bytes()).hexdigest()!=digest
    print('hash mismatch',k,n,digest,actual)
    absent[n]={k}
report={}
for name,ids in absent.items():
    rows={}
    for label,parent in parents.items():
        paths=[]
        for k in ids & parent.keys():
            p=[k]
            while parent[p[-1]]:p.append(parent[p[-1]])
            paths.append(list(reversed(p)))
        if paths:rows[label]=min(paths,key=len)
    report[name]=rows
    print('dependency',name,'direct',','.join(sorted(ids)),'B roots',[k for k in rows if k[0]=='B'],'shortest',min(rows.values(),key=len))
Path('logs/citation-paths.json').write_text(json.dumps(report,indent=2))
# Enumerate dynamic input construction of sub54_38840_raw_audit.py.
raw='computation/sub54_38840_raw_'
import ast
code=ast.parse((Path('replay_run')/(raw+'audit.py')).read_text())
parts=ast.literal_eval(next(n.value for n in code.body if isinstance(n,ast.Assign) and n.targets[0].id=='PARTS'))
needed=['computation/sub54_higher_three_38840_thread_'+b+'.log' for b in ('ledger','early_lower','early_upper')]
for profile,parts1 in parts.items():
    tags=[tag for _,ls in parts1 for tag in ls]+['joint_'+profile,'channel_'+profile,('fit_' if profile in ('low','bridge') else 'common_')+profile]
    needed.extend(raw+t+'.log' for t in tags)
needed.extend(raw+'bare_'+t+'.log' for t in ('low','middle','tail'))
for n in needed:
    print('raw audit input',n,'present' if (Path('replay_run')/n).exists() else 'absent')
print('raw audit needed',len(needed),'absent',sum(not (Path('replay_run')/n).exists() for n in needed))
