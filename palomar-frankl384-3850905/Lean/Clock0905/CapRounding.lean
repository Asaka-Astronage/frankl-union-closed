module

public import Clock0905.AdaptiveCharge
public import Mathlib.Analysis.Calculus.Deriv.MeanValue

@[expose] public section

namespace Clock0905Private.CapRounding
end Clock0905Private.CapRounding
open Clock0905Private.CapRounding

namespace Frankl.Clock0905
open Real Set
noncomputable section

/-- A differentiable function whose slope changes sign at a maximizer outside or
inside the bias interval always maximizes at its projection onto that interval. -/
theorem _root_.Clock0905Private.CapRounding.maximal_at_clamp {B w : ℝ} (hB : 0 ≤ B) (f d : ℝ → ℝ)
    (der : ∀ z ∈ Icc 0 B, HasDerivAt f (d z) z)
    (inc : ∀ z ∈ Icc 0 B, z ≤ w → 0 ≤ d z)
    (dec : ∀ z ∈ Icc 0 B, w ≤ z → d z ≤ 0)
    {s : ℝ} (hs : s ∈ Icc 0 B) :
    f s ≤ f (min B (max 0 w)) := by
  let c := min B (max 0 w)
  have hc : c ∈ Icc 0 B := ⟨le_min hB (le_max_left ..), min_le_left ..⟩
  rcases lt_trichotomy s c with h | h | h
  · have cw : c ≤ w := by
      by_cases hn : 0 ≤ w
      · simp [c, max_eq_right hn]
      · have := hs.1.trans_lt h; simp [c, max_eq_left (le_of_not_ge hn),min_eq_right hB] at this
    have sub : Icc s c ⊆ Icc 0 B := Icc_subset_Icc hs.1 hc.2
    have m : MonotoneOn f (Icc s c) := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc ..)
      (fun z hz => (der z (sub hz)).continuousAt.continuousWithinAt)
      (fun z hz => (der z (sub (interior_subset hz))).hasDerivWithinAt)
      (fun z hz => inc z (sub (interior_subset hz)) ((interior_subset hz).2.trans cw))
    exact m (left_mem_Icc.mpr h.le) (right_mem_Icc.mpr h.le) h.le
  · exact le_of_eq (congrArg f h)
  · have wc : w ≤ c := by
      by_cases hb : max 0 w ≤ B
      · simp [c,min_eq_right hb]
      · have := h.trans_le hs.2; simp [c,min_eq_left (le_of_not_ge hb)] at this
    have sub : Icc c s ⊆ Icc 0 B := Icc_subset_Icc hc.1 hs.2
    have m : AntitoneOn f (Icc c s) := antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc ..)
      (fun z hz => (der z (sub hz)).continuousAt.continuousWithinAt)
      (fun z hz => (der z (sub (interior_subset hz))).hasDerivWithinAt)
      (fun z hz => dec z (sub (interior_subset hz)) (wc.trans (interior_subset hz).1))
    exact m (left_mem_Icc.mpr h.le) (right_mem_Icc.mpr h.le) h.le

theorem _root_.Clock0905Private.CapRounding.gain_deriv (q z : ℝ) (hz : 0 ≤ z) (hz' : z < 1) :
    HasDerivAt (gainAt q) ((2*q-1-z)/(1-z^2)) z := by
  have a : 0 < 1+z := by linarith
  have b := sub_pos.mpr hz'
  have h := ((((hasDerivAt_id z).const_add 1).log a.ne').const_mul q).add
    ((((hasDerivAt_id z).const_sub 1).log b.ne').const_mul (1-q))
  convert h using 1
  · rfl
  · change _ = q*(1/(1+z)) + (1-q)*(-1/(1-z))
    rw [show 1-z^2=(1-z)*(1+z) by ring]
    field_simp; ring

theorem _root_.Clock0905Private.CapRounding.sq_lt_one_of_mem {z : ℝ} (hz : 0 ≤ z) (h1 : z < 1) : z^2 < 1 := by
  nlinarith only [mul_pos (sub_pos.mpr h1) (add_pos_of_nonneg_of_pos hz zero_lt_one)]

theorem gain_le_phi {q B s : ℝ} (hB : B ∈ Ico (0:ℝ) 1) (hs : s ∈ Icc 0 B) :
    gainAt q s ≤ phi B q := by
  apply maximal_at_clamp hB.1 _ _ (fun z hz => gain_deriv q z hz.1 (hz.2.trans_lt hB.2)) _ _ hs
  · intro z hz h; exact div_nonneg (by linarith) (by nlinarith [sq_lt_one_of_mem hz.1 (hz.2.trans_lt hB.2)])
  · intro z hz h; exact div_nonpos_of_nonpos_of_nonneg (by linarith)
      (by nlinarith [sq_lt_one_of_mem hz.1 (hz.2.trans_lt hB.2)])

theorem _root_.Clock0905Private.CapRounding.penalty {B q s : ℝ} (hB : B ∈ Ico (0:ℝ) 1) (hs : s ∈ Icc 0 B) :
    phi B q - gainAt q s ≤ ((s-(2*q-1))^2-(capBias B q-(2*q-1))^2)/(2*(1-B^2)) := by
  let w := 2*q-1
  let den := 1-B^2
  have pos : 0<den := sub_pos.mpr (sq_lt_one_of_mem hB.1 hB.2)
  let f := fun z => -gainAt q z - (z-w)^2/(2*den)
  let d := fun z => (w-z)*(1/den-1/(1-z^2))
  have der (z : ℝ) (hz : z ∈ Icc 0 B) : HasDerivAt f (d z) z := by
    have h := (gain_deriv q z hz.1 (hz.2.trans_lt hB.2)).neg.sub
      ((((hasDerivAt_id z).sub_const w).pow 2).div_const (2*den))
    convert h using 1
    · rfl
    · dsimp [d,w]; ring
  have slope (z : ℝ) (hz : z ∈ Icc 0 B) : 0 ≤ 1/den-1/(1-z^2) := by
    apply sub_nonneg.mpr (one_div_le_one_div_of_le pos _)
    dsimp [den]; nlinarith only [sq_le_sq' (by linarith [hz.1,hB.1] : -B≤z) hz.2]
  have h := maximal_at_clamp hB.1 f d der
    (fun z hz hz' => mul_nonneg (sub_nonneg.mpr hz') (slope z hz))
    (fun z hz hz' => mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hz') (slope z hz)) hs
  change -gainAt q s - (s-w)^2/(2*den) ≤ -phi B q - (capBias B q-w)^2/(2*den) at h
  change _ ≤ ((s-w)^2-(capBias B q-w)^2)/(2*den)
  rw [sub_div]; linarith only [h]

theorem phi_tangent_error {B x y : ℝ} (hB : B ∈ Ico (0:ℝ) 1) :
    phi B y - gainAt y (capBias B x) ≤ 2*(y-x)^2/(1-B^2) := by
  have pos := sub_pos.mpr (sq_lt_one_of_mem hB.1 hB.2)
  by_cases eq : capBias B x = capBias B y
  · rw [eq, phi, sub_self]; positivity
  have h := penalty (q := y) hB ⟨(cap_bounds hB x).1, min_le_left ..⟩
  apply h.trans
  rw [show 2*(y-x)^2/(1-B^2) = (2*y-1-(2*x-1))^2/(2*(1-B^2)) by field_simp [pos.ne']; ring]
  apply div_le_div_of_nonneg_right _ (by positivity)
  unfold capBias at eq ⊢
  rcases le_total (2*x-1) 0 with xl|xl
  · rw [max_eq_left xl, min_eq_right hB.1] at eq ⊢
    have yl : 0 ≤ 2*y-1 := by
      by_contra! h; simp [max_eq_left h.le, min_eq_right hB.1] at eq
    nlinarith only [sq_nonneg (min B (max 0 (2*y-1))-(2*y-1)), sq_nonneg (2*x-1),
      mul_nonpos_of_nonneg_of_nonpos yl xl]
  · rw [max_eq_right xl] at eq ⊢
    rcases le_total (2*x-1) B with xh|xh
    · rw [min_eq_right xh]; nlinarith only [sq_nonneg (min B (max 0 (2*y-1))-(2*y-1))]
    · rw [min_eq_left xh] at eq ⊢
      have yh : 2*y-1 ≤ B := by
        by_contra! h; simp [min_eq_left (h.le.trans (le_max_right ..))] at eq
      have hh := mul_nonneg (sub_nonneg.mpr yh) (sub_nonneg.mpr xh)
      nlinarith only [hh,sq_nonneg ((2*x-1)-B),sq_nonneg (min B (max 0 (2*y-1))-(2*y-1))]

/-- Outward debit used on cells meeting the curved part. It holds even when a cell
straddles either join of the piecewise formula. -/
theorem phi_chord {B l r t : ℝ} (hB : B ∈ Ico (0:ℝ) 1) (ht : t ∈ Icc (0:ℝ) 1) :
    (1-t)*phi B l+t*phi B r - phi B ((1-t)*l+t*r) ≤ (r-l)^2/(2*(1-B^2)) := by
  let q := (1-t)*l+t*r
  have a := mul_le_mul_of_nonneg_left (phi_tangent_error (x:=q) (y:=l) hB) (sub_nonneg.mpr ht.2)
  have b := mul_le_mul_of_nonneg_left (phi_tangent_error (x:=q) (y:=r) hB) ht.1
  have aff : (1-t)*gainAt l (capBias B q)+t*gainAt r (capBias B q) = phi B q := by
    unfold phi gainAt; dsimp only [q]; ring
  have var : (1-t)*(2*(l-q)^2/(1-B^2))+t*(2*(r-q)^2/(1-B^2)) = 2*t*(1-t)*(r-l)^2/(1-B^2) := by
    dsimp [q]; ring
  have pos := sub_pos.mpr (sq_lt_one_of_mem hB.1 hB.2)
  apply le_trans (b := 2*t*(1-t)*(r-l)^2/(1-B^2))
  · change _ - phi B q ≤ _
    linarith only [a,b,aff,var]
  · rw [show (r-l)^2/(2*(1-B^2)) = ((1/2)*(r-l)^2)/(1-B^2) by field_simp [pos.ne']]
    apply div_le_div_of_nonneg_right _ pos.le
    exact mul_le_mul_of_nonneg_right (by nlinarith only [sq_nonneg (t-1/2)]) (sq_nonneg _)

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.phi_chord
