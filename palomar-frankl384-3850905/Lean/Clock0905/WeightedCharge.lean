module

public import Clock0905.SlotBudget

@[expose] public section

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
variable {n S : ℕ}
variable (F : Finset (Finset (Coords n))) [Nonempty ↥F] (H : Finset (Coords n))

/-- One coordinate's term before the cut and the other coordinate ranks are averaged. -/
def rawCharge (θ : Coords n → Fin S) (σ : Ranks n) (j : Fin S)
    (k : Fin (n+2)) (B : Fin S → ℝ) (i : Coords n) :=
  let R := cutSet H θ σ j k
  let P := earlier H (priorityKey θ σ) i
  if i ∈ R then capGain F P i (B (θ i)) - endpointMass F (R.erase i) i * log (1+B (θ i))
  else -input (FamilyLaw.p F) (FamilyLaw.member F) P i

/-- Finite rank expectation of a physical observable at a specified stage.
The other labels and order are fixed at this point. -/
def rankStat (i : Coords n) (θ : OtherStages i S) (τ : Equiv.Perm (Fin n)) (b : Fin S)
    (f : Finset (Coords n) → ℝ) := rankMean n fun r => f (readPast H i θ τ b r)

def stageCharge (i : Coords n) (θ : OtherStages i S) (τ : Equiv.Perm (Fin n))
    (b j prev : Fin S) (B : Fin S → ℝ) :=
  let gain := fun t => rankStat H i θ τ t (fun P => capGain F P i (B b))
  let debit := rankStat H i θ τ j (fun P => endpointMass F P i) * log (1+B b)
  let cost := rankStat H i θ τ b (fun P => input (FamilyLaw.p F) (FamilyLaw.member F) P i)
  if b < j then gain b - debit else if b=j then gain prev/2 - debit - cost/2 else -cost

theorem stage_charge_le (i : Coords n) (hi : i ∈ H) (θ : OtherStages i S)
    (τ : Equiv.Perm (Fin n)) (b j prev : Fin S) (hp : prev < j)
    (B : Fin S → ℝ) (hB : ∀ t, B t ∈ Set.Ico (0:ℝ) 1) :
    stageCharge F H i θ τ b j prev B ≤ slotMean n (fun p =>
      rawCharge F H (labelsAt i b θ) (insertRank i p.1 τ) j p.2 B i) := by
  let P := readPast H i θ τ
  let g := fun r => capGain F (P b r) i (B b)
  let c := fun r => endpointMass F (P j r) i
  let A := fun r => input (FamilyLaw.p F) (FamilyLaw.member F) (P b r) i
  let L := log (1+B b)
  have e (p : Fin (n+1) × Fin (n+2)) :
      rawCharge F H (labelsAt i b θ) (insertRank i p.1 τ) j p.2 B i =
      if b < j ∨ b=j ∧ p.1.val < p.2.val then g p.1.val-c (exchangeSlots p).1.val*L
      else -A p.1.val := by
    simp only [rawCharge,earlier_inserted,cut_erase_inserted]
    simp [cutSet,hi,labelsAt,insertRank_at,g,c,A,P,L]
  simp_rw [e]
  rcases lt_trichotomy b j with lt|eq|gt
  · simp only [lt,true_or,ite_true,stageCharge,rankStat]
    exact (slot_past n g c L).ge
  · subst b
    simp only [stageCharge,lt_irrefl,ite_false,ite_true,true_and,false_or]
    have lo (r : ℕ) (_ : r ≤ n) :
        rankStat H i θ τ prev (fun Q => capGain F Q i (B j)) ≤ g r := by
      rw [← rank_constant n (g r)]
      apply rank_mono
      intro s _
      exact capGain_mono F (readPast_stage hp s r) i (hB j)
    have hc (r : ℕ) (_ : r ≤ n) : 0 ≤ c r :=
      Law.mean_nonneg _ (fun _ => by split <;> norm_num)
    have hL : 0 ≤ L := log_nonneg (by linarith [(hB j).1])
    have anti (r : ℕ) (_ : r < n) : A (r+1) ≤ A r :=
      input_antitone _ _ (readPast_rank (Nat.le_succ r)) i
    apply (slot_current g c A _ L lo hc hL anti).trans_eq
    congr 1; funext p
    by_cases h : p.1.val < p.2.val
    · exact ite_eq_right (show ¬p.2 ≤ p.1.castSucc from Nat.not_le.mpr h) |>.trans (ite_eq_left h).symm
    · exact (ite_eq_left (show p.2 ≤ p.1.castSucc from le_of_not_gt h)).trans (ite_eq_right h).symm
  · simp only [stageCharge,not_lt.mpr gt.le,gt.ne',false_and,or_self,ite_false]
    exact (slot_future n A).ge

/-- Normalized weighted clock row on the true history law. The left is an
actual weighted sum of one-coordinate marginals. The residual entropy on the
right belongs to the same original uniform family for all shared cuts. -/
theorem weighted_adaptive_charge (closed : Closed F) (μ : Law (Fin S))
    (j prev : Fin S) (hp : prev < j) (B : Fin S → ℝ) (hB : ∀ t, B t ∈ Set.Ico (0:ℝ) 1) :
    (∑ i ∈ H, μ.mean (fun b => (labelLaw {v : Coords n // v ≠ i} μ).mean
      (fun θ => (Law.uniform (Equiv.Perm (Fin n))).mean
        (fun τ => stageCharge F H i θ τ b j prev B)))) ≤
      log F.card - (state (FamilyLaw.p F) (FamilyLaw.member F) H).entropy := by
  let U := Law.uniform (Ranks n)
  let V := Law.uniform (Fin (n+2))
  let M := labelLaw (Coords n) μ
  let row := fun i θ σ k => rawCharge F H θ σ j k B i
  have bound (θ : Coords n → Fin S) (σ : Ranks n) (k : Fin (n+2)) :
      (∑ i ∈ H, row i θ σ k) ≤ _ :=
    prefix_budget F closed H _ (filter_subset ..) (priorityKey θ σ)
      (fun _ _ e => σ.injective (congrArg (fun z => (ofLex z).2) e))
      (cut_down H θ σ j k) _ (fun i => hB (θ i))
  have sumMean {T : Type} [Fintype T] (p : Law T) (f : Coords n → T → ℝ) :
      (∑ i ∈ H, p.mean (f i)) = p.mean (fun t => ∑ i ∈ H, f i t) := by
    unfold Law.mean; simp_rw [mul_sum]; exact sum_comm
  calc
    _ ≤ ∑ i ∈ H, M.mean (fun θ => U.mean (fun σ => V.mean (row i θ σ))) := by
      apply sum_le_sum; intro i hi
      rw [split_labels μ i]
      apply μ.mean_mono; intro b
      apply Law.mean_mono; intro θ
      rw [rank_disintegrate i]
      apply Law.mean_mono; intro τ
      exact stage_charge_le F H i hi θ τ b j prev hp B hB
    _ = M.mean (fun θ => U.mean (fun σ => V.mean (fun k => ∑ i ∈ H, row i θ σ k))) := by
      rw [sumMean M (fun i θ => U.mean (fun σ => V.mean (row i θ σ)))]
      congr 1; funext θ
      rw [sumMean U (fun i σ => V.mean (row i θ σ))]
      congr 1; funext σ
      exact sumMean V (fun i => row i θ σ)
    _ ≤ _ := by
      apply le_trans (M.mean_mono fun θ => U.mean_mono fun σ => V.mean_mono (bound θ σ))
      simp

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.weighted_adaptive_charge
