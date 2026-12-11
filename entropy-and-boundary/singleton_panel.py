"""Check the singleton-panel substitution in the original Yang–Zhang normalization."""
from fractions import Fraction as F
from math import log

rows = [x for x in range(8) if (143 >> x) & 1]
assert all((x | y) in rows for x in rows for y in rows)
frequencies = [F(sum((x >> i) & 1 for x in rows), len(rows)) for i in range(3)]
assert frequencies == [F(3, 5), F(3, 5), F(1, 5)]
m = 1 - frequencies[2]
s, T = F("0.6112"), F("9.55")
weights = {2: F("0.03"), 3: F("0.97")}
gamma = 2*s - 1
mean_a = sum(w / (2**j) for j, w in weights.items())
B, L = T - 1 + 2*s*mean_a/gamma, T*gamma
t = (F(1, 2) - s*s)/(s-s*s) - F("0.014")
assert t == F(6011117, 11603250)
price = B + L*(1-t) + sum(w*(1-F(2, 2**j)) for j,w in weights.items())
value = -float(m*(1-m)*price)*log(m/(1-m))
assert -2.446 < value < -2.444
print("rows", rows, "frequencies", [str(f) for f in frequencies])
print("singleton exterior", value)
