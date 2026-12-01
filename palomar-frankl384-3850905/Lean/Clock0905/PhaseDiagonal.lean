module

public import Diagonal
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Clock0905Private.PhaseDiagonal
end Clock0905Private.PhaseDiagonal
open Clock0905Private.PhaseDiagonal

namespace Frankl.Clock0905.Clipping
open Real Set FranklDiagonal

theorem _root_.Clock0905Private.PhaseDiagonal.four {f : ℝ → ℝ} (hf : ConcaveOn ℝ (Iio 0) f)
    {A B C D : ℝ} (hD : D < 0) (hAB : A ≤ B) (hBD : B ≤ D) (hs : A+D=B+C) :
    f A + f D ≤ f B + f C := by
  rcases eq_or_lt_of_le (hAB.trans hBD) with h | h
  · have := le_antisymm hAB (hBD.trans h.ge)
    have : C = A := by linarith
    rw [this, ← h, ‹A = B›.symm]
  let p := (D-B)/(D-A)
  let q := (B-A)/(D-A)
  have hp : 0 ≤ p := div_nonneg (by linarith) (by linarith)
  have hq : 0 ≤ q := div_nonneg (by linarith) (by linarith)
  have hn : D-A ≠ 0 := by linarith
  have hsum : p+q=1 := by dsimp [p,q]; field_simp; ring
  have hB : p*A+q*D=B := by dsimp [p,q]; field_simp; ring
  have hC : q*A+p*D=C := by rw [show C=A+D-B by linarith]; dsimp [p,q]; field_simp; ring
  have hA : A ∈ Iio (0:ℝ) := h.trans hD
  have h1 := hf.2 hA (show D ∈ Iio (0:ℝ) from hD) hp hq hsum
  have h2 := hf.2 hA (show D ∈ Iio (0:ℝ) from hD) hq hp (by linarith : q+p=1)
  simp only [smul_eq_mul, hB, hC] at h1 h2
  linarith only [h1,h2,congrArg (fun z => z*f A) hsum,congrArg (fun z => z*f D) hsum]

theorem _root_.Clock0905Private.PhaseDiagonal.rectangle {f : ℝ → ℝ} (hf : ConcaveOn ℝ (Iio 0) (fun t => f (exp t)))
    {u v s t : ℝ} (hu : 0 < u) (huv : u ≤ v) (hs : 0 < s) (hst : s ≤ t) (hlt : v*t < 1) :
    f (u*s) + f (v*t) ≤ f (u*t) + f (v*s) := by
  have hv := hu.trans_le huv
  have ht := hs.trans_le hst
  have h := four hf (log_neg (mul_pos hv ht) hlt)
    (log_le_log (mul_pos hu hs) (mul_le_mul_of_nonneg_left hst hu.le))
    (log_le_log (mul_pos hu ht) (mul_le_mul_of_nonneg_right huv ht.le))
    (show log (u*s)+log (v*t)=log (u*t)+log (v*s) by
      simp only [log_mul hu.ne' hs.ne',log_mul hv.ne' ht.ne',log_mul hu.ne' ht.ne',log_mul hv.ne' hs.ne']; ring)
  simpa only [exp_log (mul_pos hu hs),exp_log (mul_pos hv ht),
    exp_log (mul_pos hu ht),exp_log (mul_pos hv hs)] using h

structure Threshold where
  val : ℝ
  half_lt : 1/2 < val
  lt_one : val < 1

theorem Threshold.pos (a : Threshold) : 0 < a.val := by linarith [a.half_lt]

noncomputable def Threshold.ratio (a : Threshold) := (1-a.val)/a.val
noncomputable def Threshold.mark (a : Threshold) (x : ℝ) := min (a.ratio*x) (1-x)
noncomputable def Threshold.rate (a : Threshold) (x y : ℝ) := x*y + a.mark x*a.mark y
noncomputable def Threshold.F (a : Threshold) (x y : ℝ) := log (binEntropy (a.rate x y))

variable {a : Threshold}
local notation "cutoff" => a.val
local notation "L" => a.ratio
local notation "mark" => a.mark
local notation "rate" => a.rate
local notation "F" => a.F

theorem _root_.Clock0905Private.PhaseDiagonal.ratio_pos (a : Threshold) : 0 < a.ratio :=
  div_pos (sub_pos.mpr a.lt_one) a.pos

theorem _root_.Clock0905Private.PhaseDiagonal.ratio_lt (a : Threshold) : a.ratio < 1 := by
  apply (div_lt_one a.pos).mpr
  linarith [a.half_lt]

theorem _root_.Clock0905Private.PhaseDiagonal.ml {x : ℝ} (hx : x ≤ cutoff) : mark x = L*x := by
  apply min_eq_left
  rw [Threshold.ratio, div_mul_eq_mul_div, div_le_iff₀ a.pos]
  linarith only [hx]
theorem _root_.Clock0905Private.PhaseDiagonal.mr {x : ℝ} (hx : cutoff ≤ x) : mark x = 1-x := by
  apply min_eq_right
  rw [Threshold.ratio, div_mul_eq_mul_div, le_div_iff₀ a.pos]
  linarith only [hx]
theorem _root_.Clock0905Private.PhaseDiagonal.left_formula {x y : ℝ} (hx : x ≤ cutoff) (hy : y ≤ cutoff) :
    rate x y = x*((1+L^2)*y) := by rw [Threshold.rate, ml hx, ml hy]; ring
theorem _root_.Clock0905Private.PhaseDiagonal.mix_formula {x y : ℝ} (hx : x ≤ cutoff) (hy : cutoff ≤ y) :
    rate x y = x*(L+(1-L)*y) := by rw [Threshold.rate, ml hx, mr hy]; ring
theorem _root_.Clock0905Private.PhaseDiagonal.right_formula {x y : ℝ} (hx : cutoff ≤ x) (hy : cutoff ≤ y) :
    rate x y = (1+(2*x-1)*(2*y-1))/2 := by rw [Threshold.rate,mr hx,mr hy]; ring
theorem _root_.Clock0905Private.PhaseDiagonal.rate_comm (x y : ℝ) : rate x y=rate y x := by unfold Threshold.rate; ring

theorem _root_.Clock0905Private.PhaseDiagonal.left_pair {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) (hy : y ≤ cutoff) :
    F x x + F y y ≤ 2*F x y := by
  have hL : 0 < 1+L^2 := by positivity
  have hxc := hxy.trans hy
  have hlt : y*((1+L^2)*y) < 1 := calc
    _ ≤ cutoff*((1+L^2)*cutoff) := mul_le_mul hy (mul_le_mul_of_nonneg_left hy hL.le)
      (mul_nonneg hL.le (hx.trans_le hxy).le) ((hx.trans_le hxc).le)
    _ < 1 := by
      have id : cutoff*((1+L^2)*cutoff) = cutoff^2+(1-cutoff)^2 := by
        dsimp [Threshold.ratio]; field_simp [a.pos.ne']
      rw [id]; nlinarith only [mul_pos a.pos (sub_pos.mpr a.lt_one)]
  have h := rectangle (f := fun z => log (binEntropy z)) concave_log_entropy_exp
    hx hxy (mul_pos hL hx) (mul_le_mul_of_nonneg_left hxy hL.le) hlt
  rw [show y*((1+L^2)*x)=x*((1+L^2)*y) by ring] at h
  simpa only [Threshold.F,left_formula hxc hxc,left_formula hy hy,left_formula hxc hy,two_mul] using h

theorem _root_.Clock0905Private.PhaseDiagonal.right_pair {x y : ℝ} (hx : cutoff ≤ x) (hxy : x ≤ y) (hy : y < 1) :
    F x x + F y y ≤ 2*F x y := by
  have hx0 : 0 < 2*x-1 := by linarith [a.half_lt]
  have hle : 2*x-1 ≤ 2*y-1 := by linarith
  have h1 : 2*y-1 < 1 := by linarith
  have h2 : (2*y-1)*(2*y-1)<1 := by nlinarith [mul_pos (hx0.trans_le hle) (sub_pos.mpr h1)]
  have h := rectangle (f := fun z => log (binEntropy ((1+z)/2))) concave_log_right_entropy
    hx0 hle hx0 hle h2
  rw [mul_comm (2*y-1) (2*x-1)] at h
  simpa only [Threshold.F,right_formula hx hx,right_formula (hx.trans hxy) (hx.trans hxy),
    right_formula hx (hx.trans hxy),two_mul] using h

theorem _root_.Clock0905Private.PhaseDiagonal.mixed_pair {x y : ℝ} (hx : 0 < x) (hxl : x ≤ cutoff)
    (hyr : cutoff ≤ y) (hy : y < 1) : F x x + F y y ≤ 2*F x y := by
  have hh := a.pos
  have h1 := a.lt_one
  have hlam : 0 < L := ratio_pos a
  have hsl : 0 < 1-L := sub_pos.mpr (ratio_lt a)
  have hq : 0 < L+(1-L)*cutoff := by positivity
  have he : L+(1-L)*cutoff ≤ L+(1-L)*y := by gcongr
  have ht : L+(1-L)*y < 1 := by nlinarith [mul_pos hsl (sub_pos.mpr hy)]
  have hlt : cutoff*(L+(1-L)*y)<1 := by nlinarith [mul_pos hh (sub_pos.mpr ht)]
  have h := rectangle (f := fun z => log (binEntropy z)) concave_log_entropy_exp
    hx hxl hq he hlt
  have cross : F x cutoff + F cutoff y ≤ F x y + F cutoff cutoff := by
    simpa only [Threshold.F,mix_formula hxl le_rfl,mix_formula le_rfl hyr,
      mix_formula hxl hyr,mix_formula le_rfl le_rfl] using h
  linarith only [cross, left_pair hx hxl le_rfl, right_pair le_rfl hyr hy]

theorem _root_.Clock0905Private.PhaseDiagonal.interior_pair {x y : ℝ} (hx : 0 < x) (hx1 : x < 1)
    (hy : 0 < y) (hy1 : y < 1) : F x x + F y y ≤ 2*F x y := by
  have ordered {v w : ℝ} (hv : 0 < v) (hw : w < 1) (hle : v ≤ w) :
      F v v + F w w ≤ 2*F v w := by
    rcases le_total w cutoff with hl | hr
    · exact left_pair hv hle hl
    rcases le_total cutoff v with hl | hl
    · exact right_pair hl hle hw
    exact mixed_pair hv hl hr hw
  rcases le_total x y with h | h
  · exact ordered hx hy1 h
  · simpa only [Threshold.F,rate_comm (a:=a) y x,add_comm (log (binEntropy (rate y y)))] using ordered hy hx1 h

theorem _root_.Clock0905Private.PhaseDiagonal.rate_mem {x y : ℝ} (hx : 0 < x) (hx1 : x < 1)
    (hy : 0 < y) (hy1 : y < 1) : rate x y ∈ Ioo (0:ℝ) 1 := by
  have props {t : ℝ} (ht : 0 < t) (ht1 : t < 1) : 0 ≤ mark t ∧ mark t ≤ t ∧ mark t ≤ 1-t := by
    have hm : 0 ≤ L := (ratio_pos a).le
    have hn : L ≤ 1 := (ratio_lt a).le
    exact ⟨le_min (mul_nonneg hm ht.le) (by linarith),
      (min_le_left _ _).trans (by simpa using mul_le_mul_of_nonneg_right hn ht.le),min_le_right _ _⟩
  have tx := props hx hx1
  have ty := props hy hy1
  exact ⟨add_pos_of_pos_of_nonneg (mul_pos hx hy) (mul_nonneg tx.1 ty.1),
    by unfold Threshold.rate; nlinarith [mul_le_mul tx.2.1 ty.2.2 ty.1 hx.le]⟩

theorem clipped_diagonal (x y : ℝ) (hx : x ∈ Icc (0:ℝ) 1) (hy : y ∈ Icc (0:ℝ) 1) :
    sqrt (binEntropy (rate x x)*binEntropy (rate y y)) ≤ binEntropy (rate x y) := by
  have mzero : mark 0=0 := by norm_num [Threshold.mark]
  have mone : mark 1=0 := by simp [Threshold.mark,(ratio_pos a).le]
  rcases eq_or_lt_of_le hx.1 with h | hx0
  · subst x; simp [Threshold.rate,mzero]
  rcases eq_or_lt_of_le hy.1 with h | hy0
  · subst y; simp [Threshold.rate,mzero]
  rcases eq_or_lt_of_le hx.2 with h | hx1
  · subst x; simpa [Threshold.rate,mone] using binEntropy_nonneg hy.1 hy.2
  rcases eq_or_lt_of_le hy.2 with h | hy1
  · subst y; simpa [Threshold.rate,mone] using binEntropy_nonneg hx.1 hx.2
  have ep {v w : ℝ} (hv : 0 < v) (hv1 : v < 1) (hw : 0 < w) (hw1 : w < 1) :
      0 < binEntropy (rate v w) := by
    have q := rate_mem (a:=a) hv hv1 hw hw1
    exact binEntropy_pos q.1 q.2
  apply sqrt_le_iff.mpr
  refine ⟨(ep hx0 hx1 hy0 hy1).le, ?_⟩
  have h := exp_le_exp.mpr (interior_pair (a:=a) hx0 hx1 hy0 hy1)
  simpa only [Threshold.F,two_mul,exp_add,exp_log (ep hx0 hx1 hx0 hx1),
    exp_log (ep hy0 hy1 hy0 hy1),exp_log (ep hx0 hx1 hy0 hy1),sq] using h

end Frankl.Clock0905.Clipping
#print axioms Frankl.Clock0905.Clipping.clipped_diagonal
