module

public import MeshError
public import CertificateRows

@[expose] public section

namespace Frankl.Certificate
open Frankl.Mesh Frankl.Grid Real Set

def endpointOK (p : Point) : Bool := decide
  (0 ≤ p.xQ ∧ p.xQ ≤ 1 ∧ p.loQ ≤ (hBounds p.xQ).1 ∧ (hBounds p.xQ).2 ≤ p.hiQ ∧
    p.upQ-p.loQ ≤ 1/1000)

def errorBound (l r : ℚ) : ℚ :=
  let m := min (l*(1-l)) (r*(1-r))
  if 0 < m then min (2*(r-l)) ((r-l)^2/(8*m)) else 2*(r-l)

def cellOK (l r : Point) : Bool := decide (l.xQ < r.xQ ∧
  l.hiQ+errorBound l.xQ r.xQ ≤ l.upQ ∧ r.hiQ+errorBound l.xQ r.xQ ≤ r.upQ)

def heightsOK (l r : Point) (a b : ℚ) : Bool :=
  let dl := r.xQ-l.xQ
  let m := min (l.xQ*(1-l.xQ)) (r.xQ*(1-r.xQ))
  decide (0 ≤ a ∧ 0 ≤ b ∧ (2*dl ≤ (min a b)^2 ∨ 0 < m ∧ dl^2 ≤ 2*m*(a+b)^2))

theorem endpoint_spec {p : Point} (hp : endpointOK p = true) :
    (p.xQ:ℝ) ∈ Icc (0:ℝ) 1 ∧ (p.loQ:ℝ) ≤ binEntropy p.xQ ∧
      binEntropy p.xQ ≤ (p.hiQ:ℝ) ∧ (p.upQ:ℝ)-(p.loQ:ℝ) ≤ 1/1000 := by
  obtain ⟨p₀,p₁,lo,hi,width⟩ := of_decide_eq_true hp
  have h := hBounds_sound p₀ p₁
  exact ⟨⟨by exact_mod_cast p₀,by exact_mod_cast p₁⟩,((Rat.cast_le (K:=ℝ)).mpr lo).trans h.1,
    h.2.trans ((Rat.cast_le (K:=ℝ)).mpr hi),by simpa only [Rat.cast_sub,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr width⟩

theorem errorBound_spec {t : ℝ} {l r : ℚ} (ht : t ∈ Icc (0:ℝ) 1)
    (hl : 0 ≤ (l:ℝ)) (hr : (r:ℝ) ≤ 1) (hlr : l ≤ r) :
    gap binEntropy t l r ≤ (errorBound l r : ℝ) := by
  have le : (l:ℝ) ≤ r := by exact_mod_cast hlr
  have crude := gap_width ht hl hr le
  let m := min (l*(1-l)) (r*(1-r))
  change _ ≤ ((if 0 < m then min (2*(r-l)) ((r-l)^2/(8*m)) else 2*(r-l) : ℚ) : ℝ)
  split_ifs with pos
  · rw [Rat.cast_min]
    refine le_min (by exact_mod_cast crude) ?_
    have h := gap_curvature ht hl hr le (m:=(m:ℝ)) (by exact_mod_cast pos)
      (by exact_mod_cast (min_le_left (l*(1-l)) (r*(1-r))))
      (by exact_mod_cast (min_le_right (l*(1-l)) (r*(1-r))))
    push_cast
    apply h.trans
    have p : 0 < (m:ℝ) := by exact_mod_cast pos
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith only [mul_nonneg (mul_nonneg (sq_nonneg ((r:ℝ)-l)) p.le) (sq_nonneg (2*t-1))]
  · exact_mod_cast crude

theorem base_cell {l r : Point} (left : endpointOK l = true) (right : endpointOK r = true)
    (cell : cellOK l r = true) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    mix t l.loQ r.loQ ≤ binEntropy (mix t l.xQ r.xQ) ∧
    binEntropy (mix t l.xQ r.xQ) ≤ mix t l.upQ r.upQ := by
  obtain ⟨lx,ll,lh,_⟩ := endpoint_spec left
  obtain ⟨rx,rl,rh,_⟩ := endpoint_spec right
  obtain ⟨lr,cl,cr⟩ := of_decide_eq_true cell
  have e := errorBound_spec ht lx.1 rx.2 lr.le
  have g := gap_nonneg ht lx rx
  let d := errorBound l.xQ r.xQ
  have cls := (Rat.cast_le (K:=ℝ)).mpr cl
  have crs := (Rat.cast_le (K:=ℝ)).mpr cr
  push_cast at cls crs
  change (l.hiQ:ℝ)+(d:ℝ) ≤ l.upQ at cls
  change (r.hiQ:ℝ)+(d:ℝ) ≤ r.upQ at crs
  have lc : binEntropy l.xQ + (d:ℝ) ≤ l.upQ := by linarith only [lh,cls]
  have rc : binEntropy r.xQ + (d:ℝ) ≤ r.upQ := by linarith only [rh,crs]
  dsimp [gap,mix] at e g ⊢
  change _ ≤ (d:ℝ) at e
  constructor
  · linarith only [g,mul_le_mul_of_nonneg_left ll (sub_nonneg.mpr ht.2),mul_le_mul_of_nonneg_left rl ht.1]
  · nlinarith only [e,mul_le_mul_of_nonneg_left lc (sub_nonneg.mpr ht.2),mul_le_mul_of_nonneg_left rc ht.1]

theorem profiled_cell {l r : Point} (left : endpointOK l = true) (right : endpointOK r = true)
    (cell : cellOK l r = true) {a b : ℚ} (heights : heightsOK l r a b = true)
    {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    gap binEntropy t l.xQ r.xQ ≤ mix t ((a:ℝ)^2) ((b:ℝ)^2) := by
  obtain ⟨lx,_,_,_⟩ := endpoint_spec left
  obtain ⟨rx,_,_,_⟩ := endpoint_spec right
  obtain ⟨lr,_,_⟩ := of_decide_eq_true cell
  obtain ⟨an,bn,wide | ⟨pos,test⟩⟩ := of_decide_eq_true heights
  · apply profile ht lx.1 rx.2 (by exact_mod_cast lr.le) (by exact_mod_cast an) (by exact_mod_cast bn)
    left; exact_mod_cast wide
  · apply profile ht lx.1 rx.2 (by exact_mod_cast lr.le) (by exact_mod_cast an) (by exact_mod_cast bn)
    right
    refine ⟨(min (l.xQ*(1-l.xQ)) (r.xQ*(1-r.xQ)) : ℚ),by exact_mod_cast pos,?_,?_,by exact_mod_cast test⟩
    · exact_mod_cast min_le_left (l.xQ*(1-l.xQ)) (r.xQ*(1-r.xQ))
    · exact_mod_cast min_le_right (l.xQ*(1-l.xQ)) (r.xQ*(1-r.xQ))

end Frankl.Certificate
#print axioms Frankl.Certificate.base_cell
#print axioms Frankl.Certificate.profiled_cell
