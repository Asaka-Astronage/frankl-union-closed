module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.Convex.SpecificFunctions.Basic
public import Mathlib.Tactic

@[expose] public section

namespace Frankl.Mesh
open Real Set

def mix (t l r : ℝ) := (1-t)*l+t*r
def gap (f : ℝ → ℝ) (t l r : ℝ) := f (mix t l r)-mix t (f l) (f r)

theorem gap_nonneg {t l r : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (hl : l ∈ Icc (0:ℝ) 1)
    (hr : r ∈ Icc (0:ℝ) 1) : 0 ≤ gap binEntropy t l r := by
  apply sub_nonneg.mpr
  exact strictConcave_binEntropy.concaveOn.2 hl hr (sub_nonneg.mpr ht.2) ht.1 (by ring)

/-- Translating a nonnegative cell to the right decreases its Jensen gap for -x log x. -/
private theorem neg_gap {t l d : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (hl : 0 ≤ l) (hd : 0 ≤ d) :
    gap negMulLog t l (l+d) ≤ d*negMulLog t := by
  let g (s : ℝ) := negMulLog (s+t*d)-(1-t)*negMulLog s-t*negMulLog (s+d)
  let dg (s : ℝ) := -log (s+t*d)-1 - (1-t)*(-log s-1) - t*(-log (s+d)-1)
  have anti : AntitoneOn g (Ici 0) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos (f':=dg) (convex_Ici _)
    · dsimp [g]; fun_prop
    · intro s hs
      rw [interior_Ici] at hs
      have p : 0 < s := hs
      have left := (hasDerivAt_id s).add_const (t*d)
      have right := (hasDerivAt_id s).add_const d
      have L := (hasDerivAt_negMulLog (x:=s+t*d) (by nlinarith [mul_nonneg ht.1 hd])).comp s left
      have R := (hasDerivAt_negMulLog (x:=s+d) (by linarith)).comp s right
      have H := (L.sub ((hasDerivAt_negMulLog p.ne').const_mul (1-t))).sub (R.const_mul t)
      simpa only [g,dg,mul_one,Function.comp_def,id_eq, Pi.sub_def] using H.hasDerivWithinAt (s:=interior (Ici 0))
    · intro s hs
      rw [interior_Ici] at hs
      have p : 0 < s := hs
      have q := strictConcaveOn_log_Ioi.concaveOn.2 (show s ∈ Ioi (0:ℝ) from p)
        (show s+d ∈ Ioi (0:ℝ) by exact add_pos_of_pos_of_nonneg p hd)
        (sub_nonneg.mpr ht.2) ht.1 (by ring : 1-t+t=1)
      simp only [smul_eq_mul, show (1-t)*s+t*(s+d)=s+t*d by ring] at q
      dsimp [dg]; linarith only [q]
  have h := anti (show (0:ℝ) ∈ Ici 0 by simp) hl hl
  dsimp [g] at h
  simp only [zero_add,negMulLog_zero,mul_zero,sub_zero,negMulLog_mul] at h
  unfold gap mix
  rw [show (1-t)*l+t*(l+d)=l+t*d by ring]
  linarith only [h]

/-- The endpoint-safe chord bound. The argument actually gives Δ h(t). -/
theorem gap_width {t l r : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (hl : 0 ≤ l) (hr : r ≤ 1) (hlr : l ≤ r) :
    gap binEntropy t l r ≤ 2*(r-l) := by
  have h := neg_gap ht hl (sub_nonneg.mpr hlr)
  have hs := neg_gap (t:=1-t) (l:=1-r) ⟨sub_nonneg.mpr ht.2, by linarith [ht.1]⟩
    (sub_nonneg.mpr hr) (sub_nonneg.mpr hlr)
  rw [show l+(r-l)=r by ring] at h
  rw [show 1-r+(r-l)=1-l by ring] at hs
  have eqn : gap binEntropy t l r = gap negMulLog t l r + gap negMulLog (1-t) (1-r) (1-l) := by
    unfold gap mix
    simp only [binEntropy_eq_negMulLog_add_negMulLog_one_sub, sub_sub_cancel]
    rw [show t*(1-r)+(1-t)*(1-l)=1-((1-t)*l+t*r) by ring]
    ring
  rw [eqn]
  have left := negMulLog_le_one_sub_self ht.1
  have right := negMulLog_le_one_sub_self (sub_nonneg.mpr ht.2)
  nlinarith only [h,hs,mul_le_mul_of_nonneg_left left (sub_nonneg.mpr hlr),
    mul_le_mul_of_nonneg_left right (sub_nonneg.mpr hlr),hlr]

noncomputable def slope (x : ℝ) := log (1-x)-log x
theorem slope_deriv {x : ℝ} (hl : 0 < x) (hr : x < 1) :
    HasDerivAt slope (-1/(x*(1-x))) x := by
  have h := (((hasDerivAt_id x).const_sub 1).log (sub_pos.mpr hr).ne').sub (hasDerivAt_log hl.ne')
  convert h using 1
  · rfl
  · simp only [id_eq]; field_simp [(sub_pos.mpr hr).ne']; ring

/-- The curvature-sensitive chord bound valid when both cell endpoints are interior. -/
theorem gap_curvature {t l r m : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (hl : 0 ≤ l) (hr : r ≤ 1)
    (hlr : l ≤ r) (hm : 0 < m) (ml : m ≤ l*(1-l)) (mr : m ≤ r*(1-r)) :
    gap binEntropy t l r ≤ (r-l)^2*t*(1-t)/(2*m) := by
  let g (x : ℝ) := binEntropy x+x^2/(2*m)
  let dg (x : ℝ) := slope x + (2*x)/(2*m)
  let d2 (x : ℝ) := -1/(x*(1-x)) + 2/(2*m)
  have conv : ConvexOn ℝ (Icc l r) g := by
    apply convexOn_of_hasDerivWithinAt2_nonneg (f':=dg) (f'':=d2) (convex_Icc _ _)
    · dsimp [g]; fun_prop
    · intro x hx
      rw [interior_Icc] at hx
      have der := (hasDerivAt_binEntropy (hl.trans_lt hx.1).ne' (hx.2.trans_le hr).ne).add
        (((hasDerivAt_id x).pow 2).div_const (2*m))
      simpa [g,dg,slope,Pi.add_def] using der.hasDerivWithinAt (s:=interior (Icc l r))
    · intro x hx
      rw [interior_Icc] at hx
      have der := (slope_deriv (hl.trans_lt hx.1) (hx.2.trans_le hr)).add
        (((hasDerivAt_id x).const_mul 2).div_const (2*m))
      simpa [dg,d2,Pi.add_def] using der.hasDerivWithinAt (s:=interior (Icc l r))
    · intro x hx
      rw [interior_Icc] at hx
      have bound : m ≤ x*(1-x) := by
        by_cases h : x ≤ 1-r
        · nlinarith only [ml,mul_nonneg (sub_nonneg.mpr hx.1.le) (show 0 ≤ 1-l-x by linarith [hlr])]
        · nlinarith only [mr,mul_nonneg (sub_nonneg.mpr hx.2.le) (show 0 ≤ r+x-1 by linarith)]
      dsimp [d2]
      have hp := hm.trans_le bound
      have invs := one_div_le_one_div_of_le hm bound
      rw [show (2:ℝ)/(2*m)=1/m by ring, neg_div]
      linarith only [invs]
  have h := conv.2 (left_mem_Icc.mpr hlr) (right_mem_Icc.mpr hlr)
    (sub_nonneg.mpr ht.2) ht.1 (by ring : 1-t+t=1)
  simp only [smul_eq_mul,g] at h
  unfold gap mix
  field_simp at h ⊢
  nlinarith only [h]

/-- A certificate profile with two endpoint heights covers the chord error. -/
theorem profile {t l r al ar : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (hl : 0 ≤ l) (hr : r ≤ 1)
    (hlr : l ≤ r) (al₀ : 0 ≤ al) (ar₀ : 0 ≤ ar)
    (test : 2*(r-l) ≤ (min al ar)^2 ∨
      ∃ m, 0 < m ∧ m ≤ l*(1-l) ∧ m ≤ r*(1-r) ∧ (r-l)^2 ≤ 2*m*(al+ar)^2) :
    gap binEntropy t l r ≤ mix t (al^2) (ar^2) := by
  rcases test with whole | ⟨m,hm,ml,mr,test⟩
  · refine (gap_width ht hl hr hlr).trans (whole.trans ?_)
    have a := pow_le_pow_left₀ (le_min al₀ ar₀) (min_le_left al ar) 2
    have b := pow_le_pow_left₀ (le_min al₀ ar₀) (min_le_right al ar) 2
    unfold mix
    nlinarith only [mul_le_mul_of_nonneg_left a (sub_nonneg.mpr ht.2),mul_le_mul_of_nonneg_left b ht.1]
  · refine (gap_curvature ht hl hr hlr hm ml mr).trans ?_
    calc
      _ ≤ (al+ar)^2*(t*(1-t)) := (div_le_iff₀ (by positivity)).mpr (by
        nlinarith only [mul_le_mul_of_nonneg_right test (mul_nonneg ht.1 (sub_nonneg.mpr ht.2))])
      _ ≤ _ := by unfold mix; nlinarith only [sq_nonneg ((1-t)*al-t*ar)]

end Frankl.Mesh
#print axioms Frankl.Mesh.profile
