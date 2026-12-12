import Concrete
open Real4
def guess (n : Nat) : Int := (2) * (↑(n/3) : Int) + (-4) + (-1) * (↑(n%3) : Int)
theorem extrapolate (n z : Nat) :
    3*z+12+5*(n%3) ≤ 2*n ↔ (z : Int) ≤ guess n := by
  unfold guess
  omega
theorem familyBound (F : Family) (u : UC F) (pos : 0 < b F) (lt : b F < N F)
    (fail : 3 * (b F + peak F) ≤ 4*N F) : (b F : Int) ≤ guess (N F) :=
  (extrapolate _ _).mp (raw F u pos lt fail)
#print axioms familyBound
