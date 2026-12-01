import LogBounds
import Mathlib.Tactic

namespace NagelRank.Weight
open Real Frankl

def cents (i : ℕ) : ℕ := #[160,216,261,275,351,388,458,482][i-1]?.getD 160
def w (i : ℕ) : ℚ := cents i / 100
def g (i : ℕ) : ℚ := ((#[-639,-172,-79,-88,51,189,373,428] : Array ℤ)[i-1]?.getD 0 : ℤ) / (1000:ℚ)
def h (i : ℕ) : ℚ := ((#[38,-241,-20,209,-192,184,-26,30] : Array ℤ)[i-1]?.getD 0 : ℤ) / (1000:ℚ)
abbrev ell : ℚ := 559/500
abbrev limit : ℚ := 542/1000
private abbrev scale : ℕ := 10^9
private def logLo (a b : ℕ) : ℚ := (LogBounds.negLog scale 15 a b).1 / (scale:ℚ)
private def logHi (a b : ℕ) : ℚ := (LogBounds.negLog scale 15 a b).2 / (scale:ℚ)

private theorem logBounds {a b : ℕ} (hab : a ≤ b) :
    (logLo a b : ℝ) ≤ log ((b:ℝ)/a) ∧ log ((b:ℝ)/a) ≤ logHi a b := by
  have z := LogBounds.negLog_spec scale 15 a b hab
  dsimp only [logLo,logHi]
  push_cast
  norm_num only [scale, Nat.cast_pow, Nat.cast_ofNat] at z
  constructor
  · apply (div_le_iff₀ (by norm_num : (0:ℝ) < 10^9)).2
    linarith only [z.1]
  · apply (le_div_iff₀ (by norm_num : (0:ℝ) < 10^9)).2
    linarith only [z.2]

private def top (i : ℕ) := ell * logHi 1 i + w i / i
private def test (i j k : ℕ) : Prop :=
  (top i + top j)/2 - 1 - logLo 100 (cents k) + g i*g j + h i*h j ≤ limit

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem table : ∀ i j k : Fin 8,
    (i.val+1)*(j.val+1) ≤ 8*(k.val+1) → test (i.val+1) (j.val+1) (k.val+1) := by
  unfold test
  decide +kernel

private theorem cents_ge {k : ℕ} (hk : k ∈ Finset.Icc 1 8) : 100 ≤ cents k := by
  obtain ⟨lo,hi⟩ := Finset.mem_Icc.mp hk
  interval_cases k <;> decide

theorem w_pos {k : ℕ} (hk : k ∈ Finset.Icc 1 8) : 0 < (w k : ℝ) := by
  have hz := cents_ge hk
  dsimp [w]; push_cast; positivity

noncomputable def score (i : ℕ) : ℝ := (ell:ℝ)*log i + (w i:ℝ)/i

theorem pair {i j k : ℕ} (hi : i ∈ Finset.Icc 1 8) (hj : j ∈ Finset.Icc 1 8)
    (hk : k ∈ Finset.Icc 1 8) (prod : i*j ≤ 8*k) :
    (score i + score j)/2 - 1 - log (w k) + (g i:ℝ)*g j + (h i:ℝ)*h j ≤ limit := by
  obtain ⟨i0,i8⟩ := Finset.mem_Icc.mp hi
  obtain ⟨j0,j8⟩ := Finset.mem_Icc.mp hj
  obtain ⟨k0,k8⟩ := Finset.mem_Icc.mp hk
  have tab := table ⟨i-1,by omega⟩ ⟨j-1,by omega⟩ ⟨k-1,by omega⟩
  dsimp only at tab
  rw [show i-1+1=i by omega,show j-1+1=j by omega,show k-1+1=k by omega] at tab
  have bound := tab prod
  unfold test top at bound
  have rb := Rat.cast_le (K:=ℝ).mpr bound
  push_cast at rb
  have li := (logBounds i0).2
  have lj := (logBounds j0).2
  have lk := (logBounds (cents_ge hk)).1
  simp only [Nat.cast_one,div_one] at li lj
  unfold score
  change _ - log ((w k:ℚ):ℝ) + _ + _ ≤ _
  rw [show ((w k:ℚ):ℝ) = (cents k:ℝ)/100 by simp [w]]
  norm_num only [ell, Rat.cast_div, Rat.cast_ofNat] at *
  linarith

theorem log_hundred : (limit:ℝ) < ((ell:ℝ)-1)*log 100 := by
  have lb := (logBounds (a:=1) (b:=100) (by decide)).1
  have calcQ : (46/10:ℚ) ≤ logLo 1 100 := by decide +kernel
  have rhs := Rat.cast_le (K:=ℝ).mpr calcQ
  norm_num only [Nat.cast_one,Nat.cast_ofNat,div_one,Rat.cast_div,Rat.cast_ofNat] at *
  linarith

end NagelRank.Weight
#print axioms NagelRank.Weight.pair
