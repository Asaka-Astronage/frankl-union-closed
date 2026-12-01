module

public import Clock0905.PairOrder
public import Clock0905.Clock
public import History

@[expose] public section

namespace Frankl.Clock0905
open Finset History
noncomputable section
variable {α Ω : Type*} [Fintype α] [LinearOrder α] [Fintype Ω] {S : ℕ}

def seen (H : Finset α) (i : α) (k : Fin S) (θ : α → Fin S) :=
  H.filter fun v => v ≠ i ∧ (θ v < k ∨ θ v = k ∧ v < i)

omit [Fintype α] in
theorem seen_mono (H : Finset α) (i : α) (j k : Fin S) (h : j < k) (θ : α → Fin S) :
    seen H i j θ ⊆ seen H i k θ := by
  intro v hv; obtain ⟨vH,ne,early⟩ := mem_filter.mp hv
  exact mem_filter.mpr ⟨vH,ne,Or.inl ((early.elim (·.le) (fun e => e.1.le)).trans_lt h)⟩

def stageHinge (p : Law Ω) (A : Ω → Finset α) (μ : Law (α → Fin S)) (H : Finset α)
    (b : Fin S) (t : ℝ) : ℝ := ∑ i ∈ H, (1/(S:ℝ)) * μ.mean fun θ =>
  (state p A (seen H i b θ)).mean (leftHinge t ∘ rate p A (seen H i b θ) i)

/-- Marginals use identical other-coordinate labels at both stages. Their order is nested
for every such assignment, so any common law of those labels is admissible. -/
theorem stage_pairOrder (p : Law Ω) (A : Ω → Finset α) (μ : Law (α → Fin S)) (H : Finset α)
    {j k : Fin S} (ord : j < k) {t : ℝ} (ht : 0<t) :
    stageHinge p A μ H j t ≤ stageHinge p A μ H k t := by
  apply sum_le_sum; intro i _
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply μ.mean_mono; intro θ
  let P := seen H i j θ
  let Q := seen H i k θ
  have sub : P ⊆ Q := seen_mono H i j k ord θ
  have project : trace P ∘ obs A Q = obs A P := by
    funext w; simp only [Function.comp_def,trace,obs]
    rw [inter_assoc,inter_eq_right.mpr sub]
  have h := pairOrder p (obs A Q) (trace P) (Law.indicator ∘ bit A i) ht
  rw [project] at h
  exact h

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.stage_pairOrder
