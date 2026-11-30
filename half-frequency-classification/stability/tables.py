"""Render the numerical tables in REPORT.md from the C histogram."""
from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction as Fr
from pathlib import Path
from math import log


@dataclass(frozen=True)
class Cell:
    rank: int
    size: int
    high: int
    count: int
    distance: Fr
    gap: Fr
    local1: Fr
    local2: Fr


def line(values):
    print('| ' + ' | '.join(map(str, values)) + ' |')


def header(values):
    line(values)
    line(['---'] * len(values))


def percent_limit(cells, cap):
    return [c for c in cells if c.distance and c.gap <= cap]


def main():
    groups = defaultdict(list)
    for raw in Path('census.out').read_text().splitlines()[1:]:
        mode, *numbers = raw.split()
        n, r, m, h, count, v1, v2 = map(int, numbers)
        groups[mode, n].append(Cell(r, m, h, count, 1-Fr(m, 2**r),
                                    max(Fr(), Fr(2*h-m, 2*m)), Fr(v1, 2*m), Fr(v2, 8*m)))
    print('### 台を固定した全数\n')
    header(['台 $n$', '全族数', '分離的', '$D=0$', '非冪集合の最小 $\\epsilon$', '最大 $D/\\epsilon$'])
    for n in range(6):
        cells = groups['all', n]
        bad = [c for c in cells if c.distance]
        line([n, f'{sum(c.count for c in cells):,}', f'{sum(c.count for c in cells if c.rank == n):,}',
              sum(c.count for c in cells if not c.distance), min((c.gap for c in bad), default='—'),
              max((c.distance/c.gap for c in bad), default='—')])
    print('\n### 許容超過と大域距離の正確な上包絡\n')
    print('各組は「閾値 $e$ → $\\max_{\\epsilon\\le e}D$」。最初の閾値未満では 0、'
          '隣り合う閾値間では左端の値を取る。\n')
    header(['台 $n$', '値の変わる点を全て表示'])
    for n in range(1, 6):
        cells = [c for c in groups['all', n] if c.distance]
        peak, points = 0, []
        for gap in sorted({c.gap for c in cells}):
            d = max(c.distance for c in cells if c.gap == gap)
            if d > peak:
                points.append(f'{gap} → {d}')
                peak = d
        line([n, '、'.join(points)])
    print('\n### 台6〜8の無作為標本\n')
    print('各セルは「条件を満たした非冪集合の標本数 ／ その中で最大の $D$」。'
          '同じ族の再出現も一標本に数える。各行の母数は 20,000。\n')
    caps = [Fr(1,100), Fr(1,50), Fr(1,20), Fr(1,10)]
    header(['台', '生成法', '$D=0$ の標本数'] + [f'$\\epsilon\\le {c}$' for c in caps])
    for n in range(6, 9):
        for name, label in [('generate','生成元'), ('delete','削除')]:
            cells = groups[name, n]
            assert sum(c.count for c in cells) == 20000
            row = [n, label, sum(c.count for c in cells if not c.distance)]
            for cap in caps:
                pool=percent_limit(cells, cap)
                row.append(f'{sum(c.count for c in pool):,} ／ {max((c.distance for c in pool), default="—")}')
            line(row)
    print('\n### 固定した一点・二点の分布まで含めた比較\n')
    print('条件は $0<\\epsilon\\le1/20$、$D>0$。$d_1,d_2$ は存在する'
          '一点・二点の窓のうちで最も遠いものを取る。比較模型と全変動距離は定理4の通り。'
          '各列の最大値は別の族で達してもよい。台0〜3には該当例がない。\n')
    header(['台', 'データ', '該当数', '最大 $D$', '最大 $d_1$', '最大 $d_2$'])
    for n in range(4, 9):
        names = ['all'] if n<6 else ['generate','delete']
        for name in names:
            pool = percent_limit(groups[name, n], Fr(1,20))
            line([n, {'all':'全数','generate':'生成元','delete':'削除'}[name],
                  f'{sum(c.count for c in pool):,}', max(c.distance for c in pool),
                  max(c.local1 for c in pool), max(c.local2 for c in pool)])
    print('\n### 最小の奇数超過と一行欠損\n')
    print('条件は $2h-M=1$、$8M>5\\cdot2^r$。定理5の結論である欠損一行を直接数えた。\n')
    header(['台または範囲', 'データ', '条件を満たす件数', 'うち欠損一行'])
    for n in range(1, 9):
        names=['all'] if n<=5 else ['generate','delete']
        cells=[c for name in names for c in groups[name,n] if 2*c.high-c.size==1 and 8*c.size>5*(1<<c.rank)]
        line([n, '全数' if n<=5 else '両標本合計', f'{sum(c.count for c in cells):,}',
              f'{sum(c.count for c in cells if (1<<c.rank)-c.size==1):,}'])

    print('\n### 高密度域での次元係数\n')
    print('縮約後に $r=n$、密度 $\\rho\\ge5/8$、$D>0$ を満たす族。'
          '最終列は定理3′の $r/\\ln(2+r)$ を取り除いた係数で、小数第3位まで表示する。'
          '台6〜8は二つの非一様標本を合わせた標本最大値である。\n')
    header(['$r$', 'データ', '該当数', '最大 $D/\\epsilon$',
            '最大 $(D/\\epsilon)\\ln(2+r)/r$'])
    for n in range(2, 9):
        names = ['all'] if n<=5 else ['generate','delete']
        pool = [c for name in names for c in groups[name,n]
                if c.rank==n and 0 < c.distance <= Fr(3,8)]
        slope = max(c.distance/c.gap for c in pool)
        line([n, '全数' if n<=5 else '両標本合計', f'{sum(c.count for c in pool):,}',
              slope, f'{float(slope)*log(2+n)/n:.3f}'])


if __name__ == '__main__':
    main()
