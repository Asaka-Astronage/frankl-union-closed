module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Tactic

@[expose] public section

namespace Clock0905Private.EntropyDiagonal
end Clock0905Private.EntropyDiagonal
open Clock0905Private.EntropyDiagonal

namespace Frankl.Clock0905
open Real Set
noncomputable section

def _root_.Clock0905Private.EntropyDiagonal.slope (z : ℝ) := (log (1-exp z) - z) * exp z

set_option backward.isDefEq.respectTransparency false in
theorem concave_entropy_exp :
    ConcaveOn ℝ (Icc (log (1/4)) 0) (fun z => binEntropy (exp z)) := by
  apply concaveOn_of_hasDerivWithinAt2_nonpos (f' := slope)
    (f'' := fun z => exp z * ((log (1-exp z)-z) - 1/(1-exp z))) (convex_Icc ..)
  · fun_prop
  all_goals intro z hz; rw [interior_Icc] at hz
  all_goals have h1 : exp z < 1 := exp_lt_one_iff.mpr hz.2
  · have h := (hasDerivAt_binEntropy (exp_pos z).ne' h1.ne).comp z (hasDerivAt_exp z)
    apply HasDerivAt.hasDerivWithinAt
    unfold _root_.Clock0905Private.EntropyDiagonal.slope
    simp only [log_exp] at h
    exact h
  · have h := ((((hasDerivAt_const z (1:ℝ)).sub (hasDerivAt_exp z)).log
        (sub_pos.mpr h1).ne').sub (hasDerivAt_id z)).mul (hasDerivAt_exp z)
    apply HasDerivAt.hasDerivWithinAt
    convert h using 1
    · rfl
    · change exp z * ((log (1-exp z)-z)-1/(1-exp z)) =
        ((0-exp z)/(1-exp z)-1)*exp z+(log (1-exp z)-z)*exp z
      field_simp [(sub_pos.mpr h1).ne']; ring
  · have hl : 1/4 < exp z := (log_lt_iff_lt_exp (by norm_num)).mp hz.1
    have hlog : log (1-exp z)-z ≤ log 3 := by
      nth_rw 2 [← log_exp z]
      rw [← log_div (sub_pos.mpr h1).ne' (exp_pos z).ne']
      apply log_le_log (div_pos (sub_pos.mpr h1) (exp_pos z))
      rw [div_le_iff₀ (exp_pos z)]; linarith
    have hr : 4/3 ≤ 1/(1-exp z) := by
      rw [le_div_iff₀ (sub_pos.mpr h1)]; linarith
    exact mul_nonpos_of_nonneg_of_nonpos (exp_pos _).le (by linarith [Real.log_three_lt_d9])

theorem entropy_diagonal {x y : ℝ} (hx : x ∈ Icc (1/2:ℝ) 1) (hy : y ∈ Icc (1/2:ℝ) 1) :
    (binEntropy (x*x) + binEntropy (y*y))/2 ≤ binEntropy (x*y) := by
  have mem {a : ℝ} (ha : a ∈ Icc (1/2:ℝ) 1) : 2*log a ∈ Icc (log (1/4)) 0 := by
    have hap : 0 < a := lt_of_lt_of_le (by norm_num) ha.1
    rw [show 2*log a = log (a^2) by simp [log_pow]]
    constructor
    · apply log_le_log (by norm_num)
      nlinarith only [mul_self_le_mul_self (by norm_num : (0:ℝ) ≤ 1/2) ha.1]
    · exact log_nonpos (sq_nonneg _) (by nlinarith only [mul_self_le_mul_self hap.le ha.2])
  have h := concave_entropy_exp.2 (mem hx) (mem hy)
    (show (0:ℝ) ≤ 1/2 by norm_num) (show (0:ℝ) ≤ 1/2 by norm_num) (by norm_num)
  simp only [smul_eq_mul] at h
  have hxp : 0<x := lt_of_lt_of_le (by norm_num) hx.1
  have hyp : 0<y := lt_of_lt_of_le (by norm_num) hy.1
  rw [show 1/2*(2*log x)+1/2*(2*log y) = log x+log y by ring,exp_add,
    two_mul,two_mul,exp_add,exp_add,exp_log hxp,exp_log hyp] at h
  linarith only [h]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.entropy_diagonal
