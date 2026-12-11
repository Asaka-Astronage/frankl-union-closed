"""Hash both replay series, compare actual argv with the manifest, and report input files."""
from pathlib import Path
import json,hashlib,sys
from collections import Counter
import importlib.util
root=Path('replay_run')
spec=importlib.util.spec_from_file_location('source_replay',root/'replay.py')
driver=importlib.util.module_from_spec(spec);spec.loader.exec_module(driver)
selector=Path('logs/trace-directory.txt')
folder=Path(selector.read_text().strip()) if selector.exists() else Path('logs/traces')
trace=[json.loads(p.read_text()) for p in folder.glob('*.json')]
children=[(argv,reads) for argv,reads in trace if 'computation/' in argv[0]]
commands=Counter((Path(a[0]).name,*a[1:]) for a,_ in children)
expected=Counter(tuple(cmd) for cmds in driver.groups.values() for cmd in cmds)
# Four original entry points replace sys.argv to dispatch to late.main().
for cmd in list(expected-commands):
    assert cmd[0]=='max2_38880_low_fit_probe.py'
    translated=(cmd[0],cmd[1],'max2_38880_low_fit_low.json',cmd[2],*(('max2_38880_low_fit_low_rows.json',) if cmd[1]=='band' else ()),*cmd[6:])
    assert commands[translated]==1
    commands[translated]-=1;commands[cmd]+=1
assert commands==expected,(expected-commands,commands-expected)
open_inputs=set(f for _,reads in children for f in reads)
assert not any(f.endswith('.log') for f in open_inputs)
dependency={str(' '.join([Path(argv[0]).name,*argv[1:]])):reads for argv,reads in children}
Path('logs/runtime-inputs.json').write_text(json.dumps(dict(sorted(dependency.items())),indent=2))
print('child processes',len(children),'driver processes',len(trace)-len(children),'unique calculation inputs',dict(Counter(Path(f).suffix for f in open_inputs)))
for name,cmds in driver.groups.items():
    base=Path('upstream/anc/transcripts',name+'.log').read_bytes()
    assert base==Path('logs',name+'.log').read_bytes()==Path('logs','traced-'+name+'.log').read_bytes()
    print(name,len(cmds),len(base),hashlib.sha256(base).hexdigest())
