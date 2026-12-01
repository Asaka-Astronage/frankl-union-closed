import ProductStep
import Rank.BinaryCertificate

namespace NagelRank.Five
open Frankl Frankl.History Finset Real
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α)

theorem gain_bound (P : Finset α) (i : α)
    (rateLow : 17/22 ≤ p.mean (Law.indicator ∘ bit A i)) :
    31/25 * input p A P i ≤ independentGain p A P i := by
  let Q := state p A P
  let r := rate p A P i
  let e := binEntropy ∘ r
  have avg : 17/22 ≤ Q.mean r := by
    rw [← p.tower (obs A P) (Law.indicator ∘ bit A i)] at rateLow
    exact rateLow
  have en : 0 ≤ Q.mean e := Q.mean_nonneg fun a =>
    binEntropy_nonneg (rate_bounds p A P i a).1 (rate_bounds p A P i a).2
  have h := Q.product.mean_mono (f:=fun a b => (323/200:ℝ)/2*(e a*r b+r a*e b))
    (g:=fun a b => binEntropy (r a*r b)) (fun a b => by
      dsimp [e,r,Function.comp_def]; rw [mul_comm (binEntropy _)]; exact Binary.product (rate_bounds p A P i a) (rate_bounds p A P i b))
  rw [Coupling.mean_smul,Coupling.mean_add] at h
  change _ * (Q.product.cross e r + Q.product.cross r e) ≤ _ at h
  rw [Q.product_cross,Q.product_cross,Law.product_mean] at h
  change 31/25 * Q.mean e ≤ Q.iid (fun a b => binEntropy (r a*r b))
  nlinarith only [h,mul_le_mul_of_nonneg_right avg en,en]

theorem projected_growth (P : Finset α)
    (rare : ∀ i ∈ P, 17/22 ≤ p.mean (Law.indicator ∘ bit A i)) :
    31/25 * (state p A P).entropy ≤ unionEntropy p A (state p A P).product := by
  induction P using Finset.induction_on with
  | empty =>
    have he : (state p A ∅).entropy = 0 := by
      have eq : obs A (∅ : Finset α) = fun _ => ∅ := by funext a; simp [obs,trace]
      simp [state,eq,Law.map,Law.mix,Law.point,Law.entropy,Law.mean,mul_ite,p.total,apply_ite negMulLog]
    rw [he,mul_zero]; exact Law.entropy_nonneg _
  | insert i P fresh ih =>
    have h := product_step p A P i fresh
    rw [input_step p A P i fresh]
    linarith only [h,ih (fun a ha => rare a (mem_insert_of_mem ha)),
      gain_bound p A P i (rare i (mem_insert_self ..))]

end
end NagelRank.Five
