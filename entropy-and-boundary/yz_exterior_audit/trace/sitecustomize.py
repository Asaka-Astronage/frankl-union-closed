"""Collect actual read dependencies of the child Python checks, one file per process."""
from pathlib import Path
import atexit,os,sys
root=Path(os.environ['YZ_REPLAY_ROOT'])
reads=set()
from sys import argv as initial_argv
initial_argv=initial_argv.copy()
def audit(event,args):
    if event!='open':return
    name,mode,flags=args
    if not isinstance(name,(str,bytes)) or (flags&os.O_ACCMODE)==os.O_WRONLY:return
    path=Path(os.path.abspath(os.fsdecode(name)))
    if path.is_relative_to(root):
        key=str(path.relative_to(root))
        if path.suffix!='.pyc':reads.add(key)
        if initial_argv[0].endswith('.py') and 'computation/' in initial_argv[0] and path.suffix=='.log':
            raise RuntimeError('terminal check attempted a transcript input '+key)
def save():
    sys.audit('yz.done')
    import json
    (Path(os.environ['YZ_TRACE_DIRECTORY'])/f'{os.getpid()}.json').write_text(json.dumps([initial_argv,sorted(reads)]))
sys.addaudithook(audit)
atexit.register(save)
