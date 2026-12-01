import ThirdRank.Diagonal
import Mathlib.Analysis.Complex.ExponentialBounds

/-! Adapted from Rank/Binary.lean. Near one the diagonal estimate permits
the larger coefficient 17/10 used by the affine certificates. -/

namespace NagelRank.Endpoints
open Real
private theorem h_sandwich {p : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1) :
    p*(-log p) ≤ binEntropy p ∧ binEntropy p ≤ p*(1-log p) := by
  have pos := sub_nonneg.mpr hp.2
  have lo : 0 ≤ -(1-p)*log (1-p) :=
    mul_nonneg_of_nonpos_of_nonpos (by linarith) (log_nonpos pos (by linarith [hp.1]))
  have hi := Real.negMulLog_le_one_sub_self pos
  simp only [Real.negMulLog] at hi
  simp only [binEntropy, log_inv]
  constructor <;> linarith only [lo,hi]

private theorem log_million : 13 < log 1000000 ∧ log 1000000 < 14 := by
  rw [show (1000000:ℝ) = 10^6 by norm_num, log_pow, log_ten_eq]
  norm_num only [Nat.cast_ofNat]
  constructor <;> linarith [log_two_gt_d9, log_five_gt_d9, log_two_lt_d9, log_five_lt_d9]

private theorem log_small {x : ℝ} (hx : 0 < x) (hs : x ≤ 1/1000000) : 13 < -log x := by
  have := log_le_log hx hs
  rw [one_div,log_inv] at this
  linarith [log_million.1]

theorem right {x : ℝ} (hs : 999999/1000000 ≤ x) (hx : x ≤ 1) :
    (17/10:ℝ)*x*binEntropy x ≤ binEntropy (x^2) := by
  rcases hx.eq_or_lt with h | h
  · subst x; simp
  let y := 1-x
  have yp : 0 < y := sub_pos.mpr h
  have ys : y ≤ 1/1000000 := by dsimp [y]; linarith
  have x0 : 0 ≤ x := by linarith
  have t := log_small yp ys
  have hr : 1-x^2 = (1+x)*y := by dsimp [y]; ring
  have z : 0 < (1+x)*y := by positivity
  have z1 : (1+x)*y ≤ 1 := by rw [← hr]; linarith [sq_nonneg x]
  have lo := (h_sandwich (p:=(1+x)*y) ⟨z.le,z1⟩).1
  have up := (h_sandwich (p:=y) ⟨yp.le,by linarith⟩).2
  have log_le := log_le_log (by linarith : 0 < 1+x) (by linarith : 1+x ≤ 2)
  have lt1 : log (1+x) ≤ 1 := by linarith [log_two_lt_d9]
  rw [log_mul (by linarith : (1:ℝ)+x ≠ 0) yp.ne'] at lo
  rw [← binEntropy_one_sub x, ← binEntropy_one_sub (x^2), hr]
  change (17/10:ℝ)*x*binEntropy y ≤ _
  have u := mul_le_mul_of_nonneg_left up (show 0 ≤ (17/10:ℝ)*x by positivity)
  have v := mul_le_mul_of_nonneg_left lt1 z.le
  have key : 0 ≤ (1-7/10*x)*y*(-log y-13) := by
    exact mul_nonneg (mul_nonneg (by linarith) yp.le) (by linarith)
  have xy := mul_le_mul_of_nonneg_right hx yp.le
  linarith only [u,v,lo,key,xy,yp.le]


theorem corner {x y : ℝ} (hx : 999999/1000000 ≤ x) (hx1 : x ≤ 1)
    (hy : 999999/1000000 ≤ y) (hy1 : y ≤ 1) :
    (17/10)/2 * (y*binEntropy x+x*binEntropy y) ≤ binEntropy (x*y) := by
  have x0 : 0 < x := by linarith
  have y0 : 0 < y := by linarith
  rcases hx1.eq_or_lt with rfl | x1
  · simp; nlinarith [binEntropy_nonneg y0.le hy1]
  rcases hy1.eq_or_lt with rfl | y1
  · simp; nlinarith [binEntropy_nonneg x0.le x1.le]
  have z := Diagonal.weighted x0 x1 y0 y1
  have u := (le_div_iff₀ x0).2 (show (17/10*y*binEntropy x)*x ≤ binEntropy (x^2)*y by
    nlinarith only [mul_le_mul_of_nonneg_right (right hx x1.le) y0.le])
  have v := (le_div_iff₀ y0).2 (show (17/10*x*binEntropy y)*y ≤ binEntropy (y^2)*x by
    nlinarith only [mul_le_mul_of_nonneg_right (right hy y1.le) x0.le])
  linarith
end NagelRank.Endpoints
