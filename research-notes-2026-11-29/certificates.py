"""Write or replay the complete 7-point proof archive (per mode, one process)."""
import argparse
import itertools
import pathlib
import subprocess
import tempfile
import zipfile

def main():
    p=argparse.ArgumentParser()
    p.add_argument('action',choices=['write','read'])
    p.add_argument('mode',choices=['size','height','one'])
    p.add_argument('engine')
    p.add_argument('--scratch',type=pathlib.Path,default=pathlib.Path('.build'))
    a=p.parse_args()
    here=pathlib.Path(__file__).resolve().parent
    prof=[''.join(x) for x in itertools.combinations_with_replacement(
        {'size':'0345','height':'0234','one':'01'}[a.mode],7)]
    selected={}
    for row in (here/f'certificate-{a.mode}.tsv').read_text().splitlines():
        cols=row.split()
        if len(cols)==3:cols=[cols[0],*cols]
        if len(cols)==4 and cols[2]=='UNSAT':
            key,layout,status,nodes=cols
            assert sorted(layout)==list(key)
            selected[key]=(layout,int(nodes))
    assert set(selected)==set(prof)
    archive=here/f'certificate-{a.mode}.zip'
    mode='w' if a.action=='write' else 'r'
    a.scratch.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory(dir=a.scratch) as tmp, zipfile.ZipFile(
        archive,mode,compression=zipfile.ZIP_DEFLATED,compresslevel=9) as z:
        path=pathlib.Path(tmp)/'tree'
        total=0
        for key in prof:
            layout,n=selected[key]
            name=f'{key}-{layout}.tree'
            if mode=='r':path.write_bytes(z.read(name))
            out=subprocess.check_output([a.engine,layout,'0',a.mode,a.action,str(path)],text=True)
            assert out.strip()==f'{layout} UNSAT {n}',out
            assert path.stat().st_size==n
            if mode=='w':z.write(path,name)
            total+=n
        assert len(z.namelist())==len(prof)
    print(a.action,a.mode,len(prof),'profiles',total,'nodes')
if __name__=='__main__':main()
