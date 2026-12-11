"""Invoke the untouched replay.py; run.sh supplies -B to each child interpreter too."""
from pathlib import Path
import runpy,sys
base=Path(__file__).resolve().parent
entry=base/'replay_run'/'replay.py'
sys.path.insert(0,str(entry.parent))
sys.executable=str(base/'run.sh')
sys.argv=[str(entry),*sys.argv[1:]]
runpy.run_path(str(entry),run_name='__main__')
