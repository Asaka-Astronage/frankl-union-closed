"""Print a specified original record, including its statement and proof."""
import json,sys
from pathlib import Path
for file in Path('upstream/anc/proof').glob('records-*.json'):
    rows=json.loads(file.read_text())
    if sys.argv[1] in rows:
        row=rows[sys.argv[1]]
        print(row['statement'],row['proof'],sep='\n\n')
        break
else:raise SystemExit('unknown record')
