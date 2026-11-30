module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.Tactic
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

@[expose] public section

namespace FranklDiagonal
open Real Set

/-- The normalized entropy at an exponential argument. -/
noncomputable def G (t : ℝ) := t + (exp t - 1)*(t - log (exp t - 1))
noncomputable def G₁ (t : ℝ) := exp t*(t - log (exp t - 1))
noncomputable def G₂ (t : ℝ) := exp t*(t - log (exp t - 1) - (exp t - 1)⁻¹)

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

theorem entropy_product_diagonal (x y : ℝ) (hx : x ∈ Icc (0:ℝ) 1)
    (hy : y ∈ Icc (0:ℝ) 1) :
    sqrt (binEntropy (x^2) * binEntropy (y^2)) ≤ binEntropy (x*y) := by
  rcases eq_or_lt_of_le hx.1 with hx0 | hx0
  · subst x; simp
  rcases eq_or_lt_of_le hy.1 with hy0 | hy0
  · subst y; simp
  rcases eq_or_lt_of_le hx.2 with hx1 | hx1
  · subst x; simpa using binEntropy_nonneg hy.1 hy.2
  rcases eq_or_lt_of_le hy.2 with hy1 | hy1
  · subst y; simpa using binEntropy_nonneg hx.1 hx.2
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
  have ha0 : 0 ≤ a := div_nonneg (mul_nonneg (binEntropy_nonneg xx0.le xx1.le) hy0.le) hx0.le
  have hb0 : 0 ≤ b := div_nonneg (mul_nonneg (binEntropy_nonneg yy0.le yy1.le) hx0.le) hy0.le
  have hab : a*b=binEntropy (x^2)*binEntropy (y^2) := by
    dsimp [a,b]; field_simp
  apply sqrt_le_iff.mpr
  refine ⟨binEntropy_nonneg xy0.le xy1.le, ?_⟩
  rw [← hab]
  calc
    a*b ≤ ((a+b)/2)^2 := by nlinarith [sq_nonneg (a-b)]
    _ ≤ _ := pow_le_pow_left₀ (by positivity) hav 2

private theorem log_of_positive_concave {f : ℝ → ℝ} {D : Set ℝ}
    (hf : ConcaveOn ℝ D f) (hp : ∀ t ∈ D, 0 < f t) :
    ConcaveOn ℝ D (fun t => log (f t)) := by
  refine ⟨hf.1, ?_⟩
  intro x hx y hy a b ha hb hab
  have hc := strictConcaveOn_log_Ioi.concaveOn.2 (hp _ hx) (hp _ hy) ha hb hab
  have hpos : 0 < a • f x + b • f y :=
    (convex_Ioi (0:ℝ)) (hp _ hx) (hp _ hy) ha hb hab
  exact hc.trans (log_le_log hpos (hf.2 hx hy ha hb hab))

theorem concave_log_entropy_exp :
    ConcaveOn ℝ (Iio (0:ℝ)) (fun t => log (binEntropy (exp t))) := by
  have he {x : ℝ} (hx : x < 0) :
      log (binEntropy (exp x)) = log (G (-x)) + x := by
    have hp := exp_pos x
    have h1 := exp_lt_one_iff.mpr hx
    have hg := G_at hp h1
    rw [log_exp] at hg
    rw [hg, log_div (binEntropy_pos hp h1).ne' hp.ne', log_exp]
    ring
  have hg := log_of_positive_concave concave_G (by
    intro t ht
    have hn : -t < 0 := neg_neg_of_pos ht
    have h := G_at (exp_pos (-t)) (exp_lt_one_iff.mpr hn)
    rw [log_exp, neg_neg] at h
    rw [h]
    exact div_pos (binEntropy_pos (exp_pos _) (exp_lt_one_iff.mpr hn)) (exp_pos _))
  refine ⟨convex_Iio _, ?_⟩
  intro x hx y hy a b ha hb hab
  have hxy : a • x + b • y ∈ Iio (0:ℝ) := convex_Iio _ hx hy ha hb hab
  have hx' : -x ∈ Ioi (0:ℝ) := by change 0 < -x; exact neg_pos.mpr (show x < 0 from hx)
  have hy' : -y ∈ Ioi (0:ℝ) := by change 0 < -y; exact neg_pos.mpr (show y < 0 from hy)
  have h := hg.2 hx' hy' ha hb hab
  simp only [smul_eq_mul, mul_neg, ← neg_add] at h
  change a*log (binEntropy (exp x))+b*log (binEntropy (exp y)) ≤
    log (binEntropy (exp (a*x+b*y)))
  rw [he (x:=x) hx, he (x:=y) hy, he (x:=a*x+b*y) hxy]
  linarith only [h]

theorem concave_log_right_entropy :
    ConcaveOn ℝ (Iio (0:ℝ)) (fun t => log (binEntropy ((1+exp t)/2))) := by
  apply log_of_positive_concave
  · refine ⟨convex_Iio _, ?_⟩
    intro x hx y hy a b ha hb hab
    have bounds {t : ℝ} (ht : t < 0) :
        (1+exp t)/2 ∈ Icc (2⁻¹:ℝ) 1 := by
      constructor <;> nlinarith [exp_pos t, exp_lt_one_iff.mpr ht]
    have hxc := bounds hx
    have hyc := bounds hy
    have hi : Icc (2⁻¹:ℝ) 1 ⊆ Icc (0:ℝ) 1 :=
      Icc_subset_Icc_left (by norm_num)
    have he := convexOn_exp.2 (mem_univ x) (mem_univ y) ha hb hab
    have hp := strictConcave_binEntropy.concaveOn.2 (hi hxc) (hi hyc) ha hb hab
    refine hp.trans (binEntropy_strictAntiOn.antitoneOn (bounds (convex_Iio _ hx hy ha hb hab))
      ((convex_Icc _ _) hxc hyc ha hb hab) ?_)
    change (1 + exp (a*x+b*y))/2 ≤ a*((1+exp x)/2)+b*((1+exp y)/2)
    simp only [smul_eq_mul] at he
    linarith only [he, hab]
  · intro x hx
    apply binEntropy_pos
    · positivity
    · linarith [exp_lt_one_iff.mpr hx]

end FranklDiagonal

#print axioms FranklDiagonal.entropy_product_diagonal

#print axioms FranklDiagonal.concave_log_entropy_exp
#print axioms FranklDiagonal.concave_log_right_entropy
