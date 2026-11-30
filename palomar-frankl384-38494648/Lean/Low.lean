module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Tactic
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace FranklLow
open Real Set

theorem entropy_product_linear (x y : ℝ) (hx : x ∈ Icc (0:ℝ) 1)
    (hy : y ∈ Icc (0:ℝ) 1) : y * binEntropy x ≤ binEntropy (x*y) := by
  have hz : (0:ℝ) ∈ Icc (0:ℝ) 1 := by simp
  have h := strictConcave_binEntropy.concaveOn.2 hx hz hy.1 (sub_nonneg.mpr hy.2)
    (show y + (1-y) = 1 by ring)
  simpa [smul_eq_mul, mul_comm] using h

theorem deficit_bound (x : ℝ) (hx : x ∈ Icc (0:ℝ) 1) :
    2*x*binEntropy x - binEntropy (x^2) ≤ 2*(1-x)*log 2 := by
  rcases eq_or_lt_of_le hx.1 with hx0 | hx0
  · subst x
    simpa using log_nonneg (show (1:ℝ) ≤ 2 by norm_num)
  rcases eq_or_lt_of_le hx.2 with hx1 | hx1
  · subst x
    simp
  have hneg : 0 < 1-x := sub_pos.mpr hx1
  have hpos : 0 < 1+x := by linarith
  have hfac : 1-x^2=(1-x)*(1+x) := by ring
  have hid : 2*x*binEntropy x - binEntropy (x^2) =
      (1-x)^2*log (1-x) + (1-x^2)*log (1+x) := by
    simp only [binEntropy, log_inv, log_pow, hfac, log_mul hneg.ne' hpos.ne']
    ring
  have hsmall : log (1-x) ≤ 0 := log_nonpos hneg.le (by linarith)
  have hlarge : log (1+x) ≤ log 2 := log_le_log hpos (by linarith)
  have hn : 0 ≤ 1-x^2 := by rw [hfac]; positivity
  rw [hid]
  calc
    _ ≤ (1-x^2) * log 2 := by
      have := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg (1-x)) hsmall
      linarith [mul_le_mul_of_nonneg_left hlarge hn]
    _ ≤ _ := mul_le_mul_of_nonneg_right (by nlinarith [sq_nonneg (1-x)])
        (log_nonneg (by norm_num))

end FranklLow

#print axioms FranklLow.entropy_product_linear
#print axioms FranklLow.deficit_bound
