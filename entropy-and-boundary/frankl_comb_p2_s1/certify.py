from pathlib import Path
import subprocess
import tempfile,sys
with tempfile.TemporaryDirectory(dir='.') as temp:
    exe = Path(temp).resolve()/'certify'
    subprocess.run(['c++','-O3','-std=c++17','certify.cpp','-o',exe],check=True)
    print('n lo hi orders admissible nodes branches size price shifted projection',flush=True)
    for n in range(3,9):
        for k in range(n-2):
            result = subprocess.check_output([exe,str(n),str(1<<k)]+sys.argv[1:],text=True)
            fields = list(map(int,result.split()))
            assert fields[3]==[1,2,5,16,63,318,2045,16999][n-1]
            assert fields[5]==sum(fields[6:])
            print(result.strip(),flush=True)
