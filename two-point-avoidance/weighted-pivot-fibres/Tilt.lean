import Std
theorem tilt (a b : Nat) (h : 7 * a ≤ b) : 10 * (4 * a + b) ≤ 11 * (3 * a + b) := by
  omega
theorem weighted4 (N b m Z E : Nat) (hw : Z + 2*b = 3*N)
    (hc : 3 * (m+b) ≤ 4*N) (he : 8*Z+E ≤ 20*m) :
    3*E + 12*b ≤ 8*N := by omega
theorem weighted5 (N b m Z E : Nat) (hw : Z+2*b = 3*N)
    (hc : 3 * (m+b) ≤ 4*N) (he : 9*Z+E ≤ 25*m)
    (hp : 7*N ≤ 8*b) : 6*E ≤ Z := by omega
#print axioms tilt
#print axioms weighted4
#print axioms weighted5
