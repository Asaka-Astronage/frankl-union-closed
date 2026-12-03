"""Integer certificate for the missing k=5 lower bounds. Run with Python 3.10+ and C++17."""
import os
import subprocess
from functools import lru_cache
from pathlib import Path
from tempfile import TemporaryDirectory


ROOT = Path(__file__).resolve().parent


@lru_cache(maxsize=None)
def reimer_cost(size, layers):
    """Ceiling of size*log2(size/layers)/2, computed by integer comparison."""
    assert size >= layers >= 1
    lhs, rhs = size**size, layers**size
    low, high = 0, size*size.bit_length()
    while low < high:
        mid = (low+high)//2
        if (rhs << (2*mid)) >= lhs:
            high = mid
        else:
            low = mid+1
    return low


def degree_cutoff(b):
    """d < 16*b/(17+b) times 2**(2*b*b/(17+b))."""
    power = 17+b
    rhs = (16*b)**power << (2*b*b)
    d = 0
    while ((d+1)*power)**power < rhs:
        d += 1
    return d


def top_cutoff(b, s, maximum):
    """Top head layer contains at least 2**s+b-s rows, including the empty low trace."""
    possible = []
    for d in range(b, maximum+1):
        m = (17+b)*d//b+1
        if any(reimer_cost(p, 1)+reimer_cost(max(15, m-p), 15) <= b*d
               for p in range(2**s+b-s, 2**b+1)):
            possible.append(d)
    return max(possible, default=0)


@lru_cache(maxsize=None)
def final_load(families, d):
    """Minimum lower bound on total low incidences, over all possible top-layer sizes."""
    s = len(families)
    r = 8-s
    full = 2**s-1
    generated = [{0}]
    for trace in range(1, full+1):
        i = (trace & -trace).bit_length()-1
        generated.append({x | y for x in families[i] for y in generated[trace & (trace-1)]})
    generated[full].add(2**r-1)
    size = sum(map(len, generated))
    load = sum(t.bit_count()+y.bit_count() for t, masks in enumerate(generated) for y in masks)
    # All singleton-trace families at the top are fixed exactly.
    extra = sorted(t.bit_count()+y.bit_count() for t in range(1,full+1) if t.bit_count()>=2
                   for y in range(2**r) if y not in generated[t])
    minimum = None
    for added in range(len(extra)+1):
        p = size+added
        other = max(15, 25*d//8+1-p)
        bound = max(load, reimer_cost(p,1))+reimer_cost(other,15)
        minimum = bound if minimum is None else min(minimum,bound)
        if added < len(extra):
            load += extra[added]
    return minimum


def last_case(columns, axes, varieties, d):
    # Three complete marked cubes, two singleton small groups present only at the full head.
    if d != 79 or sorted(varieties) != [128,128,255,255,255]:
        return False
    small = sum(1<<i for i,v in enumerate(varieties) if v == 128)
    if any(mask & small for j,mask in enumerate(columns) if j not in axes):
        return False
    for z in range(1,d+1):
        q = (z+15)//16
        if 25*d//8+1 <= 18+z+3*d-50-5*q and d >= z+7*q+8:
            return False
    return True


def parse_config(line):
    config, degrees = line.removeprefix('config ').split('|')
    columns, axes, varieties = [tuple(map(int, part.split())) for part in config.split('/')]
    return columns, axes, varieties, list(map(int, degrees.split()))


def run_certificate(work):
    binaries = {}
    for name in ('profiles','marked'):
        binaries[name] = work/name
        subprocess.run([os.environ.get('CXX','c++'), '-std=c++17','-O3',
                        str(ROOT/(name+'.cpp')), '-o', str(binaries[name])], check=True,
                       env={**os.environ, 'TMPDIR': str(work)})
    print('b\ts\td_global_max\td_checked_to\tprofiles\tincidence_survivors\tmarked_leaves\tleaf_d_pairs\tmin_reimer_excess\tlast_case\topen')
    for b in (6,7,8):
        max_d = degree_cutoff(b)
        for s in range(4,b+1):
            # Only the large hitting sets need the sharper top-layer cutoff.
            high = top_cutoff(b,s,max_d) if b==8 and s>=7 else max_d
            total = survivors = leaves = after_reimer = open_cases = pairs = 0
            lowest_excess = None
            if high:
                data = subprocess.check_output([binaries['profiles'],str(b),str(s),str(high)],text=True)
                lines = data.splitlines()
                _, total, _, survivors = lines[-1].split()
                total, survivors = int(total), int(survivors)
                assert survivors == len(lines)-1
                if survivors:
                    if b!=8 or s not in (4,5,6):
                        raise RuntimeError(f'Unresolved support profiles for {b=}, {s=}')
                    profile_file = work/'profiles.txt'
                    profile_file.write_text(data)
                    levels = {4:2,5:3,6:2}[s]
                    out = subprocess.check_output([binaries['marked'],str(s),str(levels),profile_file],text=True)
                    stats = [line.split() for line in out.splitlines() if line.startswith('profiles ')]
                    assert len(stats)==1 and int(stats[0][1])==survivors
                    for line in out.splitlines():
                        if not line.startswith('config '):
                            continue
                        leaves += 1
                        columns, axes, varieties, degrees = parse_config(line)
                        assert len(axes)==8-s, 'Partial marked state survived'
                        assert len(columns)==4+8-s and len(varieties)==s
                        families = tuple(frozenset(y for y in range(1<<(8-s)) if mask>>y&1)
                                         for mask in varieties)
                        for d in degrees:
                            pairs += 1
                            excess = final_load(families,d)-b*d
                            lowest_excess = excess if lowest_excess is None else min(lowest_excess,excess)
                            if excess<=0:
                                after_reimer += 1
                                open_cases += not last_case(columns,axes,varieties,d)
                    final_level = out.splitlines()[-1].split()
                    assert int(final_level[1])==levels and int(final_level[-1])==leaves
            print(b,s,max_d,high,total,survivors,leaves,pairs,
                  lowest_excess if lowest_excess is not None else '-',
                  after_reimer,open_cases,sep='\t',flush=True)
            if open_cases:
                raise RuntimeError('Candidate remains')


if __name__ == '__main__':
    with TemporaryDirectory(prefix='.certificate-', dir=ROOT) as directory:
        run_certificate(Path(directory))
