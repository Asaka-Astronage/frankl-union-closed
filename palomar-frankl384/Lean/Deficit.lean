module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Tactic
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl.Deficit
open Real Finset Filter

noncomputable def weight (n : ℕ) : ℝ := 1 / ((n+1:ℝ)*(n+2:ℝ))
noncomputable def feature (x : ℝ) (n : ℕ) : ℝ := x*(1-x^(n+1))

private theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

private theorem weights : HasSum weight 1 := by
  apply (hasSum_iff_tendsto_nat_of_nonneg (fun n => (weight_pos n).le) 1).mpr
  have term (n : ℕ) : weight n = (1 / ((n:ℝ)+1)) - (1/((n+1:ℕ)+1:ℝ)) := by
    unfold weight
    push_cast
    field_simp
    ring
  simp_rw [term, sum_range_sub' (fun n : ℕ => 1/((n:ℝ)+1))]
  simpa using (tendsto_const_nhds (x:=(1:ℝ))).sub
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜:=ℝ))

private theorem powerSum {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) :
    HasSum (fun n => weight n * x^(n+2)) (x+(1-x)*log (1-x)) := by
  rcases hx.2.eq_or_lt with h | h
  · subst x; simpa using weights
  have series := Real.hasSum_pow_div_log_of_abs_lt_one (x:=x) (by rwa [abs_of_nonneg hx.1])
  have tail := (hasSum_nat_add_iff' 1).mpr series
  simp only [sum_range_one, zero_add, Nat.cast_zero, pow_one, div_one] at tail
  have eqsum := (series.mul_left x).sub tail
  convert eqsum.congr_fun (g:=fun n => weight n*x^(n+2)) (fun n => ?_) using 1
  · ring
  · unfold weight
    push_cast
    rw [pow_succ x (n+1)]
    field_simp
    ring

noncomputable def kernel (x y : ℝ) := x*binEntropy y + y*binEntropy x - binEntropy (x*y)
noncomputable def deficit (x : ℝ) := 2*x*binEntropy x-binEntropy (x^2)

/-- Positive-feature expansion of the entropy deficit of the independent product. -/
theorem kernel_hasSum {x y : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (hy : y ∈ Set.Icc (0:ℝ) 1) :
    HasSum (fun n => weight n*feature x n*feature y n) (kernel x y) := by
  have hxy : x*y ∈ Set.Icc (0:ℝ) 1 := ⟨mul_nonneg hx.1 hy.1, (mul_le_mul_of_nonneg_right hx.2 hy.1).trans (by simpa using hy.2)⟩
  have h := (((weights.mul_left (x*y)).sub ((powerSum hx).mul_left y)).sub
    ((powerSum hy).mul_left x)).add (powerSum hxy)
  rcases eq_or_ne x 0 with rfl | xn
  · simp [feature,kernel]
  rcases eq_or_ne y 0 with rfl | yn
  · simp [feature,kernel]
  convert h.congr_fun (g:=fun n => weight n*feature x n*feature y n) (fun n => ?_) using 1
  · simp only [kernel, binEntropy, log_inv, log_mul xn yn]
    ring
  · simp only [feature, mul_pow, pow_succ x (n+1), pow_succ y (n+1)]
    ring

private theorem diagonal_hasSum {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) :
    HasSum (fun n => weight n * feature x n * feature x n) (deficit x) := by
  convert kernel_hasSum hx hx using 1
  unfold deficit kernel
  rw [pow_two]
  ring

private theorem feature_range {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (n : ℕ) :
    feature x n ∈ Set.Icc (0:ℝ) x := by
  unfold feature
  exact ⟨mul_nonneg hx.1 (sub_nonneg.mpr (pow_le_one₀ hx.1 hx.2)),
    mul_le_of_le_one_right hx.1 (by linarith only [pow_nonneg hx.1 (n+1)])⟩

theorem deficit_range {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) : deficit x ∈ Set.Icc (0:ℝ) (x^2) := by
  refine ⟨(diagonal_hasSum hx).nonneg (fun n => by
    have := (weight_pos n).le
    have := (feature_range hx n).1
    positivity), ?_⟩
  have bound := hasSum_le (g:=fun n => x^2 * weight n) (fun n => ?_)
    (diagonal_hasSum hx) (weights.mul_left (x^2))
  · simpa using bound
  · calc
      _ = weight n * (feature x n)^2 := by ring
      _ ≤ weight n * x^2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (feature_range hx n).1 (feature_range hx n).2 2) (weight_pos n).le
      _ = _ := mul_comm ..

theorem kernel_le_sqrt {x y : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (hy : y ∈ Set.Icc (0:ℝ) 1) :
    kernel x y ≤ √(deficit x)*√(deficit y) := by
  have hquad (t : ℝ) : 0 ≤ deficit x*(t*t) + (2*kernel x y)*t + deficit y := by
    have h := (((diagonal_hasSum hx).mul_left (t*t)).add
      ((kernel_hasSum hx hy).mul_left (2*t))).add (diagonal_hasSum hy)
    have := h.nonneg (fun n => by
      nlinarith only [mul_nonneg (weight_pos n).le (sq_nonneg (t*feature x n + feature y n))])
    linarith only [this]
  have hr := discrim_le_zero hquad
  unfold discrim at hr
  have sq : (kernel x y)^2 ≤ deficit x * deficit y := by linarith only [hr]
  rw [← Real.sqrt_mul (deficit_range hx).1]
  exact Real.le_sqrt_of_sq_le sq

end Frankl.Deficit
#print axioms Frankl.Deficit.deficit_range
#print axioms Frankl.Deficit.kernel_le_sqrt
