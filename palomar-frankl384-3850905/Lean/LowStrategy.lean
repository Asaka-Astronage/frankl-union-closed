module

public import BitBudget
public import LowBlend

@[expose] public section

namespace Frankl.History
open Real Finset
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)

def independentGain := (state p A P).iid (fun a b => binEntropy (rate p A P i a * rate p A P i b))
def lowGain (L : ℚ) := max 0 ((L:ℝ)*(2*(61505352/10^8)*input p A P i-independentGain p A P i))

private theorem independent_output (J : Coupling (state p A P)) :
    J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b+
      Coupling.dot (fun _ : Finset α => fun _ : Fin 0 => (0:ℝ)) a b)) =
      J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b)) := by simp [Coupling.dot]

private theorem clipped_output (J : Coupling (state p A P)) :
    J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b+
      Coupling.dot (Coupling.clippedFeature (rate p A P i)) a b)) =
      J.mean (fun a b => binEntropy (FranklClipped.rate (rate p A P i a) (rate p A P i b))) := by
  simp [FranklClipped.rate,Coupling.clipped_dot]

theorem independent_cap : independentGain p A P i ≤ 2*input p A P i := by
  let Q := state p A P
  let q := rate p A P i
  have h := Q.product.gain_le_twice q (fun _ (_ : Fin 0) => 0)
    (Coupling.independent_allowed q (rate_bounds p A P i))
  rw [independent_output,Q.product_mean] at h
  exact h

theorem low_choice {rho t r : ℝ} {L : ℚ} (params : Low.Params (61505352/10^8) (9/100) rho t r)
    (coef : (L:ℝ) = 1/(Low.a/r+Low.b)^2)
    (hs : 61505352/10^8 ≤ (state p A P).mean (rate p A P i)) (hw : input p A P i ≤ 9/100)
    (J : Coupling (state p A P)) (control : J.Control rho) :
    lowGain p A P i L ≤ max (J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b)))
      (J.mean (fun a b => binEntropy (FranklClipped.rate (rate p A P i a) (rate p A P i b)))) := by
  unfold lowGain
  rw [coef]
  exact Low.low_blend params J control (rate p A P i) (rate_bounds p A P i) hs hw

theorem low_advances {rho t r : ℝ} {L : ℚ} (params : Low.Params (61505352/10^8) (9/100) rho t r)
    (coef : (L:ℝ) = 1/(Low.a/r+Low.b)^2)
    (clip : (1-FranklClipped.cutoff)/FranklClipped.cutoff ≤ rho)
    (fresh : i∉P) (hs : 61505352/10^8 ≤ (state p A P).mean (rate p A P i)) (hw : input p A P i ≤ 9/100) :
    Advances p A rho P i (lowGain p A P i L) := by
  apply advances_kernel p A fresh params.rho0
  intro J ctrl
  rcases le_max_iff.mp (low_choice p A P i params coef hs hw J ctrl) with h | h
  · refine ⟨0,fun _ _ => 0,Coupling.independent_allowed _ (rate_bounds p A P i),?_,?_⟩
    · intro a; rw [Coupling.dot]; simp only [Finset.univ_eq_empty,Finset.sum_empty]
      exact mul_nonneg (mul_nonneg params.rho0 (rate_bounds p A P i a).1) (sub_nonneg.mpr (rate_bounds p A P i a).2)
    · rwa [independent_output]
  · refine ⟨1,Coupling.clippedFeature _,Coupling.clipped_allowed _ (rate_bounds p A P i),
      Coupling.clipped_norm clip _ (rate_bounds p A P i),?_⟩
    rwa [clipped_output]

theorem low_cap (hs : 61505352/10^8 ≤ (state p A P).mean (rate p A P i)) (hw : input p A P i ≤ 9/100) :
    lowGain p A P i Low.L1 ≤ 2*input p A P i := by
  let Q := state p A P
  let q := rate p A P i
  let J := Q.product
  have h := low_choice p A P i Low.params_one Low.L1_eq hs hw J (Q.product_control (by norm_num))
  apply h.trans; apply max_le
  · have ub := J.gain_le_twice q (fun _ (_ : Fin 0) => 0) (Coupling.independent_allowed q (rate_bounds p A P i))
    rwa [independent_output] at ub
  · have ub := J.gain_le_twice q (Coupling.clippedFeature q) (Coupling.clipped_allowed q (rate_bounds p A P i))
    rwa [clipped_output] at ub

end
end Frankl.History
#print axioms Frankl.History.low_advances
#print axioms Frankl.History.low_cap
