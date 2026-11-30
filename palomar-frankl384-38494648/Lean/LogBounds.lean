module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Tactic
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

/-! A fixed-point enclosure for positive logarithms, suited to batch reduction by the kernel.
The running power and the running sum stay on the same integer scale. -/

namespace Frankl.LogBounds
open Real Finset
set_option maxHeartbeats 800000

structure Acc where
  power : ℕ
  total : ℕ

/-- Set `up` to round each nonnegative quotient upwards by at most one unit. -/
def quotient (up : Bool) (a b : ℕ) := a / b + if up then 1 else 0

/-- Fixed point iteration for half the logarithm. The input to artanh is `a/b`. -/
def series (up : Bool) (scale a b : ℕ) : ℕ → Acc
  | 0 => ⟨quotient up (scale*a) b, 0⟩
  | n+1 =>
    let v := series up scale a b n
    ⟨quotient up (v.power * a^2) (b^2), v.total + quotient up v.power (2*n+1)⟩

private theorem round_up (a b : ℕ) (hb : 0 < b) :
    (a : ℝ) / b ≤ (quotient true a b : ℕ) := by
  apply (div_le_iff₀ (Nat.cast_pos.mpr hb)).2
  exact_mod_cast (by simpa [quotient, mul_comm] using (Nat.lt_mul_div_succ a hb).le :
    a ≤ quotient true a b * b)

private theorem round_down (a b : ℕ) : (quotient false a b : ℝ) ≤ (a : ℝ) / b := by
  simpa [quotient] using (Nat.cast_div_le (m := a) (n := b) (α := ℝ))

noncomputable def partialSum (z : ℝ) (n : ℕ) :=
  ∑ i ∈ range n, z ^ (2*i+1) / (2*(i:ℝ)+1)

private theorem series_spec (scale a b n : ℕ) (hb : 0 < b) :
    let z : ℝ := (a : ℝ) / b
    let lo := series false scale a b n
    let hi := series true scale a b n
    lo.power ≤ scale * z^(2*n+1) ∧ scale * z^(2*n+1) ≤ hi.power ∧
    lo.total ≤ scale * partialSum z n ∧ scale * partialSum z n ≤ hi.total := by
  let z : ℝ := (a : ℝ) / b
  change (series false scale a b n).power ≤ scale * z^(2*n+1) ∧ _
  induction n with
  | zero =>
    simp only [series, zero_add, pow_one, partialSum, sum_range_zero,
      mul_zero, Nat.cast_zero, le_refl, and_true]
    simpa [z, Nat.cast_mul, mul_div_assoc] using
      And.intro (round_down (scale*a) b) (round_up (scale*a) b hb)
  | succ n ih =>
    rcases ih with ⟨pl, pu, sl, su⟩
    let lo := series false scale a b n
    let hi := series true scale a b n
    have down (v : Acc) : (quotient false (v.power * a^2) (b^2) : ℝ) ≤ v.power * z^2 := by
      calc
        _ ≤ (↑(v.power * a^2) : ℝ) / ↑(b^2) := round_down _ _
        _ = _ := by push_cast; dsimp [z]; ring
    have up (v : Acc) : (v.power : ℝ) * z^2 ≤ quotient true (v.power * a^2) (b^2) := by
      calc
        _ = (↑(v.power * a^2) : ℝ) / ↑(b^2) := by push_cast; dsimp [z]; ring
        _ ≤ _ := round_up _ _ (pow_pos hb _)
    have hp : (scale:ℝ) * z^(2*(n+1)+1) = (scale * z^(2*n+1)) * z^2 := by
      rw [show 2*(n+1)+1=2*n+1+2 by omega, pow_add, mul_assoc]
    have hs : (scale:ℝ) * partialSum z (n+1) =
        scale * partialSum z n + (scale*z^(2*n+1))/(2*(n:ℝ)+1) := by
      simp [partialSum, sum_range_succ, mul_add, mul_div_assoc]
    change _ ≤ (scale:ℝ)*z^(2*(n+1)+1) ∧ (scale:ℝ)*z^(2*(n+1)+1) ≤ _ ∧
      ((lo.total + quotient false lo.power (2*n+1) : ℕ) : ℝ) ≤ scale*partialSum z (n+1) ∧
      scale*partialSum z (n+1) ≤ ((hi.total + quotient true hi.power (2*n+1) : ℕ) : ℝ)
    rw [hp, hs]
    simp only [Nat.cast_add]
    have rd := round_down lo.power (2*n+1)
    have ru := round_up hi.power (2*n+1) (by omega)
    push_cast at rd ru
    exact ⟨(down lo).trans (mul_le_mul_of_nonneg_right pl (sq_nonneg _)),
      (mul_le_mul_of_nonneg_right pu (sq_nonneg _)).trans (up hi),
      add_le_add sl (rd.trans (div_le_div_of_nonneg_right pl (by positivity))),
      add_le_add su ((div_le_div_of_nonneg_right pu (by positivity)).trans ru)⟩

/-- The upper endpoint pays four units of the next (scaled) power. For z ≤ 1/3
this dominates twice the geometric tail. -/
def mantissa (scale a b n : ℕ) : ℕ × ℕ :=
  let lo := series false scale a b n
  let hi := series true scale a b n
  (2*lo.total, 2*hi.total + 4*hi.power)

/-- Both endpoints are in units of 1/scale. The ratio in the logarithm uses
the artanh substitution and lies between 1 and 2. -/
theorem mantissa_spec (scale a b n : ℕ) (hb : 0 < b) (ha : 3*a ≤ b) :
    let z : ℝ := (a : ℝ) / b
    let y := Real.log ((1+z)/(1-z))
    (mantissa scale a b n).1 ≤ scale*y ∧ scale*y ≤ (mantissa scale a b n).2 := by
  let z : ℝ := (a : ℝ) / b
  have z0 : 0 ≤ z := by dsimp [z]; positivity
  have z3 : z ≤ 1/3 := by
    apply (div_le_iff₀ (Nat.cast_pos.mpr hb)).2
    have : 3*(a:ℝ) ≤ b := by exact_mod_cast ha
    linarith
  have z1 : z < 1 := by linarith
  have lo := Real.sum_range_le_log_div z0 z1 n
  have hi := Real.log_div_le_sum_range_add z0 z1 n
  change partialSum z n ≤ _ at lo
  change _ ≤ partialSum z n + _ at hi
  obtain ⟨_,hp,hl,hu⟩ := series_spec scale a b n hb
  have rem : z^(2*n+1)/(1-z^2) ≤ 2*z^(2*n+1) := by
    have hz : z^2 ≤ (1/3:ℝ)^2 := pow_le_pow_left₀ z0 z3 2
    apply (div_le_iff₀ (by linarith : 0 < 1-z^2)).2
    nlinarith only [mul_nonneg (pow_nonneg z0 (2*n+1)) (show 0 ≤ 1-2*z^2 by linarith)]
  change (↑(2*(series false scale a b n).total) : ℝ) ≤ _ ∧
    _ ≤ (↑(2*(series true scale a b n).total + 4*(series true scale a b n).power) : ℝ)
  push_cast
  change _ ≤ (scale:ℝ)*log ((1+z)/(1-z)) ∧ (scale:ℝ)*log ((1+z)/(1-z)) ≤ _
  have s0 := Nat.cast_nonneg (α:=ℝ) scale
  have h1 := mul_le_mul_of_nonneg_left lo s0
  have h2 := mul_le_mul_of_nonneg_left (hi.trans (add_le_add le_rfl rem)) s0
  change (scale:ℝ) * z^(2*n+1) ≤ _ at hp
  change _ ≤ (scale:ℝ)*partialSum z n at hl
  change (scale:ℝ)*partialSum z n ≤ _ at hu
  constructor <;> linarith only [h1,h2,hp,hl,hu]

/-- Enclose log(b/a) for 0 ≤ a ≤ b. At a=0 the zero convention agrees with Real.log. -/
def negLog (scale n a b : ℕ) : ℕ × ℕ :=
  if a = 0 then (0, 0) else
    let k := (b/a).log2
    let m := 2^k*a
    let v := mantissa scale (b-m) (b+m) n
    let two := mantissa scale 1 3 n
    (v.1+k*two.1, v.2+k*two.2)

theorem negLog_spec (scale n a b : ℕ) (hab : a ≤ b) :
    let v := negLog scale n a b
    v.1 ≤ (scale:ℝ)*log ((b:ℝ)/a) ∧ (scale:ℝ)*log ((b:ℝ)/a) ≤ v.2 := by
  by_cases ha : a = 0
  · simp [negLog, ha]
  have a0 := Nat.pos_of_ne_zero ha
  have ar : (0:ℝ) < a := Nat.cast_pos.mpr a0
  have b0 := a0.trans_le hab
  let k := (b/a).log2
  let m := 2^k*a
  have ml : m ≤ b := (Nat.le_div_iff_mul_le a0).mp
    (Nat.log2_self_le (Nat.ne_of_gt (Nat.div_pos hab a0)))
  have mh : b < 2*m := by
    have := (Nat.div_lt_iff_lt_mul a0).mp (Nat.lt_log2_self (n:=b/a))
    simpa [m, k, pow_succ, Nat.mul_left_comm, Nat.mul_assoc, Nat.mul_comm] using this
  have mr : (0:ℝ) < m := by dsimp [m]; positivity
  have br : (0:ℝ) < b := Nat.cast_pos.mpr b0
  let z : ℝ := (b-m : ℕ) / (b+m : ℕ)
  have he : (1+z)/(1-z) = (b:ℝ)/m := by
    dsimp [z]
    rw [Nat.cast_sub ml, Nat.cast_add]
    field_simp
    ring_nf
    field_simp
  have hv := mantissa_spec scale (b-m) (b+m) n (by omega) (by omega)
  change _ ≤ (scale:ℝ)*log ((1+z)/(1-z)) ∧ _ at hv
  rw [he] at hv
  have ht := mantissa_spec scale 1 3 n (by decide) (by decide)
  norm_num only [Nat.cast_one, Nat.cast_ofNat, show (1+(1:ℝ)/3)/(1-1/3)=2 by norm_num] at ht
  have hid : log ((b:ℝ)/a) = log ((b:ℝ)/m) + k*log 2 := by
    rw [log_div br.ne' ar.ne', log_div br.ne' mr.ne']
    dsimp [m]
    rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, log_mul (by positivity) ar.ne', log_pow]
    ring
  rw [negLog, ite_eq_right ha, hid, mul_add]
  push_cast
  change _ + (k:ℝ)*_ ≤ _ ∧ _ ≤ _ + (k:ℝ)*_
  have hkl := mul_le_mul_of_nonneg_left ht.1 (Nat.cast_nonneg (α:=ℝ) k)
  have hku := mul_le_mul_of_nonneg_left ht.2 (Nat.cast_nonneg (α:=ℝ) k)
  constructor <;> linarith only [hv.1, hv.2, hkl, hku]

/-- Integer endpoints for scale times binary entropy. -/
def entropy (scale n a b : ℕ) : ℕ × ℕ :=
  if a = 0 ∨ a = b then (0,0) else
    let u := negLog scale n a b
    let v := negLog scale n (b-a) b
    (quotient false (a*u.1 + (b-a)*v.1) b, quotient true (a*u.2 + (b-a)*v.2) b)

theorem entropy_spec (scale n a b : ℕ) (hb : 0 < b) (hab : a ≤ b) :
    (entropy scale n a b).1 ≤ (scale:ℝ)*binEntropy ((a:ℝ)/b) ∧
    (scale:ℝ)*binEntropy ((a:ℝ)/b) ≤ (entropy scale n a b).2 := by
  by_cases he : a = 0 ∨ a = b
  · rcases he with rfl | rfl <;> simp [entropy, ne_of_gt hb]
  let u := negLog scale n a b
  let v := negLog scale n (b-a) b
  obtain ⟨ul, uh⟩ := negLog_spec scale n a b hab
  obtain ⟨vl, vh⟩ := negLog_spec scale n (b-a) b (Nat.sub_le ..)
  have br : (0:ℝ) < b := Nat.cast_pos.mpr hb
  have ident : (scale:ℝ)*binEntropy ((a:ℝ)/b) =
      ((a:ℝ)*(scale*log ((b:ℝ)/a)) + (b-a : ℕ)*(scale*log ((b:ℝ)/(b-a : ℕ))))/b := by
    rw [binEntropy, show (1-(a:ℝ)/b) = (b-a : ℕ)/ (b:ℝ) by
      rw [Nat.cast_sub hab]; field_simp]
    simp only [inv_div]
    ring
  rw [ident, entropy, ite_eq_right he]
  have down := round_down (a*u.1 + (b-a)*v.1) b
  have up := round_up (a*u.2 + (b-a)*v.2) b hb
  simp only [Nat.cast_add, Nat.cast_mul] at down up
  constructor
  · exact down.trans (div_le_div_of_nonneg_right
      (add_le_add (mul_le_mul_of_nonneg_left ul (Nat.cast_nonneg _))
        (mul_le_mul_of_nonneg_left vl (Nat.cast_nonneg _))) br.le)
  · exact (div_le_div_of_nonneg_right
      (add_le_add (mul_le_mul_of_nonneg_left uh (Nat.cast_nonneg _))
        (mul_le_mul_of_nonneg_left vh (Nat.cast_nonneg _))) br.le).trans up

end Frankl.LogBounds

#print axioms Frankl.LogBounds.entropy_spec
