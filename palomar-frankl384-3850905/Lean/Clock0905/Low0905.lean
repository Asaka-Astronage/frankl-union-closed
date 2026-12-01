module

public import LowStrategy

@[expose] public section

namespace Clock0905Private.Low0905
end Clock0905Private.Low0905
open Clock0905Private.Low0905

namespace Frankl.Clock0905
open Real Finset History
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)

def coefOne : ℚ := (6477595601566410000/1372860917274441529)
theorem clockParamsOne : Low.Params (1229819/2000000) (9/100) (1/1) (159764857/50000000) (25451121/20000000) := by
  constructor <;> norm_num [Low.M,Low.C]
theorem clockOne_eq : (coefOne:ℝ) = 1/(Low.a/(25451121/20000000)+Low.b)^2 := by norm_num [coefOne,Low.a,Low.b]
def coefSpectral : ℚ := (8635034375140410000/1735176207536722129)
theorem clockParamsSpectral : Low.Params (1229819/2000000) (9/100) (53/100) (10000/1827) (29385429/20000000) := by
  constructor <;> norm_num [Low.M,Low.C]
theorem clockSpectral_eq : (coefSpectral:ℝ) = 1/(Low.a/(29385429/20000000)+Low.b)^2 := by norm_num [coefSpectral,Low.a,Low.b]

def newLowGain (L : ℚ) := max 0 ((L:ℝ)*(2*(1229819/2000000)*input p A P i-independentGain p A P i))

theorem _root_.Clock0905Private.Low0905.independent_output (J : Coupling (state p A P)) :
    J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b+
      Coupling.dot (fun _ : Finset α => fun _ : Fin 0 => (0:ℝ)) a b)) =
      J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b)) := by simp [Coupling.dot]

theorem _root_.Clock0905Private.Low0905.clipped_output (J : Coupling (state p A P)) :
    J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b+
      Coupling.dot (Coupling.clippedFeature (rate p A P i)) a b)) =
      J.mean (fun a b => binEntropy (FranklClipped.rate (rate p A P i a) (rate p A P i b))) := by
  simp [FranklClipped.rate,Coupling.clipped_dot]

theorem newLow_choice {rho t r : ℝ} {L : ℚ} (params : Low.Params (1229819/2000000) (9/100) rho t r)
    (coef : (L:ℝ) = 1/(Low.a/r+Low.b)^2)
    (hs : 1229819/2000000 ≤ (state p A P).mean (rate p A P i)) (hw : input p A P i ≤ 9/100)
    (J : Coupling (state p A P)) (control : J.Control rho) :
    newLowGain p A P i L ≤ max (J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b)))
      (J.mean (fun a b => binEntropy (FranklClipped.rate (rate p A P i a) (rate p A P i b)))) := by
  unfold newLowGain
  rw [coef]
  exact Low.low_blend params J control (rate p A P i) (rate_bounds p A P i) hs hw

theorem newLow_advances {rho t r : ℝ} {L : ℚ} (params : Low.Params (1229819/2000000) (9/100) rho t r)
    (coef : (L:ℝ) = 1/(Low.a/r+Low.b)^2)
    (clip : (1-FranklClipped.cutoff)/FranklClipped.cutoff ≤ rho)
    (fresh : i∉P) (hs : 1229819/2000000 ≤ (state p A P).mean (rate p A P i)) (hw : input p A P i ≤ 9/100) :
    Advances p A rho P i (newLowGain p A P i L) := by
  apply advances_kernel p A fresh params.rho0
  intro J ctrl
  rcases le_max_iff.mp (newLow_choice p A P i params coef hs hw J ctrl) with h | h
  · refine ⟨0,fun _ _ => 0,Coupling.independent_allowed _ (rate_bounds p A P i),?_,?_⟩
    · intro a; rw [Coupling.dot]; simp only [Finset.univ_eq_empty,Finset.sum_empty]
      exact mul_nonneg (mul_nonneg params.rho0 (rate_bounds p A P i a).1) (sub_nonneg.mpr (rate_bounds p A P i a).2)
    · rwa [independent_output]
  · refine ⟨1,Coupling.clippedFeature _,Coupling.clipped_allowed _ (rate_bounds p A P i),
      Coupling.clipped_norm clip _ (rate_bounds p A P i),?_⟩
    rwa [clipped_output]

theorem newLow_cap (hs : 1229819/2000000 ≤ (state p A P).mean (rate p A P i)) (hw : input p A P i ≤ 9/100) :
    newLowGain p A P i coefOne ≤ 2*input p A P i := by
  let Q := state p A P
  let q := rate p A P i
  let J := Q.product
  have h := newLow_choice p A P i clockParamsOne clockOne_eq hs hw J (Q.product_control (by norm_num))
  apply h.trans; apply max_le
  · have ub := J.gain_le_twice q (fun _ (_ : Fin 0) => 0) (Coupling.independent_allowed q (rate_bounds p A P i))
    rwa [independent_output] at ub
  · have ub := J.gain_le_twice q (Coupling.clippedFeature q) (Coupling.clipped_allowed q (rate_bounds p A P i))
    rwa [clipped_output] at ub

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.newLow_advances
#print axioms Frankl.Clock0905.newLow_cap
