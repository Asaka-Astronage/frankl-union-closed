import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Tactic

/-! Extracted from the rank-four Vendor/DiagonalMean.lean. The intermediate
weighted inequality is exposed here for the high-probability corner. -/

namespace NagelRank.Diagonal
open Real Set

/-- The normalized entropy at an exponential argument. -/
private noncomputable def G (t : ℝ) := t + (exp t - 1)*(t - log (exp t - 1))
private noncomputable def G₁ (t : ℝ) := exp t*(t - log (exp t - 1))
private noncomputable def G₂ (t : ℝ) := exp t*(t - log (exp t - 1) - (exp t - 1)⁻¹)

private theorem deriv_G {t : ℝ} (ht : 0 < t) : HasDerivAt G (G₁ t) t := by
  have hp : 0 < exp t - 1 := sub_pos.mpr (one_lt_exp_iff.mpr ht)
  have hd := (Real.hasDerivAt_exp t).sub_const 1
  have hl := hd.log hp.ne'
  have raw := (hasDerivAt_id t).add (hd.mul ((hasDerivAt_id t).sub hl))
  convert raw using 1 <;> first | rfl | (dsimp [G₁]; field_simp [hp.ne']; ring)

private theorem deriv_G₁ {t : ℝ} (ht : 0 < t) : HasDerivAt G₁ (G₂ t) t := by
  have hp : 0 < exp t - 1 := sub_pos.mpr (one_lt_exp_iff.mpr ht)
  have hl := ((Real.hasDerivAt_exp t).sub_const 1).log hp.ne'
  have raw := (Real.hasDerivAt_exp t).mul ((hasDerivAt_id t).sub hl)
  convert raw using 1 <;> first | rfl | (dsimp [G₂]; field_simp [hp.ne']; ring)

private theorem concave_G : ConcaveOn ℝ (Ioi 0) G := by
  apply concaveOn_of_hasDerivWithinAt2_nonpos (f' := G₁) (f'' := G₂) (convex_Ioi _)
  · exact fun t ht => (deriv_G ht).continuousAt.continuousWithinAt
  · exact fun t ht => (deriv_G (interior_subset ht)).hasDerivWithinAt
  · exact fun t ht => (deriv_G₁ (interior_subset ht)).hasDerivWithinAt
  · intro t ht
    have ht0 : 0 < t := interior_subset ht
    have he := exp_pos t
    have hp : 0 < exp t - 1 := sub_pos.mpr (one_lt_exp_iff.mpr ht0)
    have h := log_le_sub_one_of_pos (div_pos he hp)
    rw [log_div he.ne' hp.ne', log_exp] at h
    have hi : exp t / (exp t - 1) - 1 = (exp t-1)⁻¹ := by field_simp; ring
    rw [hi] at h
    exact mul_nonpos_of_nonneg_of_nonpos he.le (sub_nonpos.mpr h)

private theorem G_at {x : ℝ} (hx : 0 < x) (hlt : x < 1) :
    G (-log x) = binEntropy x / x := by
  have hp : 0 < 1-x := sub_pos.mpr hlt
  have hquot : x⁻¹ - 1 = (1-x)/x := by field_simp
  rw [G, exp_neg, exp_log hx, hquot, log_div hp.ne' hx.ne']
  simp only [binEntropy, log_inv]
  field_simp
  ring

theorem weighted {x y : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    (binEntropy (x^2)*y/x + binEntropy (y^2)*x/y)/2 ≤ binEntropy (x*y) := by
  have xx0 : 0 < x^2 := by positivity
  have yy0 : 0 < y^2 := by positivity
  have xx1 : x^2 < 1 := by nlinarith [mul_pos hx0 (sub_pos.mpr hx1)]
  have yy1 : y^2 < 1 := by nlinarith [mul_pos hy0 (sub_pos.mpr hy1)]
  have xy0 := mul_pos hx0 hy0
  have xy1 : x*y < 1 := by nlinarith [mul_pos hx0 (sub_pos.mpr hy1)]
  have ha : -log (x^2) ∈ Ioi (0:ℝ) := neg_pos.mpr (log_neg xx0 xx1)
  have hb : -log (y^2) ∈ Ioi (0:ℝ) := neg_pos.mpr (log_neg yy0 yy1)
  have hc := concave_G.2 ha hb (show (0:ℝ) ≤ 1/2 by norm_num)
      (show (0:ℝ) ≤ 1/2 by norm_num) (show (1/2:ℝ)+1/2=1 by norm_num)
  have hm : (1/2:ℝ)*(-log (x^2))+(1/2:ℝ)*(-log (y^2)) = -log (x*y) := by
    rw [log_mul hx0.ne' hy0.ne', log_pow, log_pow]; ring
  simp only [smul_eq_mul, hm, G_at xx0 xx1, G_at yy0 yy1, G_at xy0 xy1] at hc
  let a := binEntropy (x^2)*y/x
  let b := binEntropy (y^2)*x/y
  have hav : (a+b)/2 ≤ binEntropy (x*y) := by
    dsimp [a,b]
    field_simp [hx0, hy0] at hc ⊢
    nlinarith only [hc]
  exact hav
end NagelRank.Diagonal
