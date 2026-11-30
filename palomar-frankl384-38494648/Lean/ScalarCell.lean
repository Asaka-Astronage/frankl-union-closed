module

public import Scalar
public import Mathlib.Data.Nat.Sqrt

@[expose] public section

namespace Frankl.Scalar
open Real
set_option maxRecDepth 4000

def sqrtLower (i : ℕ) := realVal (Nat.sqrt (i*scale))
def sqrtUpper (i : ℕ) := realVal ((Nat.sqrt (i*scale))+1)

private theorem val_nonneg (i : ℕ) : (0:ℝ) ≤ realVal i := by
  simp only [realVal, Rat.cast_div, Rat.cast_natCast]
  positivity

theorem sqrt_bounds (i : ℕ) :
    (sqrtLower i : ℝ) ≤ √(realVal i : ℝ) ∧ √(realVal i : ℝ) ≤ (sqrtUpper i : ℝ) := by
  let k := Nat.sqrt (i*scale)
  have lower : (k:ℝ)^2 ≤ i*(scale:ℝ) := by exact_mod_cast Nat.sqrt_le' (i*scale)
  have upper : (i:ℝ)*scale ≤ ((k:ℝ)+1)^2 := by exact_mod_cast (Nat.lt_succ_sqrt' (i*scale)).le
  have s0 : (0:ℝ) < scale := by norm_num [scale]
  have h (a : ℕ) : (realVal a : ℝ) = (a:ℝ)/scale := by simp [realVal]
  rw [sqrtLower, sqrtUpper, h, h, h]
  change (k:ℝ)/scale ≤ √((i:ℝ)/scale) ∧ _ ≤ (↑(k+1:ℕ):ℝ)/scale
  simp only [Nat.cast_add, Nat.cast_one]
  have dn : ((k:ℝ)/scale)^2 ≤ (i:ℝ)/scale := by
    rw [div_pow]; field_simp; nlinarith only [lower]
  have up : (i:ℝ)/scale ≤ (((k:ℝ)+1)/scale)^2 := by
    rw [div_pow]; field_simp; nlinarith only [upper]
  exact ⟨Real.le_sqrt_of_sq_le dn, (Real.sqrt_le_iff).mpr ⟨by positivity,up⟩⟩

/-- The four bounds needed for alpha and the independent amplitude on a cell. -/
structure Marks where
  alphaLo : ℚ
  alphaHi : ℚ
  fLo : ℚ
  fHi : ℚ

def marks (l r : ℚ) (h k : ℕ × ℕ) : Marks :=
  let al := min 1 ((246/100)*realVal h.1/r)
  let au := min 1 ((246/100)*realVal h.2/l)
  ⟨al, au, al*sqrtLower k.1, au*sqrtUpper k.2⟩

private theorem marks_spec {l r : ℚ} {x : ℝ} (hl : 0 < l) (hr : r ≤ 1)
    (hx : (l:ℝ) ≤ x) (hy : x ≤ (r:ℝ)) :
    let h := envelope l r
    let k := envelope (l^2) (r^2)
    let t := marks l r h k
    (0 : ℝ) ≤ t.alphaLo ∧ (t.alphaLo : ℝ) ≤ alpha x ∧ alpha x ≤ t.alphaHi ∧
    (0 : ℝ) ≤ t.fLo ∧ (t.fLo : ℝ) ≤ amp x ∧ amp x ≤ t.fHi := by
  let h := envelope l r
  let k := envelope (l^2) (r^2)
  let t := marks l r h k
  have l0 : (0:ℝ) < l := by exact_mod_cast hl
  have x0 := l0.trans_le hx
  have r0 := x0.trans_le hy
  have h1 := envelope_spec hl.le hr hx hy
  have h2 := envelope_spec (l:=l^2) (r:=r^2) (x:=x^2) (sq_nonneg _) (by
    have : 0 ≤ r := by exact_mod_cast r0.le
    nlinarith only [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ 1+r by linarith)]) (by
    rw [Rat.cast_pow]; exact pow_le_pow_left₀ l0.le hx _) (by
    rw [Rat.cast_pow]; exact pow_le_pow_left₀ x0.le hy _)
  have al : (t.alphaLo : ℝ) = min 1 ((246/100)*(realVal h.1 : ℝ)/r) := by
    simp [t, marks]
  have au : (t.alphaHi : ℝ) = min 1 ((246/100)*(realVal h.2 : ℝ)/l) := by
    simp [t, marks]
  have hlower : (t.alphaLo : ℝ) ≤ alpha x := by
    rw [al,alpha]
    apply min_le_min_left
    gcongr
    · exact mul_nonneg (by norm_num) (binEntropy_nonneg x0.le (hy.trans (by exact_mod_cast hr)))
    · exact h1.1
  have hupper : alpha x ≤ t.alphaHi := by
    rw [au,alpha]
    apply min_le_min_left
    gcongr
    · exact mul_nonneg (by norm_num) (val_nonneg _)
    · exact h1.2
  have ha0 : (0:ℝ) ≤ t.alphaLo := by rw [al]; exact le_min (by norm_num) (by
    exact div_nonneg (mul_nonneg (by norm_num) (val_nonneg _)) r0.le)
  have fl : (t.fLo:ℝ) = t.alphaLo * (sqrtLower k.1 : ℝ) := by simp [t,marks]
  have fu : (t.fHi:ℝ) = t.alphaHi * (sqrtUpper k.2 : ℝ) := by simp [t,marks]
  have kl := (sqrt_bounds k.1).1.trans (Real.sqrt_le_sqrt h2.1)
  have ku := (Real.sqrt_le_sqrt h2.2).trans (sqrt_bounds k.2).2
  have kn : (0:ℝ) ≤ sqrtLower k.1 := val_nonneg _
  refine ⟨ha0,hlower,hupper,?_,?_,?_⟩
  · change 0 ≤ (t.fLo:ℝ)
    rw [fl]; exact mul_nonneg ha0 kn
  · change (t.fLo:ℝ) ≤ amp x
    rw [fl,amp]
    exact mul_le_mul hlower kl kn (ha0.trans hlower)
  · change amp x ≤ (t.fHi:ℝ)
    rw [fu,amp]
    exact mul_le_mul hupper ku (Real.sqrt_nonneg _) ((ha0.trans hlower).trans hupper)

/-- The executable test for both inequalities on a closed rational interval. -/
def cellOK (l r : ℚ) : Bool :=
  let h := envelope l r
  let k := envelope (l^2) (r^2)
  let v := envelope (diagQ l) (diagQ r)
  let t := marks l r h k
  decide (0 < l ∧ r ≤ 1 ∧
    2*t.fHi ≤ (203/100)*(1+t.alphaLo)*realVal h.1 ∧
    2*r*realVal h.2-realVal k.1 ≤ ((115/1000)*t.fLo + (37/100)*sqrtLower v.1)^2)

theorem cell_sound {l r : ℚ} (ok : cellOK l r = true) {x : ℝ}
    (hx : (l:ℝ) ≤ x) (hy : x ≤ (r:ℝ)) : ScalarAt x := by
  let h := envelope l r
  let k := envelope (l^2) (r^2)
  let v := envelope (diagQ l) (diagQ r)
  let t := marks l r h k
  obtain ⟨hl,hr,lo,hi⟩ := of_decide_eq_true ok
  have l0 : (0:ℝ) < l := by exact_mod_cast hl
  have r1 : (r:ℝ) ≤ 1 := by exact_mod_cast hr
  have hxl : (l:ℝ) ∈ Set.Icc (0:ℝ) 1 := ⟨l0.le, hx.trans (hy.trans r1)⟩
  have hxr : (r:ℝ) ∈ Set.Icc (0:ℝ) 1 := ⟨l0.le.trans (hx.trans hy),r1⟩
  have hxx : x ∈ Set.Icc (0:ℝ) 1 := ⟨l0.le.trans hx,hy.trans r1⟩
  have H := envelope_spec hl.le hr hx hy
  have K := envelope_spec (l:=l^2) (r:=r^2) (x:=x^2) (sq_nonneg _) (by
    have : (0:ℚ) ≤ r := by exact_mod_cast hxr.1
    nlinarith only [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ 1+r by linarith)]) (by
    rw [Rat.cast_pow]; exact pow_le_pow_left₀ hxl.1 hx _) (by
    rw [Rat.cast_pow]; exact pow_le_pow_left₀ hxx.1 hy _)
  have dL := (diag_range hxl).1
  have dR := (diag_range hxr).2
  rw [← diagQ_cast] at dL dR
  have V := envelope_spec (l:=diagQ l) (r:=diagQ r) (x:=FranklClipped.rate x x)
    (by exact_mod_cast dL) (by exact_mod_cast dR) (by
      rw [diagQ_cast]; exact diag_increasing hxl hxx hx) (by
      rw [diagQ_cast]; exact diag_increasing hxx hxr hy)
  have Vlo : (sqrtLower v.1:ℝ) ≤ clippedAmp x :=
    (sqrt_bounds v.1).1.trans (Real.sqrt_le_sqrt V.1)
  obtain ⟨anz,alo,_,fnz,flo,fhi⟩ := marks_spec hl hr hx hy
  change (0:ℝ) ≤ t.alphaLo at anz
  change (t.alphaLo:ℝ) ≤ alpha x at alo
  change (0:ℝ) ≤ t.fLo at fnz
  change (t.fLo:ℝ) ≤ amp x at flo
  change amp x ≤ (t.fHi:ℝ) at fhi
  change 2*t.fHi ≤ (203/100)*(1+t.alphaLo)*realVal h.1 at lo
  change 2*r*realVal h.2-realVal k.1 ≤ ((115/1000)*t.fLo + (37/100)*sqrtLower v.1)^2 at hi
  have hlo := (Rat.cast_le (K:=ℝ)).mpr lo
  have hhi := (Rat.cast_le (K:=ℝ)).mpr hi
  push_cast at hlo hhi
  constructor
  · calc
      2*amp x ≤ 2*(t.fHi:ℝ) := by linarith
      _ ≤ _ := hlo
      _ ≤ _ := by
        gcongr
        · exact val_nonneg _
        · have := anz.trans alo; positivity
        · exact H.1
  · calc
      _ ≤ 2*(r:ℝ)*(realVal h.2:ℝ)-(realVal k.1:ℝ) := by
        gcongr
        · exact binEntropy_nonneg hxx.1 hxx.2
        · exact mul_nonneg (by norm_num) hxr.1
        · exact H.2
        · exact K.1
      _ ≤ _ := hhi
      _ ≤ _ := by
        apply pow_le_pow_left₀ _ _ 2
        · exact add_nonneg (mul_nonneg (by norm_num) fnz) (mul_nonneg (by norm_num) (val_nonneg _))
        · gcongr

end Frankl.Scalar

#print axioms Frankl.Scalar.cell_sound
