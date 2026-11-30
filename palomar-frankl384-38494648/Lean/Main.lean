module

public import Acceptance96
public import FamilyLaw

@[expose] public section

namespace Frankl
open Finset Reduction
noncomputable section

theorem finite_38494648 (n : ℕ) : Target (Fin n) := by
  intro F closed occupied
  by_contra! counter
  have ne : F.Nonempty := by obtain ⟨A,hA,_⟩ := occupied; exact ⟨A,hA⟩
  letI : Nonempty ↥F := by obtain ⟨A,hA⟩ := ne; exact ⟨⟨A,hA⟩⟩
  by_cases one : F.card=1
  · obtain ⟨x,h⟩ := singleton_frequent occupied one (by norm_num : (38494648/100000000:ℚ)<1)
    exact (not_lt_of_ge (counter x)) h
  · have size : 1<F.card := by have := F.card_pos.mpr ne; omega
    let p := FamilyLaw.p F
    let A := FamilyLaw.member F
    have absent (i : Fin n) : 61505352/10^8 ≤ p.mean (Law.indicator ∘ History.bit A i) := by
      rw [show (10:ℝ)^8=100000000 by norm_num]
      exact FamilyLaw.mean_absent F (not_lt_of_ge (counter i))
    obtain ⟨D⟩ := make_scene p A absent
    have src : Source p A :=
      ⟨F,closed,ne,fun a => a.property,FamilyLaw.full_entropy F,Real.log_pos (by exact_mod_cast size)⟩
    exact Compact.excludes D src Compact.Data.verified

/-- In a finite union-closed family containing a nonempty member, some element
belongs to a strictly greater than 38.494648 percent fraction of its members. -/
theorem frankl_38494648 {α : Type*} [DecidableEq α] (F : Finset (Finset α))
    (closed : ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F) (occupied : ∃ A ∈ F, A.Nonempty) :
    ∃ x, (38494648:ℚ)/100000000 * (F.card:ℚ) < ((F.filter (fun A => x ∈ A)).card:ℚ) :=
  target_of_fin finite_38494648 α F closed occupied
end
end Frankl
#print axioms Frankl.frankl_38494648
