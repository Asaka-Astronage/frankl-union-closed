"""Create or check the SHA-256 manifest for a source snapshot."""
import argparse
import hashlib
import os
from pathlib import Path
import sys

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("directory",type=Path)
parser.add_argument("--check",action="store_true")
args=parser.parse_args()
root=args.directory.resolve()
public=(root/"comparator.json").is_file()
excluded={".git",".lake",".work","__pycache__"}
if not public:
    excluded.update({"LOG.txt","PROMPT.md","REPORT.md","DONE"})
manifest=root/"SHA256SUMS"
files=[]
for directory, subdirs, names in os.walk(root,followlinks=False):
    parent=Path(directory)
    subdirs[:]=[n for n in subdirs if n not in excluded]
    for d in subdirs:
        if (parent/d).is_symlink():
            sys.exit("Unexpected directory symlink: "+str((parent/d).relative_to(root)))
    for name in names:
        p=parent/name
        if p==manifest or name in excluded:
            continue
        if p.is_symlink() or not p.is_file():
            sys.exit("Unexpected source file: "+str(p.relative_to(root)))
        files.append(p)
lines=[]
for p in sorted(files,key=lambda x:x.relative_to(root).as_posix()):
    with p.open("rb") as stream:
        h=hashlib.file_digest(stream,"sha256").hexdigest()
    lines.append(h+"  "+p.relative_to(root).as_posix()+"\n")
content="".join(lines)
if args.check:
    if manifest.read_text()!=content:
        sys.exit("Manifest differs from the current file inventory or digests.")
    print("Verified",len(files),"file names and SHA-256 digests.")
else:
    manifest.write_text(content)
    print("Recorded",len(files),"file names and SHA-256 digests.")
