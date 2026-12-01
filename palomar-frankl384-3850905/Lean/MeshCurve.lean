module

public import MeshError

@[expose] public section

namespace Frankl.Mesh
open Real Set
noncomputable section

def ratio (r u : ℝ) := u*(1-r)/(1-r*u)
def penalty (a : ℝ) := max 0 (1/2-a)
def surplus (x y : ℝ) := binEntropy (x*y)-(binEntropy x+binEntropy y)/2

theorem ratio_range {r u : ℝ} (hr : r ∈ Icc (0:ℝ) 1) (hu : u ∈ Icc (0:ℝ) 1) :
    ratio r u ∈ Icc (0:ℝ) 1 := by
  have h := (mul_le_of_le_one_left hu.1 hr.2).trans hu.2
  by_cases eq : 1-r*u=0
  · simp [ratio,eq]
  · have pos : 0 < 1-r*u := lt_of_le_of_ne (sub_nonneg.mpr h) (Ne.symm eq)
    exact ⟨div_nonneg (mul_nonneg hu.1 (sub_nonneg.mpr hr.2)) pos.le,
      (div_le_iff₀ pos).mpr (by linarith only [hu.2])⟩

theorem ratio_bound {r u x y : ℝ} (hr : r ∈ Icc (0:ℝ) 1) (hu : u ∈ Icc (0:ℝ) 1)
    (hx : x ∈ Icc (0:ℝ) r) (hy : u≤y) :
    ratio r u * (1-x*y) ≤ y*(1-x) := by
  let a := ratio r u
  have ab := ratio_range hr hu
  have start : a*(1-r*u) ≤ u*(1-r) := by
    dsimp [a,ratio]
    by_cases z : 1-r*u=0
    · rw [z,mul_zero]; exact mul_nonneg hu.1 (sub_nonneg.mpr hr.2)
    · rw [div_mul_cancel₀ _ z]
  have left : a*(1-x*u) ≤ u*(1-x) := by
    nlinarith only [start,mul_nonneg (mul_nonneg (sub_nonneg.mpr hx.2) hu.1) (sub_nonneg.mpr ab.2)]
  have slopePos : 0 ≤ 1-x + a*x := add_nonneg (sub_nonneg.mpr (hx.2.trans hr.2)) (mul_nonneg ab.1 hx.1)
  change a*_ ≤ _
  nlinarith only [left,mul_nonneg (sub_nonneg.mpr hy) slopePos]

theorem ratio_mono_cell {r u x y : ℝ} (hr : r ∈ Icc (0:ℝ) 1) (hu : u ∈ Icc (0:ℝ) 1)
    (hx : x ∈ Icc (0:ℝ) r) (hy : u≤y) (strict : x*y<1) :
    ratio r u ≤ ratio x y :=
  (le_div_iff₀ (sub_pos.mpr strict)).mpr (ratio_bound hr hu hx hy)

theorem product_gap {l r y a t : ℝ} (ht : t ∈ Icc (0:ℝ) 1)
    (hl : 0 ≤ l) (hr : r ≤ 1) (lr : l≤r) (hy : y ∈ Icc (0:ℝ) 1) (an : 0≤a)
    (bound : ∀ x ∈ Icc l r, a*(1-x*y) ≤ y*(1-x)) :
    a * gap binEntropy t l r ≤ binEntropy (mix t l r*y)-mix t (binEntropy (l*y)) (binEntropy (r*y)) := by
  rcases hy.1.eq_or_lt with yz | yp
  · subst y
    have h := bound l (left_mem_Icc.mpr lr)
    simp only [mul_zero,sub_zero,mul_one,zero_mul] at h
    have e := le_antisymm h an
    simp [e,mix]
  let g := fun x => binEntropy (x*y)-a*binEntropy x
  let dg := fun x => slope (x*y)*y-a*slope x
  let d2 := fun x => (-1/((x*y)*(1-x*y))*y)*y-a*(-1/(x*(1-x)))
  have domain {x : ℝ} (hx : x ∈ Ioo l r) : 0<x ∧ x<1 ∧ 0<x*y ∧ x*y<1 := by
    have xl := hl.trans_lt hx.1
    have xr := hx.2.trans_le hr
    exact ⟨xl,xr,mul_pos xl yp,(mul_le_of_le_one_right xl.le hy.2).trans_lt xr⟩
  have conc : ConcaveOn ℝ (Icc l r) g := by
    apply concaveOn_of_hasDerivWithinAt2_nonpos (f':=dg) (f'':=d2) (convex_Icc _ _)
    · dsimp [g]; fun_prop
    · intro x hx; rw [interior_Icc] at hx
      obtain ⟨xl,xr,pl,pr⟩ := domain hx
      have left := (hasDerivAt_binEntropy pl.ne' pr.ne).comp x ((hasDerivAt_id x).mul_const y)
      have right := (hasDerivAt_binEntropy xl.ne' xr.ne).const_mul a
      simpa [g,dg,slope,Pi.sub_def,Function.comp_def] using
        (left.sub right).hasDerivWithinAt (s:=interior (Icc l r))
    · intro x hx; rw [interior_Icc] at hx
      obtain ⟨xl,xr,pl,pr⟩ := domain hx
      have left := ((slope_deriv pl pr).comp x ((hasDerivAt_id x).mul_const y)).mul_const y
      have right := (slope_deriv xl xr).const_mul a
      simpa [dg,d2,Pi.sub_def,Function.comp_def] using
        (left.sub right).hasDerivWithinAt (s:=interior (Icc l r))
    · intro x hx; rw [interior_Icc] at hx
      obtain ⟨xl,xr,pl,pr⟩ := domain hx
      have h := bound x ⟨hx.1.le,hx.2.le⟩
      have eq : d2 x = (a*(1-x*y)-y*(1-x))/(x*(1-x)*(1-x*y)) := by
        dsimp [d2]; field_simp [xl.ne',yp.ne',(sub_pos.mpr xr).ne',(sub_pos.mpr pr).ne']; ring
      rw [eq]; exact div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h)
        (mul_nonneg (mul_nonneg xl.le (sub_nonneg.mpr xr.le)) (sub_nonneg.mpr pr.le))
  have h := conc.2 (left_mem_Icc.mpr lr) (right_mem_Icc.mpr lr) (sub_nonneg.mpr ht.2) ht.1 (by ring : 1-t+t=1)
  simp only [g,smul_eq_mul] at h
  dsimp [gap,mix]
  linarith only [h]

theorem surplus_mix {l r u y t : ℝ} (ht : t ∈ Icc (0:ℝ) 1)
    (hl : 0≤l) (hr : r≤1) (lr : l≤r) (hu : u ∈ Icc (0:ℝ) 1)
    (hy : y ∈ Icc u 1) :
    mix t (surplus l y) (surplus r y) - penalty (ratio r u)*gap binEntropy t l r ≤
      surplus (mix t l r) y := by
  have rr : r ∈ Icc (0:ℝ) 1 := ⟨hl.trans lr,hr⟩
  have h := product_gap ht hl hr lr ⟨hu.1.trans hy.1,hy.2⟩ (ratio_range rr hu).1
    (fun x hx => ratio_bound rr hu ⟨hl.trans hx.1,hx.2⟩ hy.1)
  have g := gap_nonneg ht ⟨hl,lr.trans hr⟩ rr
  have e := mul_le_mul_of_nonneg_right (le_max_right 0 (1/2-ratio r u)) g
  unfold surplus gap penalty mix at *
  linarith only [h,e]

end
end Frankl.Mesh
#print axioms Frankl.Mesh.surplus_mix
