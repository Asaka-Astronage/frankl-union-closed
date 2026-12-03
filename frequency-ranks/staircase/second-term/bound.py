"""第一モーメントの厳密な有限上界。実行は python3 bound.py。"""

from fractions import Fraction
from math import comb


# first_moment.py の探索が選んだ (h, s, r) と表示値
ROWS = [
    (64, 34, 21, "0.182", "27.78"),
    (128, 92, 24, "0.036", "87.80"),
    (256, 216, 26, "0.014", "211.93"),
    (512, 468, 28, "0.007", "463.71"),
]


def moment(h, s, r):
    """二項確率と条件付き確率を共通分母で合算する。"""
    n = h - r
    q = comb(h, r)
    power = q ** (s - 1)
    total = sum(
        comb(n, j) * ((q + comb(h - j, r)) ** (s - 1) - power)
        for j in range(n + 1)
    )
    return Fraction(s * total, (1 << n) * power)


def displayed(value, digits):
    """最近接への丸め。半整数なら偶数側へ丸める。"""
    scale = 10 ** digits
    whole, part = divmod(round(value * scale), scale)
    return f"{whole}.{part:0{digits}d}"


def certify(h, s, r):
    c = 1 << h
    a = 1 << (h - r)
    f = moment(h, s, r)
    effective = (s - 1 - f) / (1 + f)
    d = a * (1 + f)
    slope = s * a - d - 1
    rhs = (c + 1) * (d - s)
    assert slope > 0
    b = max(s, 1 + rhs // slope)
    assert b >= s and b * slope > rhs
    assert b == s or (b - 1) * slope <= rhs
    return f, effective, b


if __name__ == "__main__":
    print("h s r F 分母 bの上界")
    for h, s, r, ref_f, ref_den in ROWS:
        f, effective, b = certify(h, s, r)
        assert displayed(f, 3) == ref_f and displayed(effective, 2) == ref_den
        print(h, s, r, displayed(f, 9), displayed(effective, 9), b)
