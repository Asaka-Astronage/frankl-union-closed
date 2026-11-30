module

public import Scalar
public import Low
public import Deficit
public import Mathlib.Analysis.Complex.ExponentialBounds
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl.Scalar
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

theorem alpha_range {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) : alpha x ∈ Set.Icc (0:ℝ) 1 := by
  unfold alpha
  exact ⟨le_min zero_le_one (div_nonneg (mul_nonneg (by norm_num) (binEntropy_nonneg hx.1 hx.2)) hx.1),
    min_le_left ..⟩

theorem amp_nonneg {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) : 0 ≤ amp x :=
  mul_nonneg (alpha_range hx).1 (sqrt_nonneg _)

private theorem of_clipped_square {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1)
    (h : Deficit.deficit x ≤ (37/100*clippedAmp x)^2) :
    Deficit.deficit x ≤ (115/1000*amp x+37/100*clippedAmp x)^2 := by
  have hn : 0 ≤ clippedAmp x := sqrt_nonneg _
  exact h.trans (pow_le_pow_left₀ (by positivity) (le_add_of_nonneg_left
    (mul_nonneg (by norm_num) (amp_nonneg hx))) 2)

private theorem left_positive {x : ℝ} (hx : 0 < x) (hs : x ≤ 1/1000000) : ScalarAt x := by
  have xx : x ∈ Set.Icc (0:ℝ) 1 := ⟨hx.le,by linarith⟩
  have x2 : x^2 ∈ Set.Icc (0:ℝ) 1 := ⟨sq_nonneg _,pow_le_one₀ xx.1 xx.2⟩
  have ht := log_small hx hs
  have lo := (h_sandwich xx).1
  obtain ⟨lo2,up2⟩ := h_sandwich x2
  rw [log_pow] at lo2 up2
  norm_num only [Nat.cast_ofNat] at lo2 up2
  have sqrt_le : √(binEntropy (x^2)) ≤ binEntropy x := by
    refine (Real.sqrt_le_iff.mpr ⟨mul_nonneg hx.le (by linarith : 0 ≤ -log x), ?_⟩).trans lo
    have hl : 1-2*log x ≤ (-log x)^2 := by nlinarith [sq_nonneg ((-log x)-2)]
    nlinarith only [up2, mul_le_mul_of_nonneg_left hl (sq_nonneg x)]
  have αx := alpha_range xx
  have hn := binEntropy_nonneg xx.1 xx.2
  constructor
  · have hA := mul_le_mul_of_nonneg_left sqrt_le αx.1
    unfold amp
    nlinarith only [hA, hn, mul_nonneg αx.1 hn]
  · have hm : 0 ≤ FranklClipped.mark x ∧ FranklClipped.mark x ≤ x := by
      unfold FranklClipped.mark
      have slope : 0 ≤ (1-FranklClipped.cutoff)/FranklClipped.cutoff ∧
          (1-FranklClipped.cutoff)/FranklClipped.cutoff ≤ 1 := by norm_num [FranklClipped.cutoff]
      exact ⟨le_min (mul_nonneg slope.1 hx.le) (sub_nonneg.mpr xx.2),
        (min_le_left ..).trans (mul_le_of_le_one_left hx.le slope.2)⟩
    have vr : FranklClipped.rate x x ≤ 2*x^2 := by
      unfold FranklClipped.rate
      nlinarith [mul_self_le_mul_self hm.1 hm.2]
    have vl : x^2 ≤ FranklClipped.rate x x := by
      unfold FranklClipped.rate
      nlinarith [sq_nonneg (FranklClipped.mark x)]
    have sm : 2*x^2 ≤ 2⁻¹ := by nlinarith [mul_self_le_mul_self hx.le hs]
    have hmono := binEntropy_strictMonoOn.monotoneOn
      (show x^2 ∈ Set.Icc (0:ℝ) 2⁻¹ from ⟨x2.1,vl.trans (vr.trans sm)⟩)
      (show FranklClipped.rate x x ∈ Set.Icc (0:ℝ) 2⁻¹ from ⟨x2.1.trans vl,vr.trans sm⟩) vl
    have ampSq : (clippedAmp x)^2 = binEntropy (FranklClipped.rate x x) :=
      sq_sqrt (binEntropy_nonneg (diag_range xx).1 (diag_range xx).2)
    apply of_clipped_square xx
    rw [mul_pow,ampSq]
    have := (Deficit.deficit_range xx).2
    nlinarith only [this, hmono, lo2, mul_nonneg (sq_nonneg x) (show 0 ≤ -log x-13 by linarith),
      sq_nonneg x]

private theorem right_positive {x : ℝ} (hx : x < 1) (hs : 999999/1000000 ≤ x) : ScalarAt x := by
  have xx : x ∈ Set.Icc (0:ℝ) 1 := ⟨by linarith,hx.le⟩
  let y := 1-x
  have yp : 0 < y := sub_pos.mpr hx
  have ys : y ≤ 1/1000000 := by dsimp [y]; linarith
  have ht := log_small yp ys
  have s2 : 1-x^2 ≤ 2/1000000 := by nlinarith [sq_nonneg (1-x)]
  have e2 := pow_le_one₀ xx.1 xx.2 (n:=2)
  have hsmall := binEntropy_strictMonoOn.monotoneOn
    (show 1-x^2 ∈ Set.Icc (0:ℝ) 2⁻¹ from ⟨by linarith, by linarith⟩)
    (show (2/1000000:ℝ) ∈ Set.Icc (0:ℝ) 2⁻¹ by norm_num) s2
  rw [binEntropy_one_sub] at hsmall
  have hb := (h_sandwich (p:=2/1000000) (by norm_num)).2
  rw [log_div (by norm_num) (by norm_num)] at hb
  have ksmall : √(binEntropy (x^2)) ≤ 1/100 := by
    apply sqrt_le_iff.mpr
    exact ⟨by norm_num, by linarith only [hsmall, hb, log_million.2, log_two_gt_d9]⟩
  have xn : (0:ℝ) < x := by linarith
  have nonnegH := binEntropy_nonneg xx.1 xx.2
  have a0 := (alpha_range xx).1
  constructor
  · have h := min_le_right 1 ((246/100)*binEntropy x/x)
    change alpha x ≤ _ at h
    have a := (le_div_iff₀ xn).mp h
    have out := mul_le_mul_of_nonneg_left ksmall a0
    unfold amp
    nlinarith only [out, a, mul_nonneg a0 (show 0 ≤ x-1/2 by linarith), nonnegH,
      mul_nonneg a0 nonnegH]
  · have hm : FranklClipped.mark x = 1-x := by
      apply min_eq_right
      norm_num [FranklClipped.cutoff]
      linarith
    have vr : 1-FranklClipped.rate x x = 2*x*y := by
      unfold FranklClipped.rate
      rw [hm]
      dsimp [y]; ring
    have hlow : y ≤ 2*x*y := by nlinarith only [mul_nonneg (show 0 ≤ 2*x-1 by linarith) yp.le]
    have hhigh : 2*x*y ≤ 2*y := by nlinarith only [mul_nonneg (sub_nonneg.mpr xx.2) yp.le]
    have left := (h_sandwich (p:=2*x*y) ⟨yp.le.trans hlow,by linarith⟩).1
    have hlog := log_le_log (yp.trans_le hlow) hhigh
    rw [log_mul (x := (2:ℝ)) (by norm_num) yp.ne'] at hlog
    have hv : 12*y ≤ binEntropy (FranklClipped.rate x x) := by
      rw [← binEntropy_one_sub (FranklClipped.rate x x),vr]
      have hz : 12 ≤ -log (2*x*y) := by linarith [log_two_lt_d9]
      nlinarith only [left, mul_le_mul_of_nonneg_left hz (yp.le.trans hlow), hlow]
    apply of_clipped_square xx
    unfold clippedAmp Deficit.deficit
    rw [mul_pow, sq_sqrt (binEntropy_nonneg (diag_range xx).1 (diag_range xx).2)]
    have db := FranklLow.deficit_bound x xx
    change _ ≤ 2*y*log 2 at db
    nlinarith only [hv,db,mul_le_mul_of_nonneg_left log_two_lt_d9.le yp.le,yp.le]

theorem left_end {x : ℝ} (hx : 0 ≤ x) (hs : x ≤ 1/1000000) : ScalarAt x := by
  rcases hx.eq_or_lt with h | h
  · subst x; norm_num [ScalarAt,amp,alpha,clippedAmp,FranklClipped.rate,FranklClipped.mark]
  · exact left_positive h hs

theorem right_end {x : ℝ} (hs : 999999/1000000 ≤ x) (hx : x ≤ 1) : ScalarAt x := by
  rcases hx.eq_or_lt with h | h
  · subst x; norm_num [ScalarAt,amp,alpha,clippedAmp,FranklClipped.rate,FranklClipped.mark,
      FranklClipped.cutoff]
  · exact right_positive h hs

end Frankl.Scalar
#print axioms Frankl.Scalar.left_end
#print axioms Frankl.Scalar.right_end
