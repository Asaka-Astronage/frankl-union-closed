"""Note 54. Two join-semilattice tests and a rigorous threshold for larger b."""
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

def main():
    if not __debug__:raise RuntimeError('assertions required')
    # alpha=(3-sqrt(5))/2 > 3/8, since sqrt(5)<9/4.
    assert 5*4**2<9**2 and 10**5>2**16
    logs=[]
    for t in range(1,11):
        q=t**32768
        i=q.bit_length()-1
        j=i+(q!=1<<i)
        assert 1<<i<=q<=1<<j
        logs.append(f'{i} {j}\n')
    with TemporaryDirectory() as tmp:
        exe=Path(tmp)/'principal'
        subprocess.run(['clang++','-O3','-std=c++20','-fsanitize=undefined',
                        '-fno-sanitize-recover=all',str(Path(__file__).with_suffix('.cpp')),
                        '-o',str(exe)],check=True)
        a,b=[subprocess.check_output([str(exe)]+order,input=''.join(logs).encode())
             for order in [[],['direct']]]
    assert a==b and len(a.splitlines())==3
    print(a.decode(),end='')
    print('Meet and direct join checks identical. b>=10 handled by 10^5>2^16.')
if __name__=='__main__':main()
